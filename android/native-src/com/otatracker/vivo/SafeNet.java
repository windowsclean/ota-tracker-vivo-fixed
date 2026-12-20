package com.otatracker.vivo;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URI;
import java.net.URL;
import java.security.SecureRandom;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Pattern;
import java.util.zip.CRC32;

/** Security hardening helpers injected into the decompiled OTA Tracker build. */
public final class SafeNet {
    private static final int MAX_RESPONSE_BYTES = 2 * 1024 * 1024;
    private static final int MAX_REDIRECTS = 5;
    private static final SecureRandom RANDOM = new SecureRandom();

    private static final Pattern TOKEN = Pattern.compile("^[A-Za-z0-9_.-]+$");
    private static final Pattern LANGUAGE = Pattern.compile("^[A-Za-z]{2,3}(?:[_-][A-Za-z0-9]{2,8})?$");
    private static final Pattern IMEI = Pattern.compile("^\\d{14,16}$");
    private static final Pattern PLAIN_W_BUILD = Pattern.compile("^\\d+(?:\\.\\d+){2,}\\.W\\d+$");

    private SafeNet() {
    }

    public static String syntheticImei() {
        StringBuilder body = new StringBuilder(15);
        body.append("86");
        for (int i = 0; i < 12; i++) {
            body.append((char) ('0' + RANDOM.nextInt(10)));
        }
        String digits = body.toString();
        int sum = 0;
        for (int i = 0; i < digits.length(); i++) {
            int digit = digits.charAt(digits.length() - 1 - i) - '0';
            if ((i & 1) == 0) {
                digit *= 2;
                if (digit > 9) {
                    digit -= 9;
                }
            }
            sum += digit;
        }
        int check = (10 - (sum % 10)) % 10;
        return digits + check;
    }

    public static boolean isOfficialUrl(String url) {
        return isOfficialUrl(url, false);
    }

    public static boolean isOfficialUrl(String url, boolean allowVivoCn) {
        if (url == null) {
            return false;
        }
        for (int i = 0; i < url.length(); i++) {
            char c = url.charAt(i);
            if (c < 0x20 || c == 0x7f) {
                return false;
            }
        }
        String cleaned = url.trim();
        if (cleaned.isEmpty()) {
            return false;
        }
        try {
            URI uri = new URI(cleaned);
            if (!"https".equalsIgnoreCase(uri.getScheme())) {
                return false;
            }
            if (uri.getRawUserInfo() != null || uri.getUserInfo() != null) {
                return false;
            }
            String host = uri.getHost();
            if (host == null || host.isEmpty()) {
                return false;
            }
            host = host.toLowerCase(Locale.US);
            int port = uri.getPort();
            if (port != -1 && port != 443) {
                return false;
            }
            if (host.equals("vivoglobal.com") || host.endsWith(".vivoglobal.com")) {
                return true;
            }
            if (allowVivoCn && (host.equals("vivo.com")
                    || host.equals("vivo.com.cn")
                    || host.endsWith(".vivo.com")
                    || host.endsWith(".vivo.com.cn"))) {
                return true;
            }
            return false;
        } catch (Exception e) {
            return false;
        }
    }

    public static void checkOfficialUrl(String url) throws OtaException {
        if (!isOfficialUrl(url, false)) {
            throw new OtaException("Refusing non-official OTA URL");
        }
    }

    public static HttpURLConnection openOfficialHead(String url) throws Exception {
        return openOfficial(url, "HEAD", null, 15000, 30000);
    }

    public static HttpURLConnection openOfficialRange(String url, long start, long end) throws Exception {
        return openOfficial(url, "GET", "bytes=" + start + "-" + end, 15000, 45000);
    }

    private static HttpURLConnection openOfficial(
            String url, String method, String range, int connectTimeout, int readTimeout) throws Exception {
        String current = url == null ? "" : url.trim();
        for (int hops = 0; hops <= MAX_REDIRECTS; hops++) {
            if (!isOfficialUrl(current, false)) {
                throw new OtaException("Refusing redirect to non-official URL");
            }
            HttpURLConnection conn = (HttpURLConnection) new URL(current).openConnection();
            try {
                conn.setRequestMethod(method);
                conn.setConnectTimeout(connectTimeout);
                conn.setReadTimeout(readTimeout);
                conn.setInstanceFollowRedirects(false);
                conn.setRequestProperty("User-Agent", "VivoOtaTracker/1.0 (Android)");
                conn.setRequestProperty("Accept-Encoding", "identity");
                if (range != null) {
                    conn.setRequestProperty("Range", range);
                }
                int code = conn.getResponseCode();
                if (code == 301 || code == 302 || code == 303 || code == 307 || code == 308) {
                    String location = conn.getHeaderField("Location");
                    conn.disconnect();
                    if (location == null || location.trim().isEmpty()) {
                        throw new OtaException("Redirect response missing Location header");
                    }
                    if (hops == MAX_REDIRECTS) {
                        throw new OtaException("Too many redirects");
                    }
                    URL base = new URL(current);
                    current = new URL(base, location.trim()).toString();
                    continue;
                }
                return conn;
            } catch (Exception e) {
                conn.disconnect();
                throw e;
            }
        }
        throw new OtaException("Too many redirects");
    }

    public static byte[] readLimited(InputStream in) throws IOException, OtaException {
        if (in == null) {
            throw new IOException("Response stream is null");
        }
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buffer = new byte[8192];
        int total = 0;
        int read;
        while ((read = in.read(buffer)) != -1) {
            if (read == 0) {
                continue;
            }
            total += read;
            if (total > MAX_RESPONSE_BYTES) {
                throw new OtaException("Response exceeds " + MAX_RESPONSE_BYTES + " byte limit");
            }
            out.write(buffer, 0, read);
        }
        return out.toByteArray();
    }

    public static void verifyEnvelope(byte[] raw, int offset) throws OtaException {
        if (raw == null) {
            throw new OtaException("Empty response envelope");
        }
        if (offset < 16 || offset >= raw.length || ((raw.length - offset) & 15) != 0) {
            throw new OtaException("Unexpected OTA response envelope layout");
        }
        CRC32 crc = new CRC32();
        crc.update(raw, 10, offset - 10);
        long actual = crc.getValue();
        long expected = 0L;
        for (int i = 2; i < 10; i++) {
            expected = (expected << 8) | (raw[i] & 0xffL);
        }
        if (expected != actual) {
            throw new OtaException("OTA response envelope CRC mismatch");
        }
    }

    public static void sanitizeForm(Map<String, Object> map) throws OtaException {
        if (map == null) {
            throw new OtaException("Missing OTA parameters");
        }
        String model = validate(map.get("model"), "model", 64, TOKEN, true);
        map.put("model", model);

        if (map.containsKey("dModel")) {
            map.put("dModel", validate(map.get("dModel"), "dModel", 64, TOKEN, false));
        }

        Object imeiValue = map.get("imei");
        String imei;
        if (imeiValue == null || (imeiValue instanceof String && ((String) imeiValue).trim().isEmpty())) {
            imei = syntheticImei();
        } else {
            imei = validate(imeiValue, "imei", 16, IMEI, true);
        }
        map.put("imei", imei);

        if (map.containsKey("public_model")) {
            map.put("public_model", validate(map.get("public_model"), "public_model", 64, TOKEN, false));
        }

        String hwVer = "";
        if (map.containsKey("hwVer")) {
            hwVer = validate(map.get("hwVer"), "hwVer", 64, TOKEN, false);
            if (hwVer.isEmpty()) {
                hwVer = model + "MA";
            }
            map.put("hwVer", hwVer);
        }

        String swVer = validate(map.get("swVer"), "swVer", 128, TOKEN, true);
        String normalizedSw = swVer;
        if (PLAIN_W_BUILD.matcher(swVer).matches()) {
            normalizedSw = swVer + ".V000L1";
        }
        map.put("swVer", normalizedSw);
        if (!normalizedSw.equals(swVer)) {
            replaceSuffix(map, "version", swVer, normalizedSw);
            replaceSuffix(map, "fullVer", swVer, normalizedSw);
        }

        if (map.containsKey("version")) {
            map.put("version", validate(map.get("version"), "version", 192, TOKEN, false));
        }
        if (map.containsKey("fullVer")) {
            map.put("fullVer", validate(map.get("fullVer"), "fullVer", 192, TOKEN, false));
        }

        if (map.containsKey("vgcSwVer")) {
            String v = validate(map.get("vgcSwVer"), "vgcSwVer", 32, TOKEN, false);
            map.put("vgcSwVer", v.isEmpty() ? "17.2.1" : v);
        }
        if (map.containsKey("vgcCu")) {
            String v = validate(map.get("vgcCu"), "vgcCu", 16, TOKEN, false);
            map.put("vgcCu", v.isEmpty() ? "V000" : v);
        }
        if (map.containsKey("ch")) {
            String v = validate(map.get("ch"), "ch", 16, TOKEN, false);
            map.put("ch", v.isEmpty() ? "N" : v);
        }
        if (map.containsKey("cu")) {
            String v = validate(map.get("cu"), "cu", 16, TOKEN, false);
            map.put("cu", v.isEmpty() ? "N" : v);
        }
        String cy = "IN";
        if (map.containsKey("cy")) {
            cy = validate(map.get("cy"), "cy", 16, TOKEN, false);
            if (cy.isEmpty()) {
                cy = "IN";
            }
            map.put("cy", cy);
        }
        if (map.containsKey("countrycode")) {
            String cc = validate(map.get("countrycode"), "countrycode", 16, TOKEN, false);
            map.put("countrycode", cc.isEmpty() ? cy : cc);
        }
        if (map.containsKey("language")) {
            String language = validate(map.get("language"), "language", 16, LANGUAGE, false);
            map.put("language", language.isEmpty() ? "en_IN" : language);
        }

        validateLoose(map, "oem", 128);
        validateLoose(map, "romVersion", 256);
        validateLoose(map, "oemProjects", 512);
        validateLoose(map, "verName", 64);
        validateLoose(map, "s_n", 128);
        validateLoose(map, "ne", 128);
        validateLoose(map, "si", 128);
    }

    private static void replaceSuffix(Map<String, Object> map, String key, String oldSuffix, String newSuffix) {
        Object value = map.get(key);
        if (value instanceof String) {
            String text = (String) value;
            if (text.endsWith(oldSuffix) && text.length() + (newSuffix.length() - oldSuffix.length()) <= 192) {
                map.put(key, text.substring(0, text.length() - oldSuffix.length()) + newSuffix);
            }
        }
    }

    private static String validate(
            Object value, String name, int maxLen, Pattern pattern, boolean required) throws OtaException {
        if (value == null) {
            if (required) {
                throw new OtaException(name + " is required");
            }
            return "";
        }
        if (!(value instanceof String)) {
            throw new OtaException(name + " must be a string");
        }
        String cleaned = ((String) value).trim();
        if (cleaned.isEmpty()) {
            if (required) {
                throw new OtaException(name + " is required");
            }
            return "";
        }
        if (cleaned.length() > maxLen) {
            throw new OtaException(name + " is too long (max " + maxLen + ")");
        }
        if (!pattern.matcher(cleaned).matches()) {
            throw new OtaException(name + " contains unsupported characters");
        }
        return cleaned;
    }

    private static void validateLoose(Map<String, Object> map, String key, int maxLen) throws OtaException {
        if (!map.containsKey(key)) {
            return;
        }
        Object value = map.get(key);
        if (value == null) {
            map.put(key, "");
            return;
        }
        if (!(value instanceof String)) {
            throw new OtaException(key + " must be a string");
        }
        String text = (String) value;
        if (text.length() > maxLen) {
            throw new OtaException(key + " is too long (max " + maxLen + ")");
        }
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (c < 0x20 || c == 0x7f) {
                throw new OtaException(key + " contains control characters");
            }
        }
    }
}
