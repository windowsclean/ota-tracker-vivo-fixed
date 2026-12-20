# Vivo / iQOO India OTA Checker

Mobile-friendly local web app and CLI for checking official Indian (`IN` / `W30`) firmware packages, SHA-256 checksums, changelogs, and direct `vivoglobal.com` CDN download links.

## Requirements

- Python 3.9+
- No mandatory third-party Python packages.
- AES-128-CBC uses the `openssl` CLI or the `cryptography` package when available,
  and falls back to a built-in pure-Python implementation otherwise.

## Run the Web App

```bash
cd /storage/emulated/0/Download/vivo-india-ota-checker
python3 server.py --host 127.0.0.1 --port 8765
```

Then open `http://127.0.0.1:8765` in your browser. The UI includes a web
manifest, icons, and a small service worker so it can be installed as a PWA
and still opens its shell when offline.

The server binds to loopback by default and rejects:

- non-loopback `Host` headers (unless bound to a non-loopback address explicitly),
- cross-origin `Origin` headers,
- requests without `Content-Type: application/json`.

Do not expose the server to untrusted networks. It proxies requests to official vivo/iQOO OTA endpoints and sends a synthetic, Luhn-valid IMEI unless you supply your own in Advanced Parameters. A real IMEI you enter is sent to vivo's OTA server for that check and is not stored in browser history or server logs.

## Run via CLI

```bash
python3 ota_client.py --model PD2453F_EX --public-model I2405 --sw 17.2.11.5.W30 --vgc-sw 17.2.1
```

## Run Tests

```bash
python3 -m unittest discover -s . -p "test_*.py" -v
```

## API Endpoints

- `GET /api/health` — server health check.
- `GET /api/devices` — verified Indian device presets from `devices_in.json`.
- `POST /api/check` — encrypted OTA update query with optional full-to-incremental fallback.
- `POST /api/validate-model` — model-code recognition check via `/beta/query`.
- `POST /api/changelog` — fetch and sanitize text from an official vivo/vivoglobal changelog URL.

All upstream requests validate HTTPS official domains, re-validate redirect targets, and enforce bounded response sizes.
