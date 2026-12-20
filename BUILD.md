# OTA Tracker native rebuild (v1.1.1 / versionCode 3)

The installed APK was decompiled with `apktool` into `app/`, patched at the
smali level, rebuilt with `apktool b`, aligned, signed, and installed on the
device.

## Artifacts

- `ota-tracker-1.1.0-original.apk` — untouched APK pulled before changes.
- `ota-tracker-1.1.1-fixed.apk` — rebuilt, aligned, and signed working APK.
  - SHA-256: `18bfab06c661acfcad3b0c03e7d8fdde24eb8f0f0e494cb7afb33ab69a7e04c7`
  - Also copied to `/sdcard/Download/ota-tracker-1.1.1-fixed.apk`.
- `debug.keystore` — local debug signing key (password/alias: `android` /
  `androiddebugkey`). Keep it for future updates; otherwise Android requires
  uninstalling the old package first.
- `app/` — decoded apktool project containing the patched smali/resources.
- `native-src/com/otatracker/vivo/SafeNet.java` — source for the injected
  security helper class.
- `tools/align_apk.py` — zipalign-equivalent STORED-entry aligner (4-byte,
  `.so` files 16 KiB) used before signing.

## Native fixes applied

- `OtaProtocolKt.syntheticImei()` now returns a 15-digit Luhn-valid IMEI with
  prefix `86` using `SecureRandom`.
- `OtaProtocolKt.encodeForm()` validates OTA parameters via `SafeNet.sanitizeForm`
  (required `model`/`swVer`, token/length checks, IMEI digits, defaults, `.V000L1`
  normalization) to prevent parameter injection.
- `OtaHttp.postEncrypted()` rejects non-official URLs, caps response and
  decompressed gzip reads at 2 MiB, and keeps redirects disabled.
- `OtaCrypto.decryptResponse()` validates JVQ envelope bounds, 16-byte
  ciphertext block alignment, CRC32(`raw[10:offset]`) vs `raw[2:10]`, and
  accepts plain JSON responses like the Python client.
- `OtaClient.resolveDownload()` validates `pk` and returned download links as
  official HTTPS `*.vivoglobal.com` URLs.
- `ZipVerifier` validates URLs and follows redirects only to official HTTPS
  hosts (max 5, with connection cleanup); ZIP entry/range bounds remain intact.
- No app permissions were added; manifest version updated to `1.1.1` (code 3).

## Verification

- `apksigner verify`: v2 and v3 signatures valid.
- ZIP alignment verified for all STORED entries (`resources.arsc` 4-byte,
  native `.so` 16 KiB).
- `SafeNet` JVM tests passed: Luhn IMEI, URL allow/deny rules, envelope CRC
  checks, parameter validation/normalization, 2 MiB read limit.
- Installed and launched `com.otatracker.vivo` v1.1.1; process stayed alive
  with no `FATAL EXCEPTION` in logcat.
- Tested on **iQOO Neo 10** only; should work on all vivo/iQOO phones
  (Android 8.0+ / minSdk 26).
- Python checker test suite still passes: 20 tests OK.

## Rebuild notes

Rebuilding from `app/` requires `apktool b app -o out-unsigned.apk`, then
`python3 tools/align_apk.py out-unsigned.apk out-aligned.apk`, then
`apksigner sign ...`. Any change to `SafeNet.java` must be compiled with
`javac --release 8`, converted with `d8 --min-api 26`, disassembled to smali
with `baksmali`, and copied to
`app/smali_classes2/com/otatracker/vivo/SafeNet.smali` before building.
