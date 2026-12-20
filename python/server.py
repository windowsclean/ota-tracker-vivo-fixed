#!/usr/bin/env python3
"""Local HTTP server for the Vivo/iQOO India OTA Checker web app."""

from __future__ import annotations

import argparse
import json
import mimetypes
import sys
import urllib.error
import urllib.parse
from http import HTTPStatus
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from typing import Any, Dict

from ota_client import (
    DEFAULT_API_HOST,
    OtaQuery,
    check_update,
    fetch_changelog,
    validate_model,
)

APP_DIR = Path(__file__).resolve().parent
STATIC_DIR = APP_DIR / "static"
DEVICES_PATH = APP_DIR / "devices_in.json"
LOOPBACK_HOSTS = ("127.0.0.1", "localhost", "::1")
CONTENT_SECURITY_POLICY = (
    "default-src 'self'; script-src 'self'; style-src 'self'; "
    "img-src 'self' data:; connect-src 'self'; manifest-src 'self'; "
    "base-uri 'none'; form-action 'self'; frame-ancestors 'none'"
)
MAX_REQUEST_BODY = 65536


def load_devices() -> list[dict[str, Any]]:
    """Load verified Indian device presets from devices_in.json."""
    return json.loads(DEVICES_PATH.read_text(encoding="utf-8"))


def _string_field(body: Dict[str, Any], key: str, default: str = "") -> str:
    value = body.get(key, default)
    if value is None:
        return default
    if not isinstance(value, str):
        raise ValueError(f"{key} must be a string")
    return value


def _bool_field(body: Dict[str, Any], key: str, default: bool) -> bool:
    value = body.get(key, default)
    if value is None:
        return default
    if not isinstance(value, bool):
        raise ValueError(f"{key} must be a boolean")
    return value


class OtaRequestHandler(BaseHTTPRequestHandler):
    """HTTP handler serving the web UI and OTA API endpoints."""

    server_version = "VivoIndiaOtaChecker/1.0"

    def log_message(self, format: str, *args: Any) -> None:
        # Keep console logs concise.
        sys.stderr.write(f"[HTTP] {self.address_string()} - {format % args}\n")

    def _common_headers(self) -> None:
        self.send_header("X-Content-Type-Options", "nosniff")
        self.send_header("X-Frame-Options", "DENY")
        self.send_header("Referrer-Policy", "no-referrer")

    def _send_json(self, status: int, payload: Dict[str, Any] | list[Any]) -> None:
        body = json.dumps(payload, ensure_ascii=False).encode("utf-8")
        self.send_response(status)
        self._common_headers()
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", "no-store")
        self.end_headers()
        self.wfile.write(body)

    def _host_header_ok(self) -> bool:
        raw_host = (self.headers.get("Host") or "").strip()
        if not raw_host:
            return False
        try:
            parsed = urllib.parse.urlsplit("//" + raw_host)
            hostname = (parsed.hostname or "").lower()
        except ValueError:
            return False
        allowed = getattr(self.server, "allowed_hosts", None)
        if allowed is None:
            return bool(hostname)
        return hostname in allowed

    def _origin_ok(self) -> bool:
        origin = self.headers.get("Origin")
        if origin is None:
            return True
        if origin.strip().lower() == "null":
            return False
        try:
            parsed = urllib.parse.urlsplit(origin)
        except ValueError:
            return False
        if (
            parsed.scheme != "http"
            or parsed.username
            or parsed.password
            or not parsed.netloc
        ):
            return False
        host_header = (self.headers.get("Host") or "").strip().lower()
        return parsed.netloc.lower() == host_header

    def _read_json_body(self) -> Dict[str, Any]:
        length_hdr = self.headers.get("Content-Length", "0")
        try:
            length = int(length_hdr)
        except ValueError as exc:
            raise ValueError("Invalid Content-Length") from exc
        if length <= 0 or length > MAX_REQUEST_BODY:
            raise ValueError(f"Request body must be between 1 and {MAX_REQUEST_BODY} bytes")
        raw = self.rfile.read(length)
        data = json.loads(raw.decode("utf-8"))
        if not isinstance(data, dict):
            raise ValueError("JSON body must be an object")
        return data

    def _serve_static(self, rel_path: str) -> None:
        clean = "index.html" if rel_path in ("", "/") else rel_path.lstrip("/")
        target = (STATIC_DIR / clean).resolve()
        if not target.is_relative_to(STATIC_DIR.resolve()) or not target.is_file():
            self._send_json(HTTPStatus.NOT_FOUND, {"error": "Not found"})
            return
        try:
            content = target.read_bytes()
        except OSError as exc:
            self._send_json(HTTPStatus.INTERNAL_SERVER_ERROR, {"error": str(exc)})
            return
        ctype, _ = mimetypes.guess_type(str(target))
        self.send_response(HTTPStatus.OK)
        self._common_headers()
        self.send_header("Content-Security-Policy", CONTENT_SECURITY_POLICY)
        self.send_header("Content-Type", ctype or "application/octet-stream")
        self.send_header("Content-Length", str(len(content)))
        self.send_header("Cache-Control", "no-cache")
        self.end_headers()
        self.wfile.write(content)

    def do_GET(self) -> None:
        if not self._host_header_ok():
            self._send_json(HTTPStatus.FORBIDDEN, {"error": "Invalid Host header"})
            return
        path = self.path.split("?", 1)[0]
        if path == "/api/devices":
            try:
                self._send_json(HTTPStatus.OK, {"devices": load_devices()})
            except (OSError, ValueError) as exc:
                self._send_json(HTTPStatus.INTERNAL_SERVER_ERROR, {"error": str(exc)})
            return
        if path == "/api/health":
            self._send_json(HTTPStatus.OK, {"status": "ok"})
            return
        self._serve_static(path)

    def do_POST(self) -> None:
        if not self._host_header_ok():
            self._send_json(HTTPStatus.FORBIDDEN, {"error": "Invalid Host header"})
            return
        if not self._origin_ok():
            self._send_json(HTTPStatus.FORBIDDEN, {"error": "Cross-origin request rejected"})
            return
        content_type = (self.headers.get("Content-Type") or "").split(";", 1)[0].strip().lower()
        if content_type != "application/json":
            self._send_json(
                HTTPStatus.UNSUPPORTED_MEDIA_TYPE,
                {"error": "Content-Type must be application/json"},
            )
            return
        path = self.path.split("?", 1)[0]
        try:
            body = self._read_json_body()
        except (ValueError, json.JSONDecodeError) as exc:
            self._send_json(HTTPStatus.BAD_REQUEST, {"error": str(exc)})
            return

        try:
            if path == "/api/check":
                query = OtaQuery(
                    model=_string_field(body, "model"),
                    sw_version=_string_field(body, "swVersion"),
                    public_model=_string_field(body, "publicModel"),
                    hw_ver=_string_field(body, "hwVer"),
                    vgc_sw_ver=_string_field(body, "vgcSwVer", "17.2.1"),
                    vgc_cu=_string_field(body, "vgcCu", "V000"),
                    ch=_string_field(body, "ch", "N"),
                    cu=_string_field(body, "cu", "N"),
                    cy=_string_field(body, "cy", "IN"),
                    language=_string_field(body, "language", "en_IN"),
                    host=_string_field(body, "host", DEFAULT_API_HOST),
                    is_full=_bool_field(body, "isFull", True),
                    auto_fallback=_bool_field(body, "autoFallback", True),
                    imei=_string_field(body, "imei"),
                    version_override=_string_field(body, "versionOverride"),
                    full_ver_override=_string_field(body, "fullVerOverride"),
                )
                result = check_update(query)
                self._send_json(HTTPStatus.OK, result)
                return

            if path == "/api/validate-model":
                res = validate_model(
                    model=_string_field(body, "model"),
                    host=_string_field(body, "host", DEFAULT_API_HOST),
                    cy=_string_field(body, "cy", "IN"),
                )
                self._send_json(HTTPStatus.OK, res)
                return

            if path == "/api/changelog":
                res = fetch_changelog(_string_field(body, "url"))
                self._send_json(HTTPStatus.OK, res)
                return

            self._send_json(HTTPStatus.NOT_FOUND, {"error": "Unknown API endpoint"})
        except ValueError as exc:
            self._send_json(HTTPStatus.BAD_REQUEST, {"error": str(exc)})
        except (urllib.error.URLError, RuntimeError, TimeoutError, OSError) as exc:
            self._send_json(HTTPStatus.BAD_GATEWAY, {"error": f"Upstream OTA request failed: {exc}"})
        except Exception as exc:  # pragma: no cover - defensive last resort
            sys.stderr.write(f"[HTTP] Unhandled error: {exc}\n")
            self._send_json(HTTPStatus.INTERNAL_SERVER_ERROR, {"error": "Internal server error"})


def create_server(
    host: str = "127.0.0.1",
    port: int = 8765,
    allowed_hosts: set[str] | None = None,
) -> ThreadingHTTPServer:
    """Create a configured ThreadingHTTPServer instance."""
    srv = ThreadingHTTPServer((host, port), OtaRequestHandler)
    if allowed_hosts is not None:
        srv.allowed_hosts = {h.lower() for h in allowed_hosts}
    elif host in LOOPBACK_HOSTS:
        srv.allowed_hosts = {"127.0.0.1", "localhost", "::1"}
    else:
        # Non-loopback binds are explicitly opted into by the operator.
        srv.allowed_hosts = None
    return srv


def main() -> int:
    parser = argparse.ArgumentParser(description="Run Vivo/iQOO India OTA Checker web server")
    parser.add_argument("--host", default="127.0.0.1", help="Bind address (default: 127.0.0.1)")
    parser.add_argument("--port", type=int, default=8765, help="Bind port (default: 8765)")
    args = parser.parse_args()

    srv = create_server(args.host, args.port)
    print(f"Vivo/iQOO India OTA Checker running at http://{args.host}:{srv.server_address[1]}")
    try:
        srv.serve_forever()
    except KeyboardInterrupt:
        print("\nShutting down.")
    finally:
        srv.server_close()
    return 0


if __name__ == "__main__":
    sys.exit(main())
