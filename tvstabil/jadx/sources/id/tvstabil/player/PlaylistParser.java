package id.tvstabil.player;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* loaded from: classes.dex */
public class PlaylistParser {
    private static final Pattern ATTR = Pattern.compile("([\\w-]+)=\"([^\"]*)\"");

    public static List<Channel> parse(InputStream inputStream) throws IOException {
        ArrayList arrayList = new ArrayList();
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream, Charset.forName("UTF-8")));
        Channel channel = null;
        while (true) {
            String readLine = bufferedReader.readLine();
            if (readLine != null) {
                String trim = readLine.trim();
                if (trim.length() != 0) {
                    if (trim.startsWith("#EXTINF")) {
                        channel = parseExtInf(trim);
                    } else if (trim.startsWith("#EXTVLCOPT:") && channel != null) {
                        String substring = trim.substring("#EXTVLCOPT:".length());
                        int indexOf = substring.indexOf(61);
                        if (indexOf > 0) {
                            String lowerCase = substring.substring(0, indexOf).trim().toLowerCase();
                            String trim2 = substring.substring(indexOf + 1).trim();
                            if (lowerCase.contains("user-agent")) {
                                channel.userAgent = trim2;
                            } else if (lowerCase.contains("referrer") || lowerCase.contains("referer")) {
                                channel.referrer = trim2;
                            }
                        }
                    } else if (!trim.startsWith("#") && channel != null) {
                        channel.url = trim;
                        if (channel.url.length() > 0) {
                            arrayList.add(channel);
                        }
                        channel = null;
                    }
                }
            } else {
                return arrayList;
            }
        }
    }

    private static Channel parseExtInf(String str) {
        int i;
        Channel channel = new Channel();
        int i2 = 0;
        boolean z = false;
        while (true) {
            if (i2 >= str.length()) {
                i = -1;
                break;
            }
            char charAt = str.charAt(i2);
            if (charAt != '\"') {
                if (charAt == ',' && !z) {
                    i = i2 + 1;
                    break;
                }
            } else {
                z = !z;
            }
            i2++;
        }
        if (i >= 0 && i < str.length()) {
            channel.name = cleanName(str.substring(i).trim());
        }
        Matcher matcher = ATTR.matcher(str);
        while (matcher.find()) {
            String lowerCase = matcher.group(1).toLowerCase();
            String group = matcher.group(2);
            if ("tvg-id".equals(lowerCase)) {
                channel.f0id = group;
            } else if ("tvg-logo".equals(lowerCase)) {
                channel.logo = group;
            } else if ("group-title".equals(lowerCase)) {
                channel.group = group;
            } else if ("http-user-agent".equals(lowerCase)) {
                channel.userAgent = group;
            } else if ("http-referrer".equals(lowerCase) || "http-referer".equals(lowerCase)) {
                channel.referrer = group;
            }
        }
        if (channel.name.length() == 0) {
            channel.name = "Channel";
        }
        return channel;
    }

    private static String cleanName(String str) {
        return str.replaceAll("\\s*\\[[^\\]]*\\]\\s*$", "").replaceAll("\\s*\\(\\d{3,4}[pi]\\)\\s*$", "").replaceAll("\\s*\\(\\d{3,4}[pi]\\)\\s+", " ").trim();
    }
}
