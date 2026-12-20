# OTA Tracker (vivo / iQOO India) — fixed build v1.1.1

Hardened rebuild of the vivo/iQOO India OTA checker Android app
(`com.otatracker.vivo`, v1.1.1, versionCode 3, minSdk 26, targetSdk 35,
permission: `INTERNET` only), plus the matching fixed Python reference checker
and web UI.

## Compatibility

- Tested on **iQOO Neo 10** only.
- Should work on all vivo/iQOO phones (Android 8.0+ / minSdk 26).

## Download

Get the signed APK and full source archive from the
[**v1.1.1 release**](https://github.com/windowsclean/ota-tracker-vivo-fixed/releases/tag/v1.1.1):

| Asset | Description |
| --- | --- |
| `ota-tracker-1.1.1-fixed.apk` | Signed, aligned, installable APK (6.8 MB) |
| `ota-tracker-v1.1.1-source.zip` | Full decoded apktool project, `SafeNet.java`, align tool, `BUILD.md`, throwaway debug keystore, and the untouched original 1.1.0 APK (27 MB) |

APK SHA-256:
`18bfab06c661acfcad3b0c03e7d8fdde24eb8f0f0e494cb7afb33ab69a7e04c7`

The APK is signed with a throwaway debug key (documented in `BUILD.md`). If the
old build is installed with a different signature, uninstall it first before
installing this one.

## What was fixed

- `OtaProtocolKt.syntheticImei()` now returns a 15-digit Luhn-valid IMEI with
  prefix `86` using `SecureRandom`.
- `OtaProtocolKt.encodeForm()` validates OTA parameters via
  `SafeNet.sanitizeForm` (required `model`/`swVer`, token/length checks, IMEI
  digits, defaults, `.V000L1` normalization) to prevent parameter injection.
- `OtaHttp.postEncrypted()` rejects non-official URLs, caps response and
  decompressed gzip reads at 2 MiB, and keeps redirects disabled.
- `OtaCrypto.decryptResponse()` validates JVQ envelope bounds, 16-byte
  ciphertext block alignment, CRC32(`raw[10:offset]`) vs `raw[2:10]`, and
  accepts plain JSON responses like the Python client.
- `OtaClient.resolveDownload()` validates `pk` and returned download links as
  official HTTPS `*.vivoglobal.com` URLs.
- `ZipVerifier` validates URLs and follows redirects only to official HTTPS
  hosts (max 5, with connection cleanup); ZIP entry/range bounds remain intact.
- No app permissions were added; manifest version was updated to `1.1.1`
  (versionCode 3).

The Python checker (`python/ota_client.py`, `python/server.py`, static web UI,
tests) received the equivalent fixes: redirect/host validation, bounded
response and gzip reads, strict JSON null handling, JVQ envelope CRC checks,
Luhn-valid synthetic IMEI, parameter sanitization, and safe download-link
verification. Its 20 unit tests pass.

## Repository layout

```
android/
  AndroidManifest.xml, apktool.yml
  native-src/com/otatracker/vivo/SafeNet.java   # injected security helper source
  native-stubs/com/otatracker/vivo/OtaException.java
  smali_classes2/com/otatracker/vivo/           # patched smali classes
  tools/align_apk.py                            # zipalign-equivalent aligner
python/
  ota_client.py, server.py, devices_in.json, test_ota_checker.py, README.md
  static/                                       # PWA web UI
BUILD.md                                        # full rebuild/sign/verify notes
```

The complete decoded project (`app/` with all resources and smali) is provided
in the release source archive; this repository carries the patched files for
easy review.

## Rebuild the native app

See `BUILD.md`. In short, from the full `app/` project:

```sh
apktool b app -o out-unsigned.apk
python3 tools/align_apk.py out-unsigned.apk out-aligned.apk
apksigner sign --ks debug.keystore --ks-pass pass:android \
  --ks-key-alias androiddebugkey --key-pass pass:android \
  --out ota-tracker-1.1.1-fixed.apk out-aligned.apk
apksigner verify --verbose ota-tracker-1.1.1-fixed.apk
```

Any change to `SafeNet.java` must be compiled with `javac --release 8`,
converted with `d8 --min-api 26`, disassembled to smali with `baksmali`, and
copied to `app/smali_classes2/com/otatracker/vivo/SafeNet.smali` before
building.

## Run the Python checker

```sh
cd python
python3 server.py --host 127.0.0.1 --port 8765
# then open http://127.0.0.1:8765
```

CLI:

```sh
python3 ota_client.py --model PD2453F_EX --public-model I2405 --sw 17.2.11.5.W30 --vgc-sw 17.2.1
```

Tests:

```sh
cd python && python3 -m unittest discover -s . -p "test_*.py" -v
```

See `python/README.md` for endpoints and privacy notes.

## Notes

- This is an unofficial community rebuild of a third-party OTA tracker; it is
  not affiliated with vivo or iQOO.
- The app talks only to official `*.vivoglobal.com` HTTPS hosts.
- Use of a synthetic IMEI is the default; a real IMEI entered manually is sent
  to vivo's OTA server for that check and is not persisted.
