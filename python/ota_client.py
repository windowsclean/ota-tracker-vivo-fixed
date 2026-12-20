#!/usr/bin/env python3
"""Vivo/iQOO India OTA protocol client and CLI.

Zero-dependency Python standard library implementation using OpenSSL CLI (or
cryptography if installed) for AES-128-CBC encryption/decryption of jvq_param.
"""

from __future__ import annotations

import argparse
import base64
import functools
import gzip
import html
import io
import json
import re
import secrets
import shutil
import subprocess
import sys
import urllib.error
import urllib.parse
import urllib.request
import zlib
from dataclasses import dataclass
from typing import Any, Dict, List, Optional

TOKEN = b"jnisgmain_v2@com.bbk.updater"
KEY_HEX = "836e75afddae728551ad22b2bae6ca57"
IV_HEX = "047cd76d65d3b28b4ccc2c0246681aa6"

ALLOWED_API_HOSTS = (
    "sysupgrade-api.vivoglobal.com",
    "asia-sysupgrade-api.vivoglobal.com",
)
DEFAULT_API_HOST = ALLOWED_API_HOSTS[0]

MAX_API_RESPONSE_BYTES = 2 * 1024 * 1024
MAX_CHANGELOG_BYTES = 5 * 1024 * 1024

_TOKEN_RE = re.compile(r"^[A-Za-z0-9_.-]+$")
_IMEI_RE = re.compile(r"^\d{14,16}$")
_LANGUAGE_RE = re.compile(r"^[A-Za-z]{2,3}(?:[_-][A-Za-z0-9]{2,8})?$")
_W_BUILD_RE = re.compile(r"^\d+(?:\.\d+){2,}\.W\d+$")


@dataclass
class OtaQuery:
    """Parameters for an Indian vivo/iQOO OTA update check."""

    model: str
    sw_version: str
    public_model: str = ""
    hw_ver: str = ""
    vgc_sw_ver: str = "17.2.1"
    vgc_cu: str = "V000"
    ch: str = "N"
    cu: str = "N"
    cy: str = "IN"
    language: str = "en_IN"
    host: str = DEFAULT_API_HOST
    is_full: bool = True
    auto_fallback: bool = True
    imei: str = ""
    version_override: str = ""
    full_ver_override: str = ""


class _OfficialRedirectHandler(urllib.request.HTTPRedirectHandler):
    """Reject redirects that leave the official vivo/vivoglobal domains."""

    max_redirections = 5

    def __init__(self, allow_vivo_cn: bool = False) -> None:
        self.allow_vivo_cn = allow_vivo_cn

    def redirect_request(
        self,
        req: urllib.request.Request,
        fp: Any,
        code: int,
        msg: str,
        headers: Any,
        newurl: str,
    ) -> Optional[urllib.request.Request]:
        if not is_official_url(newurl, allow_vivo_cn=self.allow_vivo_cn):
            raise ValueError(f"Refusing redirect to non-official URL: {newurl}")
        return super().redirect_request(req, fp, code, msg, headers, newurl)


def _open_url(
    req: urllib.request.Request, timeout: int, allow_vivo_cn: bool = False
) -> Any:
    opener = urllib.request.build_opener(
        _OfficialRedirectHandler(allow_vivo_cn=allow_vivo_cn)
    )
    return opener.open(req, timeout=timeout)


def _read_limited(resp: Any, max_bytes: int) -> bytes:
    data = resp.read(max_bytes + 1)
    if len(data) > max_bytes:
        raise ValueError(f"Response exceeds {max_bytes} byte limit")
    return data


def _maybe_gunzip_limited(raw: bytes, max_bytes: int) -> bytes:
    if not raw.startswith(b"\x1f\x8b"):
        return raw
    with gzip.GzipFile(fileobj=io.BytesIO(raw)) as gz:
        data = gz.read(max_bytes + 1)
    if len(data) > max_bytes:
        raise ValueError(f"Decompressed response exceeds {max_bytes} byte limit")
    return data


def _validated_str(
    value: Any,
    name: str,
    max_len: int = 128,
    pattern: re.Pattern[str] = _TOKEN_RE,
    required: bool = False,
) -> str:
    if not isinstance(value, str):
        raise ValueError(f"{name} must be a string")
    cleaned = value.strip()
    if not cleaned:
        if required:
            raise ValueError(f"{name} is required")
        return ""
    if len(cleaned) > max_len:
        raise ValueError(f"{name} is too long (max {max_len})")
    if not pattern.fullmatch(cleaned):
        raise ValueError(f"{name} contains unsupported characters")
    return cleaned


_SBOX = (
    0x63, 0x7C, 0x77, 0x7B, 0xF2, 0x6B, 0x6F, 0xC5, 0x30, 0x01, 0x67, 0x2B, 0xFE, 0xD7, 0xAB, 0x76,
    0xCA, 0x82, 0xC9, 0x7D, 0xFA, 0x59, 0x47, 0xF0, 0xAD, 0xD4, 0xA2, 0xAF, 0x9C, 0xA4, 0x72, 0xC0,
    0xB7, 0xFD, 0x93, 0x26, 0x36, 0x3F, 0xF7, 0xCC, 0x34, 0xA5, 0xE5, 0xF1, 0x71, 0xD8, 0x31, 0x15,
    0x04, 0xC7, 0x23, 0xC3, 0x18, 0x96, 0x05, 0x9A, 0x07, 0x12, 0x80, 0xE2, 0xEB, 0x27, 0xB2, 0x75,
    0x09, 0x83, 0x2C, 0x1A, 0x1B, 0x6E, 0x5A, 0xA0, 0x52, 0x3B, 0xD6, 0xB3, 0x29, 0xE3, 0x2F, 0x84,
    0x53, 0xD1, 0x00, 0xED, 0x20, 0xFC, 0xB1, 0x5B, 0x6A, 0xCB, 0xBE, 0x39, 0x4A, 0x4C, 0x58, 0xCF,
    0xD0, 0xEF, 0xAA, 0xFB, 0x43, 0x4D, 0x33, 0x85, 0x45, 0xF9, 0x02, 0x7F, 0x50, 0x3C, 0x9F, 0xA8,
    0x51, 0xA3, 0x40, 0x8F, 0x92, 0x9D, 0x38, 0xF5, 0xBC, 0xB6, 0xDA, 0x21, 0x10, 0xFF, 0xF3, 0xD2,
    0xCD, 0x0C, 0x13, 0xEC, 0x5F, 0x97, 0x44, 0x17, 0xC4, 0xA7, 0x7E, 0x3D, 0x64, 0x5D, 0x19, 0x73,
    0x60, 0x81, 0x4F, 0xDC, 0x22, 0x2A, 0x90, 0x88, 0x46, 0xEE, 0xB8, 0x14, 0xDE, 0x5E, 0x0B, 0xDB,
    0xE0, 0x32, 0x3A, 0x0A, 0x49, 0x06, 0x24, 0x5C, 0xC2, 0xD3, 0xAC, 0x62, 0x91, 0x95, 0xE4, 0x79,
    0xE7, 0xC8, 0x37, 0x6D, 0x8D, 0xD5, 0x4E, 0xA9, 0x6C, 0x56, 0xF4, 0xEA, 0x65, 0x7A, 0xAE, 0x08,
    0xBA, 0x78, 0x25, 0x2E, 0x1C, 0xA6, 0xB4, 0xC6, 0xE8, 0xDD, 0x74, 0x1F, 0x4B, 0xBD, 0x8B, 0x8A,
    0x70, 0x3E, 0xB5, 0x66, 0x48, 0x03, 0xF6, 0x0E, 0x61, 0x35, 0x57, 0xB9, 0x86, 0xC1, 0x1D, 0x9E,
    0xE1, 0xF8, 0x98, 0x11, 0x69, 0xD9, 0x8E, 0x94, 0x9B, 0x1E, 0x87, 0xE9, 0xCE, 0x55, 0x28, 0xDF,
    0x8C, 0xA1, 0x89, 0x0D, 0xBF, 0xE6, 0x42, 0x68, 0x41, 0x99, 0x2D, 0x0F, 0xB0, 0x54, 0xBB, 0x16,
)
_INV_SBOX = (
    0x52, 0x09, 0x6A, 0xD5, 0x30, 0x36, 0xA5, 0x38, 0xBF, 0x40, 0xA3, 0x9E, 0x81, 0xF3, 0xD7, 0xFB,
    0x7C, 0xE3, 0x39, 0x82, 0x9B, 0x2F, 0xFF, 0x87, 0x34, 0x8E, 0x43, 0x44, 0xC4, 0xDE, 0xE9, 0xCB,
    0x54, 0x7B, 0x94, 0x32, 0xA6, 0xC2, 0x23, 0x3D, 0xEE, 0x4C, 0x95, 0x0B, 0x42, 0xFA, 0xC3, 0x4E,
    0x08, 0x2E, 0xA1, 0x66, 0x28, 0xD9, 0x24, 0xB2, 0x76, 0x5B, 0xA2, 0x49, 0x6D, 0x8B, 0xD1, 0x25,
    0x72, 0xF8, 0xF6, 0x64, 0x86, 0x68, 0x98, 0x16, 0xD4, 0xA4, 0x5C, 0xCC, 0x5D, 0x65, 0xB6, 0x92,
    0x6C, 0x70, 0x48, 0x50, 0xFD, 0xED, 0xB9, 0xDA, 0x5E, 0x15, 0x46, 0x57, 0xA7, 0x8D, 0x9D, 0x84,
    0x90, 0xD8, 0xAB, 0x00, 0x8C, 0xBC, 0xD3, 0x0A, 0xF7, 0xE4, 0x58, 0x05, 0xB8, 0xB3, 0x45, 0x06,
    0xD0, 0x2C, 0x1E, 0x8F, 0xCA, 0x3F, 0x0F, 0x02, 0xC1, 0xAF, 0xBD, 0x03, 0x01, 0x13, 0x8A, 0x6B,
    0x3A, 0x91, 0x11, 0x41, 0x4F, 0x67, 0xDC, 0xEA, 0x97, 0xF2, 0xCF, 0xCE, 0xF0, 0xB4, 0xE6, 0x73,
    0x96, 0xAC, 0x74, 0x22, 0xE7, 0xAD, 0x35, 0x85, 0xE2, 0xF9, 0x37, 0xE8, 0x1C, 0x75, 0xDF, 0x6E,
    0x47, 0xF1, 0x1A, 0x71, 0x1D, 0x29, 0xC5, 0x89, 0x6F, 0xB7, 0x62, 0x0E, 0xAA, 0x18, 0xBE, 0x1B,
    0xFC, 0x56, 0x3E, 0x4B, 0xC6, 0xD2, 0x79, 0x20, 0x9A, 0xDB, 0xC0, 0xFE, 0x78, 0xCD, 0x5A, 0xF4,
    0x1F, 0xDD, 0xA8, 0x33, 0x88, 0x07, 0xC7, 0x31, 0xB1, 0x12, 0x10, 0x59, 0x27, 0x80, 0xEC, 0x5F,
    0x60, 0x51, 0x7F, 0xA9, 0x19, 0xB5, 0x4A, 0x0D, 0x2D, 0xE5, 0x7A, 0x9F, 0x93, 0xC9, 0x9C, 0xEF,
    0xA0, 0xE0, 0x3B, 0x4D, 0xAE, 0x2A, 0xF5, 0xB0, 0xC8, 0xEB, 0xBB, 0x3C, 0x83, 0x53, 0x99, 0x61,
    0x17, 0x2B, 0x04, 0x7E, 0xBA, 0x77, 0xD6, 0x26, 0xE1, 0x69, 0x14, 0x63, 0x55, 0x21, 0x0C, 0x7D,
)
_RCON = (0x00, 0x01, 0x02, 0x04, 0x08, 0x10, 0x20, 0x40, 0x80, 0x1B, 0x36)


def _gmul(a: int, b: int) -> int:
    product = 0
    for _ in range(8):
        if b & 1:
            product ^= a
        high = a & 0x80
        a = (a << 1) & 0xFF
        if high:
            a ^= 0x1B
        b >>= 1
    return product


@functools.lru_cache(maxsize=4)
def _aes128_round_keys(key: bytes) -> tuple[bytes, ...]:
    if len(key) != 16:
        raise ValueError("AES-128 key must be 16 bytes")
    words: List[List[int]] = [list(key[i : i + 4]) for i in range(0, 16, 4)]
    for i in range(4, 44):
        temp = list(words[i - 1])
        if i % 4 == 0:
            temp = temp[1:] + temp[:1]
            temp = [_SBOX[b] for b in temp]
            temp[0] ^= _RCON[i // 4]
        words.append([words[i - 4][j] ^ temp[j] for j in range(4)])
    return tuple(
        bytes(b for word in words[4 * r : 4 * r + 4] for b in word) for r in range(11)
    )


def _aes128_encrypt_block(block: bytes, key: bytes) -> bytes:
    if len(block) != 16:
        raise ValueError("AES block must be 16 bytes")
    round_keys = _aes128_round_keys(key)
    state = [block[i] ^ round_keys[0][i] for i in range(16)]
    for rnd in range(1, 11):
        state = [_SBOX[b] for b in state]
        state = [state[r + 4 * ((c + r) % 4)] for c in range(4) for r in range(4)]
        if rnd != 10:
            mixed = [0] * 16
            for c in range(4):
                i = 4 * c
                a0, a1, a2, a3 = state[i : i + 4]
                mixed[i] = _gmul(a0, 2) ^ _gmul(a1, 3) ^ a2 ^ a3
                mixed[i + 1] = a0 ^ _gmul(a1, 2) ^ _gmul(a2, 3) ^ a3
                mixed[i + 2] = a0 ^ a1 ^ _gmul(a2, 2) ^ _gmul(a3, 3)
                mixed[i + 3] = _gmul(a0, 3) ^ a1 ^ a2 ^ _gmul(a3, 2)
            state = mixed
        rk = round_keys[rnd]
        state = [state[i] ^ rk[i] for i in range(16)]
    return bytes(state)


def _aes128_decrypt_block(block: bytes, key: bytes) -> bytes:
    if len(block) != 16:
        raise ValueError("AES block must be 16 bytes")
    round_keys = _aes128_round_keys(key)
    state = [block[i] ^ round_keys[10][i] for i in range(16)]
    for rnd in range(9, 0, -1):
        state = [state[r + 4 * ((c - r) % 4)] for c in range(4) for r in range(4)]
        state = [_INV_SBOX[b] for b in state]
        rk = round_keys[rnd]
        state = [state[i] ^ rk[i] for i in range(16)]
        mixed = [0] * 16
        for c in range(4):
            i = 4 * c
            a0, a1, a2, a3 = state[i : i + 4]
            mixed[i] = _gmul(a0, 14) ^ _gmul(a1, 11) ^ _gmul(a2, 13) ^ _gmul(a3, 9)
            mixed[i + 1] = _gmul(a0, 9) ^ _gmul(a1, 14) ^ _gmul(a2, 11) ^ _gmul(a3, 13)
            mixed[i + 2] = _gmul(a0, 13) ^ _gmul(a1, 9) ^ _gmul(a2, 14) ^ _gmul(a3, 11)
            mixed[i + 3] = _gmul(a0, 11) ^ _gmul(a1, 13) ^ _gmul(a2, 9) ^ _gmul(a3, 14)
        state = mixed
    state = [state[r + 4 * ((c - r) % 4)] for c in range(4) for r in range(4)]
    state = [_INV_SBOX[b] for b in state]
    rk = round_keys[0]
    return bytes(state[i] ^ rk[i] for i in range(16))


def _aes_cbc_pure(data: bytes, decrypt: bool) -> bytes:
    """Built-in AES-128-CBC + PKCS#7 fallback usable with only the stdlib."""
    key = bytes.fromhex(KEY_HEX)
    iv = bytes.fromhex(IV_HEX)
    if decrypt:
        if not data or len(data) % 16:
            raise ValueError("Ciphertext length must be a positive multiple of 16 bytes")
        plain = bytearray()
        prev = iv
        for off in range(0, len(data), 16):
            block = data[off : off + 16]
            dec = _aes128_decrypt_block(block, key)
            plain.extend(a ^ b for a, b in zip(dec, prev))
            prev = block
        pad = plain[-1]
        if pad < 1 or pad > 16 or any(b != pad for b in plain[-pad:]):
            raise ValueError("Invalid PKCS#7 padding in OTA ciphertext")
        return bytes(plain[:-pad])

    pad = 16 - (len(data) % 16)
    padded = data + bytes([pad]) * pad
    out = bytearray()
    prev = iv
    for off in range(0, len(padded), 16):
        block = bytes(a ^ b for a, b in zip(padded[off : off + 16], prev))
        enc = _aes128_encrypt_block(block, key)
        out.extend(enc)
        prev = enc
    return bytes(out)


def _aes_cbc_openssl(data: bytes, decrypt: bool) -> bytes:
    """Encrypt or decrypt bytes using AES-128-CBC via the openssl CLI."""
    cmd = ["openssl", "enc", "-aes-128-cbc", "-K", KEY_HEX, "-iv", IV_HEX]
    if decrypt:
        cmd.append("-d")
    try:
        proc = subprocess.run(cmd, input=data, capture_output=True, timeout=30)
    except subprocess.TimeoutExpired as exc:
        raise RuntimeError("OpenSSL AES-CBC timed out") from exc
    if proc.returncode != 0:
        err = proc.stderr.decode("utf-8", errors="replace").strip()
        raise RuntimeError(f"OpenSSL AES-CBC failed: {err or proc.returncode}")
    return proc.stdout


def _aes_cbc(data: bytes, decrypt: bool) -> bytes:
    """Encrypt/decrypt using openssl, cryptography, or the built-in fallback."""
    if shutil.which("openssl"):
        try:
            return _aes_cbc_openssl(data, decrypt)
        except (RuntimeError, OSError):
            pass
    try:
        from cryptography.hazmat.primitives import padding
        from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes
    except ImportError:
        return _aes_cbc_pure(data, decrypt)

    key = bytes.fromhex(KEY_HEX)
    iv = bytes.fromhex(IV_HEX)
    if decrypt:
        dec = Cipher(algorithms.AES(key), modes.CBC(iv)).decryptor()
        padded = dec.update(data) + dec.finalize()
        unpad = padding.PKCS7(128).unpadder()
        return unpad.update(padded) + unpad.finalize()
    pad = padding.PKCS7(128).padder()
    raw = pad.update(data) + pad.finalize()
    enc = Cipher(algorithms.AES(key), modes.CBC(iv)).encryptor()
    return enc.update(raw) + enc.finalize()


def encode_jvq(plaintext: str) -> str:
    """Encode a plaintext query string into a jvq_param envelope."""
    ciphertext = _aes_cbc(plaintext.encode("utf-8"), decrypt=False)
    fields = b"\x00\x01" + bytes([len(TOKEN)]) + TOKEN + b"\x00\x02\x05"
    crc = zlib.crc32(fields) & 0xFFFFFFFF
    header = (10 + len(fields)).to_bytes(2, "big") + crc.to_bytes(8, "big") + fields
    return base64.urlsafe_b64encode(header + ciphertext).decode("ascii")


def decode_jvq(text: str) -> Dict[str, Any]:
    """Decode plain JSON or an encrypted jvq response envelope."""
    cleaned = text.strip()
    if not cleaned:
        raise ValueError("Empty response from OTA server")
    try:
        parsed = json.loads(cleaned)
        if isinstance(parsed, dict):
            return parsed
    except json.JSONDecodeError:
        pass

    unquoted = urllib.parse.unquote(cleaned)
    padded = unquoted + "=" * (-len(unquoted) % 4)
    raw = base64.b64decode(padded, altchars=b"-_", validate=True)
    if len(raw) < 16:
        raise ValueError("OTA response envelope too short")
    offset = int.from_bytes(raw[:2], "big")
    if offset < 16 or offset >= len(raw) or (len(raw) - offset) % 16:
        raise ValueError("Unexpected OTA response envelope layout")
    expected_crc = int.from_bytes(raw[2:10], "big")
    actual_crc = zlib.crc32(raw[10:offset]) & 0xFFFFFFFF
    if expected_crc != actual_crc:
        raise ValueError("OTA response envelope CRC mismatch")
    plaintext = _aes_cbc(raw[offset:], decrypt=True)
    obj = json.loads(plaintext.decode("utf-8"))
    if not isinstance(obj, dict):
        raise ValueError("Decoded OTA payload is not a JSON object")
    return obj


def is_official_url(url: Any, allow_vivo_cn: bool = False) -> bool:
    """Verify URL is HTTPS on an official vivoglobal.com domain (standard port only)."""
    if not isinstance(url, str) or not url:
        return False
    if any(ord(ch) < 0x20 or ord(ch) == 0x7F for ch in url):
        return False
    cleaned = url.strip()
    parts = urllib.parse.urlsplit(cleaned)
    host = (parts.hostname or "").lower()
    try:
        port = parts.port
    except ValueError:
        return False
    if parts.scheme != "https" or parts.username or parts.password or not host:
        return False
    if port not in (None, 443):
        return False
    if host == "vivoglobal.com" or host.endswith(".vivoglobal.com"):
        return True
    if allow_vivo_cn and (
        host in ("vivo.com", "vivo.com.cn")
        or host.endswith(".vivo.com")
        or host.endswith(".vivo.com.cn")
    ):
        return True
    return False


def normalize_sw_version(sw_version: str) -> str:
    """Append .V000L1 suffix for plain .W* builds if not already present."""
    sw = _validated_str(sw_version, "sw_version", max_len=128, required=True)
    if _W_BUILD_RE.fullmatch(sw):
        return f"{sw}.V000L1"
    return sw


def _luhn_check_digit(payload: str) -> str:
    total = 0
    for index, ch in enumerate(reversed(payload)):
        digit = int(ch)
        if index % 2 == 0:
            digit *= 2
            if digit > 9:
                digit -= 9
        total += digit
    return str((10 - (total % 10)) % 10)


def _generate_imei() -> str:
    """Generate a Luhn-valid synthetic 15-digit IMEI-shaped identifier."""
    body = "86" + "".join(secrets.choice("0123456789") for _ in range(12))
    return body + _luhn_check_digit(body)


def build_ota_params(query: OtaQuery, is_full: Optional[bool] = None) -> Dict[str, str]:
    """Construct the validated key-value parameter dictionary for getVgcAndPatch.do."""
    model = _validated_str(query.model, "model", max_len=64, required=True)
    sw_raw = _validated_str(query.sw_version, "sw_version", max_len=128, required=True)
    public_model = _validated_str(query.public_model, "public_model", max_len=64)
    hw_ver = _validated_str(query.hw_ver, "hw_ver", max_len=64) or f"{model}MA"
    vgc_sw_ver = _validated_str(
        query.vgc_sw_ver, "vgc_sw_ver", max_len=32
    ) or "17.2.1"
    vgc_cu = _validated_str(query.vgc_cu, "vgc_cu", max_len=16) or "V000"
    ch = _validated_str(query.ch, "ch", max_len=16) or "N"
    cu = _validated_str(query.cu, "cu", max_len=16) or "N"
    cy = _validated_str(query.cy, "cy", max_len=16) or "IN"
    language = _validated_str(
        query.language, "language", max_len=16, pattern=_LANGUAGE_RE
    ) or "en_IN"
    imei = query.imei.strip() if isinstance(query.imei, str) else ""
    if imei:
        if not _IMEI_RE.fullmatch(imei):
            raise ValueError("imei must contain 14 to 16 digits")
    else:
        imei = _generate_imei()

    full_sw = normalize_sw_version(sw_raw)
    full_ver = _validated_str(
        query.full_ver_override, "full_ver_override", max_len=192
    ) or f"{model}_A_{full_sw}"
    version_long = _validated_str(
        query.version_override, "version_override", max_len=192
    ) or f"{model}_{ch}_{hw_ver}_{full_sw}"
    full_flag = query.is_full if is_full is None else is_full

    return {
        "vgcNewActiveVer": "",
        "nt": "WIFI",
        "vgcSwVer": vgc_sw_ver,
        "fullVer": full_ver,
        "emmcid": "",
        "sm1": "null",
        "sm2": "null",
        "model": model,
        "hasVgc": "1",
        "vgcNewPassiveVer": "",
        "ch": ch,
        "gn": "0",
        "newActiveVer": "",
        "version": version_long,
        "st2": "0",
        "cu": cu,
        "srm2": "0",
        "srm1": "0",
        "cy": cy,
        "countrycode": cy,
        "sn2": "null",
        "ne": "null",
        "sn1": "null",
        "public_model": public_model,
        "newPassiveVer": "",
        "hwVer": hw_ver,
        "swVer": full_sw,
        "language": language,
        "isMan": "1",
        "isFull": "1" if full_flag else "0",
        "protocalversion": "1.0",
        "checkTrige": "MANUL",
        "isstlifeover": "false",
        "hwFingerprint": "",
        "vgcCu": vgc_cu,
        "sf": "1",
        "si": "null",
        "dType": "phone",
        "s_n": "null",
        "elapsedtime": str(140000 + secrets.randbelow(80001)),
        "st1": str(100000 + secrets.randbelow(60001)),
        "imei": imei,
        "ms": "0",
        "mtype": "no",
        "radiotype": "L",
    }


def validate_api_host(host: str) -> str:
    """Validate and normalize the selected OTA API host."""
    if not isinstance(host, str):
        raise ValueError("OTA host must be a string")
    cleaned = host.strip().lower()
    if cleaned not in ALLOWED_API_HOSTS:
        raise ValueError(f"Unsupported OTA host '{host}'. Allowed: {', '.join(ALLOWED_API_HOSTS)}")
    return cleaned


def post_encrypted(host: str, path: str, plaintext: str, timeout: int = 20) -> Dict[str, Any]:
    """Send an encrypted POST request to the specified OTA API host and path."""
    validated_host = validate_api_host(host)
    if (
        not isinstance(path, str)
        or not path.startswith("/")
        or any(ord(ch) <= 0x20 or ord(ch) == 0x7F for ch in path)
    ):
        raise ValueError("Invalid OTA API path")
    url = f"https://{validated_host}{path}"
    req = urllib.request.Request(
        url,
        data=("jvq_param=" + encode_jvq(plaintext)).encode("utf-8"),
        headers={
            "Content-Type": "application/json; charset=utf-8",
            "User-Agent": "okhttp/4.3.23",
            "Host": validated_host,
            "Accept-Encoding": "gzip",
        },
        method="POST",
    )
    with _open_url(req, timeout=timeout, allow_vivo_cn=False) as resp:
        raw = _read_limited(resp, MAX_API_RESPONSE_BYTES)
    raw = _maybe_gunzip_limited(raw, MAX_API_RESPONSE_BYTES)
    return decode_jvq(raw.decode("utf-8", errors="replace"))


def _extract_redirect_target(redir: Any) -> Optional[str]:
    if not isinstance(redir, dict):
        return None
    retcode = redir.get("retcode")
    if retcode not in (None, 0, "0"):
        return None
    data = redir.get("data")
    if isinstance(data, str):
        return data
    if isinstance(data, dict):
        for key in ("url", "downloadUrl", "link", "pk"):
            value = data.get(key)
            if isinstance(value, str) and value:
                return value
    return None


def resolve_download_url(host: str, pk: Any) -> Optional[str]:
    """Resolve an OTA pk redirect URL via /pk/redirPost.do to an official CDN link."""
    if not is_official_url(pk):
        return None
    parts = urllib.parse.urlsplit(pk)
    if parts.path.lower().endswith((".zip", ".ozip", ".bin")):
        return pk
    if parts.query and parts.path.lower().endswith(("/redirpost.do", "/redir.do")):
        redir = post_encrypted(host, "/pk/redirPost.do", parts.query)
        target = _extract_redirect_target(redir)
        if is_official_url(target):
            return target
    return None


def _parse_size_info(size_val: Any) -> Dict[str, Any]:
    """Convert raw byte size to human-readable MB/GB metrics."""
    try:
        size_bytes = int(size_val)
    except (TypeError, ValueError):
        return {"sizeBytes": None, "sizeFormatted": None}
    if size_bytes <= 0:
        return {"sizeBytes": size_bytes, "sizeFormatted": "0 B"}
    gb = size_bytes / (1024 ** 3)
    mb = size_bytes / (1024 ** 2)
    formatted = f"{gb:.2f} GB ({mb:.0f} MB)" if gb >= 1.0 else f"{mb:.1f} MB"
    return {"sizeBytes": size_bytes, "sizeFormatted": formatted}


def check_update(query: OtaQuery) -> Dict[str, Any]:
    """Query OTA updates for an Indian vivo/iQOO model with optional full->incremental fallback."""
    host = validate_api_host(query.host)
    attempts = [query.is_full]
    if query.is_full and query.auto_fallback:
        attempts.append(False)

    last_raw: Dict[str, Any] = {}
    used_full = query.is_full
    patch: Optional[Dict[str, Any]] = None
    fallback_used = False

    for idx, full_mode in enumerate(attempts):
        used_full = full_mode
        if idx > 0:
            fallback_used = True
        params = build_ota_params(query, is_full=full_mode)
        plaintext = "&".join(f"{k}={v}" for k, v in params.items())
        last_raw = post_encrypted(host, "/vgc/v2/getVgcAndPatch.do?", plaintext)
        data = last_raw.get("data") if isinstance(last_raw.get("data"), dict) else last_raw
        candidate = data.get("patch") if isinstance(data, dict) else None
        if isinstance(candidate, dict):
            patch = candidate
            break

    data = last_raw.get("data") if isinstance(last_raw.get("data"), dict) else last_raw
    retcode = data.get("retcode", last_raw.get("retcode")) if isinstance(data, dict) else last_raw.get("retcode")
    message = data.get("message", last_raw.get("message")) if isinstance(data, dict) else last_raw.get("message")

    if not isinstance(patch, dict):
        return {
            "found": False,
            "host": host,
            "retcode": retcode,
            "message": message or "No update returned",
            "queriedIsFull": used_full,
            "fallbackUsed": fallback_used,
            "raw": last_raw,
        }

    pk = patch.get("pk")
    download_url = None
    redir_error = None
    if pk:
        try:
            download_url = resolve_download_url(host, pk)
        except (urllib.error.URLError, ValueError, RuntimeError, TimeoutError, OSError) as exc:
            redir_error = str(exc)

    size_info = _parse_size_info(patch.get("pkLen"))
    h5_url = patch.get("h5Url")
    ext = data.get("ext") if isinstance(data, dict) and isinstance(data.get("ext"), dict) else {}

    return {
        "found": True,
        "host": host,
        "retcode": retcode,
        "message": message,
        "queriedIsFull": used_full,
        "serverIsFull": ext.get("isFull"),
        "fallbackUsed": fallback_used,
        "version": patch.get("version"),
        "filename": patch.get("pkName"),
        "sha256": patch.get("pkSha256"),
        "sizeBytes": size_info["sizeBytes"],
        "sizeFormatted": size_info["sizeFormatted"],
        "downloadUrl": download_url,
        "pkUrl": pk,
        "redirError": redir_error,
        "changelogUrl": h5_url if is_official_url(h5_url, allow_vivo_cn=True) else None,
        "raw": last_raw,
    }


def validate_model(model: str, host: str = DEFAULT_API_HOST, cy: str = "IN") -> Dict[str, Any]:
    """Check whether a model code is recognized by the OTA server via /beta/query."""
    cleaned_model = _validated_str(model, "model", max_len=64, required=True)
    validated_host = validate_api_host(host)
    cleaned_cy = _validated_str(cy, "cy", max_len=16) or "IN"
    pt = (
        f"model={cleaned_model}&hwVer={cleaned_model}MA&swVer=15.0.0.0.W30"
        f"&cy={cleaned_cy}&cu=N&dType=phone&vgcCu=V000"
        f"&imei={_generate_imei()}&snp=0&romVer=15.0"
    )
    res = post_encrypted(validated_host, "/beta/query", pt)
    ret = res.get("retcode")
    return {
        "model": cleaned_model,
        "host": validated_host,
        "valid": ret == 0,
        "retcode": ret,
        "message": res.get("message", "OK" if ret == 0 else "Unknown"),
        "raw": res,
    }


def fetch_changelog(url: str, timeout: int = 15) -> Dict[str, Any]:
    """Fetch and sanitize text from an official vivoglobal.com/vivo.com changelog URL."""
    if not is_official_url(url, allow_vivo_cn=True):
        raise ValueError("Changelog URL must be an official HTTPS vivoglobal.com/vivo.com URL")
    req = urllib.request.Request(
        url.strip(),
        headers={"User-Agent": "okhttp/4.3.23", "Accept-Encoding": "gzip"},
    )
    with _open_url(req, timeout=timeout, allow_vivo_cn=True) as resp:
        raw = _read_limited(resp, MAX_CHANGELOG_BYTES)
    raw = _maybe_gunzip_limited(raw, MAX_CHANGELOG_BYTES)
    body = raw.decode("utf-8", errors="replace")

    stripped = re.sub(r"<(script|style|head)[^>]*>[\s\S]*?</\1>", "", body, flags=re.IGNORECASE)
    stripped = re.sub(r"<(br|/p|/div|/li|/h[1-6]|/tr)[^>]*>", "\n", stripped, flags=re.IGNORECASE)
    stripped = re.sub(r"<[^>]+>", "", stripped)
    text = html.unescape(stripped)
    lines = [line.strip() for line in text.splitlines() if line.strip()]
    return {"url": url, "text": "\n".join(lines)}


def main() -> int:
    parser = argparse.ArgumentParser(description="Vivo/iQOO India OTA Firmware Checker")
    parser.add_argument("--model", required=True, help="Software model (e.g. PD2453F_EX)")
    parser.add_argument("--sw", required=True, help="Current software version (e.g. 17.2.11.5.W30)")
    parser.add_argument("--public-model", default="", help="Public device model (e.g. I2405)")
    parser.add_argument("--hw", default="", help="Hardware version override (default: <model>MA)")
    parser.add_argument("--vgc-sw", default="17.2.1", help="VGC software version")
    parser.add_argument("--vgc-cu", default="V000", help="VGC customization name")
    parser.add_argument("--host", default=DEFAULT_API_HOST, choices=ALLOWED_API_HOSTS)
    parser.add_argument("--incremental", action="store_true", help="Query incremental (isFull=0) only")
    parser.add_argument("--no-fallback", action="store_true", help="Disable full->incremental fallback")
    args = parser.parse_args()

    res = check_update(
        OtaQuery(
            model=args.model,
            sw_version=args.sw,
            public_model=args.public_model,
            hw_ver=args.hw,
            vgc_sw_ver=args.vgc_sw,
            vgc_cu=args.vgc_cu,
            host=args.host,
            is_full=not args.incremental,
            auto_fallback=not args.no_fallback,
        )
    )
    print(json.dumps(res, indent=2, ensure_ascii=False))
    return 0 if res.get("found") else 2


if __name__ == "__main__":
    sys.exit(main())
