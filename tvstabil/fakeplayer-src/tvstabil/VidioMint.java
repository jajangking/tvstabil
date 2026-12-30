package tvstabil;

import android.util.Base64;
import android.util.Log;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.ConcurrentHashMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import javax.crypto.Cipher;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/** Mint URL HLS Vidio (guest, tanpa login) — alur yang sama dengan streamlink. */
public final class VidioMint {
    private static final String UA =
            "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
                    + "(KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36";
    private static final byte[] AES_KEY = "dPr0QImQ7bc5o9LMntNba2DOsSbZcjUh".getBytes(StandardCharsets.UTF_8);
    private static final byte[] AES_IV = "C8RWsrtFsoeyCyPt".getBytes(StandardCharsets.UTF_8);
    private static final Object LOCK = new Object();

    private static final class Entry {
        String url;
        long exp;
    }

    private static final ConcurrentHashMap<String, Entry> CACHE = new ConcurrentHashMap<>();

    private VidioMint() {
    }

    static String httpGet(String url, java.util.Map<String, String> headers) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setConnectTimeout(15000);
        c.setReadTimeout(20000);
        c.setRequestProperty("User-Agent", UA);
        c.setRequestProperty("Accept-Encoding", "identity");
        if (headers != null) {
            for (java.util.Map.Entry<String, String> e : headers.entrySet()) {
                c.setRequestProperty(e.getKey(), e.getValue());
            }
        }
        int code = c.getResponseCode();
        InputStream in = code >= 200 && code < 300 ? c.getInputStream() : c.getErrorStream();
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        if (in != null) {
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) {
                bos.write(buf, 0, n);
            }
            in.close();
        }
        if (code < 200 || code >= 300) {
            String body = new String(bos.toByteArray(), StandardCharsets.UTF_8);
            throw new Exception("HTTP " + code + " " + url + " body="
                    + body.substring(0, Math.min(300, body.length())));
        }
        return new String(bos.toByteArray(), StandardCharsets.UTF_8);
    }

    private static long parseExp(String url, long fallback) {
        Matcher m = Pattern.compile("exp=(\\d+)").matcher(url);
        if (m.find()) {
            try {
                return Long.parseLong(m.group(1));
            } catch (Exception ignored) {
            }
        }
        return fallback;
    }

    public static String mint(String streamId, boolean force) {
        long now = System.currentTimeMillis() / 1000;
        Entry e = CACHE.get(streamId);
        if (!force && e != null && e.exp - now > 60) {
            return e.url;
        }
        synchronized (LOCK) {
            e = CACHE.get(streamId);
            if (!force && e != null && e.exp - now > 60) {
                return e.url;
            }
            try {
                String html = httpGet("https://www.vidio.com/live/" + streamId + "-x", null);
                String norm = html.replace("\\\"", "\"");
                String client = null;
                String sig = null;
                int ci = norm.indexOf("\"clientId\"");
                if (ci >= 0) {
                    int q1 = norm.indexOf('"', norm.indexOf(':', ci));
                    if (q1 >= 0) {
                        int q2 = norm.indexOf('"', q1 + 1);
                        if (q2 > q1) {
                            client = norm.substring(q1 + 1, q2);
                        }
                    }
                }
                int si = norm.indexOf("\"signature\"");
                if (si >= 0) {
                    int q1 = norm.indexOf('"', norm.indexOf(':', si));
                    if (q1 >= 0) {
                        int q2 = norm.indexOf('"', q1 + 1);
                        if (q2 > q1) {
                            sig = norm.substring(q1 + 1, q2);
                        }
                    }
                }
                if (client == null || sig == null) {
                    int at = norm.indexOf("streamSignature");
                    Log.w("TVFake", "VidioMint: streamSignature not found id=" + streamId
                            + " htmlLen=" + html.length()
                            + " ctx=" + (at >= 0 ? norm.substring(at, Math.min(norm.length(), at + 220)) : "none"));
                    return e != null ? e.url : null;
                }

                // POST https://api.vidio.com/auth (body kosong) -> api_key JWT
                HttpURLConnection auth = (HttpURLConnection) new URL("https://api.vidio.com/auth").openConnection();
                auth.setConnectTimeout(15000);
                auth.setReadTimeout(20000);
                auth.setRequestMethod("POST");
                auth.setRequestProperty("User-Agent", UA);
                auth.setDoOutput(true);
                auth.getOutputStream().close();
                ByteArrayOutputStream bos = new ByteArrayOutputStream();
                InputStream ain = auth.getInputStream();
                byte[] buf = new byte[4096];
                int n;
                while ((n = ain.read(buf)) > 0) {
                    bos.write(buf, 0, n);
                }
                ain.close();
                String apiKey = new JSONObject(new String(bos.toByteArray(), StandardCharsets.UTF_8))
                        .getString("api_key");

                Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
                cipher.init(Cipher.ENCRYPT_MODE,
                        new SecretKeySpec(AES_KEY, "AES"), new IvParameterSpec(AES_IV));
                String encKey = Base64.encodeToString(
                        cipher.doFinal(apiKey.getBytes(StandardCharsets.UTF_8)), Base64.NO_WRAP);

                java.util.HashMap<String, String> h = new java.util.HashMap<>();
                h.put("Origin", "https://www.vidio.com");
                h.put("Referer", "https://www.vidio.com/");
                h.put("x-api-key", encKey);
                h.put("x-api-platform", "web-desktop");
                h.put("x-client", client);
                h.put("x-secure-level", "2");
                h.put("x-signature", sig);
                String json = httpGet(
                        "https://api.vidio.com/livestreamings/" + streamId + "/stream?initialize=true", h);
                String hls = new JSONObject(json).getJSONObject("data")
                        .getJSONObject("attributes").getString("hls");
                Entry ne = new Entry();
                ne.url = hls;
                ne.exp = parseExp(hls, now + 240);
                CACHE.put(streamId, ne);
                Log.w("TVFake", "VidioMint ok id=" + streamId + " expIn=" + (ne.exp - now) + "s");
                return hls;
            } catch (Throwable t) {
                Log.w("TVFake", "VidioMint fail id=" + streamId + ": " + t);
                return e != null ? e.url : null;
            }
        }
    }
}
