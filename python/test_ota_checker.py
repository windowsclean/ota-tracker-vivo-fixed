#!/usr/bin/env python3
"""Unit and HTTP API integration tests for Vivo/iQOO India OTA Checker."""

from __future__ import annotations

import base64
import json
import threading
import unittest
import urllib.error
import urllib.request
from unittest.mock import patch

import ota_client
import server


class OtaClientTests(unittest.TestCase):
    def test_encode_decode_round_trip(self) -> None:
        sample = {"retcode": 0, "data": {"patch": {"version": "17.2.11.5.W30.V000L1"}}}
        raw_json = json.dumps(sample)
        envelope = ota_client.encode_jvq(raw_json)
        self.assertTrue(envelope.startswith(("ACw", "ACo")))
        self.assertEqual(ota_client.decode_jvq(envelope), sample)

    def test_pure_python_aes_matches_nist_vector_and_round_trips(self) -> None:
        key = bytes.fromhex("000102030405060708090a0b0c0d0e0f")
        plaintext = bytes.fromhex("00112233445566778899aabbccddeeff")
        ciphertext = ota_client._aes128_encrypt_block(plaintext, key)
        self.assertEqual(ciphertext.hex(), "69c4e0d86a7b0430d8cdb78070b4c55a")
        self.assertEqual(ota_client._aes128_decrypt_block(ciphertext, key), plaintext)
        for message in (b"", b"hello", b"a" * 16, b"x" * 1000):
            encrypted = ota_client._aes_cbc_pure(message, False)
            self.assertEqual(ota_client._aes_cbc_pure(encrypted, True), message)

    def test_decode_plain_json_and_reject_invalid(self) -> None:
        self.assertEqual(ota_client.decode_jvq('{"retcode": 210}'), {"retcode": 210})
        with self.assertRaises(ValueError):
            ota_client.decode_jvq("   ")
        with self.assertRaises(ValueError):
            ota_client.decode_jvq("AAAA")

    def test_decode_jvq_rejects_corrupted_crc(self) -> None:
        envelope = ota_client.encode_jvq(json.dumps({"retcode": 0}))
        raw = bytearray(base64.urlsafe_b64decode(envelope + "=" * (-len(envelope) % 4)))
        raw[2] ^= 0xFF
        tampered = base64.urlsafe_b64encode(bytes(raw)).decode("ascii")
        with self.assertRaisesRegex(ValueError, "CRC"):
            ota_client.decode_jvq(tampered)

    def test_is_official_url(self) -> None:
        self.assertTrue(ota_client.is_official_url("https://in-sysup-ltdl.vivoglobal.com/a.zip"))
        self.assertTrue(ota_client.is_official_url("https://sysupgrade-api.vivoglobal.com/pk/redir.do?x=1"))
        self.assertTrue(ota_client.is_official_url("https://vivoglobal.com/a.zip"))
        self.assertFalse(ota_client.is_official_url("http://in-sysup-ltdl.vivoglobal.com/a.zip"))
        self.assertFalse(ota_client.is_official_url("https://vivoglobal.com.evil.org/a.zip"))
        self.assertFalse(ota_client.is_official_url("https://user:pass@vivoglobal.com/a.zip"))
        self.assertFalse(ota_client.is_official_url("https://in-sysup-ltdl.vivoglobal.com:8443/a.zip"))
        self.assertFalse(ota_client.is_official_url("https://in-sysup-ltdl.vivoglobal.com/a\n.zip"))
        self.assertFalse(ota_client.is_official_url("https://vivo.com/x"))
        self.assertTrue(ota_client.is_official_url("https://vivo.com/x", allow_vivo_cn=True))
        self.assertTrue(ota_client.is_official_url("https://vivo.com.cn/x", allow_vivo_cn=True))

    def test_redirect_handler_rejects_non_official_targets(self) -> None:
        handler = ota_client._OfficialRedirectHandler()
        req = urllib.request.Request("https://sysupgrade-api.vivoglobal.com/x")
        for bad in (
            "https://evil.example/x",
            "http://in-sysup-ltdl.vivoglobal.com/x",
            "https://in-sysup-ltdl.vivoglobal.com:8443/x",
        ):
            with self.assertRaises(ValueError):
                handler.redirect_request(req, None, 302, "Found", {}, bad)

    def test_normalize_sw_version(self) -> None:
        self.assertEqual(
            ota_client.normalize_sw_version("17.2.11.5.W30"),
            "17.2.11.5.W30.V000L1",
        )
        self.assertEqual(
            ota_client.normalize_sw_version("17.2.11.5.W30.V000L1"),
            "17.2.11.5.W30.V000L1",
        )
        self.assertEqual(
            ota_client.normalize_sw_version("17.2.11.5.W30.V000L2"),
            "17.2.11.5.W30.V000L2",
        )
        self.assertEqual(
            ota_client.normalize_sw_version("17.2.11.5.W30.CUSTOM"),
            "17.2.11.5.W30.CUSTOM",
        )

    def test_build_ota_params_normalizes_w30_build(self) -> None:
        q = ota_client.OtaQuery(
            model="PD2453F_EX",
            sw_version="17.2.11.5.W30",
            public_model="I2405",
            vgc_sw_ver="17.2.1",
            is_full=True,
        )
        params = ota_client.build_ota_params(q)
        self.assertEqual(params["model"], "PD2453F_EX")
        self.assertEqual(params["hwVer"], "PD2453F_EXMA")
        self.assertEqual(params["swVer"], "17.2.11.5.W30.V000L1")
        self.assertEqual(params["fullVer"], "PD2453F_EX_A_17.2.11.5.W30.V000L1")
        self.assertEqual(params["version"], "PD2453F_EX_N_PD2453F_EXMA_17.2.11.5.W30.V000L1")
        self.assertEqual(params["cy"], "IN")
        self.assertEqual(params["isFull"], "1")
        self.assertEqual(params["vgcSwVer"], "17.2.1")
        self.assertEqual(params["vgcCu"], "V000")
        imei = params["imei"]
        self.assertRegex(imei, r"^\d{15}$")
        self.assertEqual(imei[-1], ota_client._luhn_check_digit(imei[:-1]))

    def test_build_ota_params_rejects_injection_and_bad_fields(self) -> None:
        invalid_queries = [
            ota_client.OtaQuery(model="PD2453F_EX&isFull=1", sw_version="17.2.11.5.W30"),
            ota_client.OtaQuery(model="PD2453F_EX", sw_version="17.2.11.5.W30\nimei=1"),
            ota_client.OtaQuery(model="PD2453F_EX", sw_version="17.2.11.5.W30", cy="IN&cu=X"),
            ota_client.OtaQuery(model="PD2453F_EX", sw_version="17.2.11.5.W30", imei="abc123"),
            ota_client.OtaQuery(model="PD2453F_EX", sw_version="17.2.11.5.W30", language="en_IN;drop"),
            ota_client.OtaQuery(model="PD2453F_EX", sw_version="17.2.11.5.W30", public_model="I2405&x=y"),
        ]
        for query in invalid_queries:
            with self.assertRaises(ValueError):
                ota_client.build_ota_params(query)

    def test_validate_api_host_rejects_unknown(self) -> None:
        self.assertEqual(
            ota_client.validate_api_host(" SYSUpgrade-API.vivoglobal.com "),
            "sysupgrade-api.vivoglobal.com",
        )
        with self.assertRaises(ValueError):
            ota_client.validate_api_host("evil.example")

    def test_check_update_fallback_full_to_incremental(self) -> None:
        calls = []

        def fake_post(host: str, path: str, plaintext: str, timeout: int = 20):
            calls.append((host, path, plaintext))
            if path == "/vgc/v2/getVgcAndPatch.do?":
                if "isFull=1" in plaintext:
                    return {"retcode": 210, "message": "无更新"}
                return {
                    "retcode": 0,
                    "data": {
                        "ext": {"isFull": 0},
                        "patch": {
                            "version": "17.2.12.0.W30.V000L1",
                            "pkName": "ota.zip",
                            "pkLen": "1073741824",
                            "pkSha256": "deadbeef",
                            "pk": "https://sysupgrade-api.vivoglobal.com/pk/redir.do?name=abc",
                            "h5Url": "https://sysupgrade-api.vivoglobal.com/changelog.html",
                        },
                    },
                }
            if path == "/pk/redirPost.do":
                return {"retcode": 0, "data": "https://in-sysup-ltdl.vivoglobal.com/ota.zip"}
            raise AssertionError(f"Unexpected path: {path}")

        with patch("ota_client.post_encrypted", side_effect=fake_post):
            res = ota_client.check_update(
                ota_client.OtaQuery(model="PD2453F_EX", sw_version="17.2.11.5.W30", is_full=True, auto_fallback=True)
            )

        self.assertTrue(res["found"])
        self.assertTrue(res["fallbackUsed"])
        self.assertFalse(res["queriedIsFull"])
        self.assertEqual(res["downloadUrl"], "https://in-sysup-ltdl.vivoglobal.com/ota.zip")
        self.assertEqual(res["sizeBytes"], 1073741824)
        self.assertEqual(len(calls), 3)

    def test_check_update_preserves_result_on_redirect_timeout(self) -> None:
        def fake_post(host: str, path: str, plaintext: str, timeout: int = 20):
            return {
                "retcode": 0,
                "data": {
                    "ext": {"isFull": 1},
                    "patch": {
                        "version": "17.2.12.0.W30.V000L1",
                        "pkName": "ota.zip",
                        "pkLen": "100",
                        "pkSha256": "deadbeef",
                        "pk": "https://sysupgrade-api.vivoglobal.com/pk/redir.do?name=abc",
                    },
                },
            }

        with patch("ota_client.post_encrypted", side_effect=fake_post), patch(
            "ota_client.resolve_download_url", side_effect=TimeoutError("timed out")
        ):
            res = ota_client.check_update(
                ota_client.OtaQuery(model="PD2453F_EX", sw_version="17.2.11.5.W30")
            )
        self.assertTrue(res["found"])
        self.assertIsNone(res["downloadUrl"])
        self.assertEqual(res["redirError"], "timed out")

    def test_resolve_redirect_dict_response(self) -> None:
        with patch(
            "ota_client.post_encrypted",
            return_value={
                "retcode": 0,
                "data": {"url": "https://in-sysup-ltdl.vivoglobal.com/ota.zip"},
            },
        ):
            url = ota_client.resolve_download_url(
                ota_client.DEFAULT_API_HOST,
                "https://sysupgrade-api.vivoglobal.com/pk/redir.do?name=abc",
            )
        self.assertEqual(url, "https://in-sysup-ltdl.vivoglobal.com/ota.zip")

    def test_fetch_changelog_rejects_non_official_url(self) -> None:
        with self.assertRaises(ValueError):
            ota_client.fetch_changelog("https://evil.example/changelog.html")
        with self.assertRaises(ValueError):
            ota_client.fetch_changelog("http://sysupgrade-api.vivoglobal.com/changelog.html")

    def test_devices_json_valid(self) -> None:
        devices = server.load_devices()
        self.assertGreaterEqual(len(devices), 5)
        for d in devices:
            self.assertIn("brand", d)
            self.assertIn("name", d)
            self.assertTrue(d["model"].endswith("_EX"))
            ota_client._validated_str(d["model"], "model", max_len=64, required=True)
            ota_client.normalize_sw_version(d["default_sw"])


class ServerIntegrationTests(unittest.TestCase):
    def setUp(self) -> None:
        self.srv = server.create_server("127.0.0.1", 0)
        self.port = self.srv.server_address[1]
        self.thread = threading.Thread(target=self.srv.serve_forever, daemon=True)
        self.thread.start()

    def tearDown(self) -> None:
        self.srv.shutdown()
        self.srv.server_close()

    def _post_json(self, path: str, payload: dict, headers: dict | None = None):
        req_headers = {"Content-Type": "application/json"}
        if headers:
            req_headers.update(headers)
        req = urllib.request.Request(
            f"http://127.0.0.1:{self.port}{path}",
            data=json.dumps(payload).encode("utf-8"),
            headers=req_headers,
            method="POST",
        )
        return urllib.request.urlopen(req)

    def test_devices_and_static_index(self) -> None:
        with urllib.request.urlopen(f"http://127.0.0.1:{self.port}/") as r:
            self.assertEqual(r.status, 200)
            self.assertIn(b"Vivo / iQOO India OTA Checker", r.read())
            self.assertIn("Content-Security-Policy", r.headers)
            self.assertEqual(r.headers.get("X-Content-Type-Options"), "nosniff")
            self.assertEqual(r.headers.get("X-Frame-Options"), "DENY")
        with urllib.request.urlopen(f"http://127.0.0.1:{self.port}/api/devices") as r:
            data = json.loads(r.read().decode("utf-8"))
            self.assertTrue(any(d["model"] == "PD2453F_EX" for d in data["devices"]))
        with urllib.request.urlopen(f"http://127.0.0.1:{self.port}/api/health") as r:
            self.assertEqual(json.loads(r.read().decode("utf-8")), {"status": "ok"})
        manifest = json.loads(
            urllib.request.urlopen(f"http://127.0.0.1:{self.port}/manifest.json").read().decode("utf-8")
        )
        self.assertEqual({icon["sizes"] for icon in manifest["icons"]}, {"192x192", "512x512"})
        for asset in ("/icon-192.png", "/icon-512.png", "/sw.js"):
            with urllib.request.urlopen(f"http://127.0.0.1:{self.port}{asset}") as r:
                self.assertEqual(r.status, 200)
                self.assertTrue(r.read())

    def test_api_check_and_reject_bad_host(self) -> None:
        mock_res = {
            "found": True,
            "host": "sysupgrade-api.vivoglobal.com",
            "version": "17.2.11.5.W30.V000L1",
            "downloadUrl": "https://in-sysup-ltdl.vivoglobal.com/test.zip",
            "raw": {},
        }
        with patch("server.check_update", return_value=mock_res):
            with self._post_json(
                "/api/check", {"model": "PD2453F_EX", "swVersion": "17.2.11.5.W30"}
            ) as r:
                body = json.loads(r.read().decode("utf-8"))
                self.assertTrue(body["found"])
                self.assertEqual(body["version"], "17.2.11.5.W30.V000L1")

        with self.assertRaises(urllib.error.HTTPError) as ctx:
            self._post_json(
                "/api/check",
                {"model": "PD2453F_EX", "swVersion": "17.2.11.5.W30", "host": "evil.example"},
            )
        self.assertEqual(ctx.exception.code, 400)

        with self.assertRaises(urllib.error.HTTPError) as ctx:
            self._post_json(
                "/api/check",
                {"model": "PD2453F_EX&isFull=1", "swVersion": "17.2.11.5.W30"},
            )
        self.assertEqual(ctx.exception.code, 400)

    def test_null_fields_use_defaults_and_wrong_types_rejected(self) -> None:
        captured = {}

        def fake_check(query):
            captured["query"] = query
            return {"found": False, "retcode": 210, "raw": {}}

        with patch("server.check_update", side_effect=fake_check):
            with self._post_json(
                "/api/check",
                {
                    "model": "PD2453F_EX",
                    "swVersion": "17.2.11.5.W30",
                    "hwVer": None,
                    "imei": None,
                    "isFull": None,
                    "autoFallback": None,
                    "host": None,
                },
            ) as r:
                self.assertEqual(r.status, 200)
        q = captured["query"]
        self.assertEqual(q.hw_ver, "")
        self.assertEqual(q.imei, "")
        self.assertTrue(q.is_full)
        self.assertTrue(q.auto_fallback)
        self.assertEqual(q.host, server.DEFAULT_API_HOST)

        for bad_payload in (
            {"model": 123, "swVersion": "17.2.11.5.W30"},
            {"model": "PD2453F_EX", "swVersion": "17.2.11.5.W30", "isFull": "false"},
            {"model": "PD2453F_EX", "swVersion": "17.2.11.5.W30", "host": 5},
        ):
            with self.assertRaises(urllib.error.HTTPError) as ctx:
                self._post_json("/api/check", bad_payload)
            self.assertEqual(ctx.exception.code, 400)

    def test_remote_cross_origin_and_non_json_rejected(self) -> None:
        payload = {"model": "PD2453F_EX", "swVersion": "17.2.11.5.W30"}

        with self.assertRaises(urllib.error.HTTPError) as ctx:
            self._post_json("/api/check", payload, headers={"Origin": "http://evil.example"})
        self.assertEqual(ctx.exception.code, 403)

        req = urllib.request.Request(
            f"http://127.0.0.1:{self.port}/api/check",
            data=json.dumps(payload).encode("utf-8"),
            headers={"Content-Type": "text/plain"},
            method="POST",
        )
        with self.assertRaises(urllib.error.HTTPError) as ctx:
            urllib.request.urlopen(req)
        self.assertEqual(ctx.exception.code, 415)

        with self.assertRaises(urllib.error.HTTPError) as ctx:
            self._post_json("/api/check", payload, headers={"Host": "evil.example"})
        self.assertEqual(ctx.exception.code, 403)

        with self.assertRaises(urllib.error.HTTPError) as ctx:
            urllib.request.urlopen(
                urllib.request.Request(
                    f"http://127.0.0.1:{self.port}/api/health",
                    headers={"Host": "evil.example"},
                )
            )
        self.assertEqual(ctx.exception.code, 403)

    def test_same_origin_accepted(self) -> None:
        mock_res = {"found": False, "retcode": 210, "raw": {}}
        with patch("server.check_update", return_value=mock_res):
            with self._post_json(
                "/api/check",
                {"model": "PD2453F_EX", "swVersion": "17.2.11.5.W30"},
                headers={"Origin": f"http://127.0.0.1:{self.port}"},
            ) as r:
                self.assertEqual(r.status, 200)


if __name__ == "__main__":
    unittest.main()
