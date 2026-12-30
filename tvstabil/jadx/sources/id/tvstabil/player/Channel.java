package id.tvstabil.player;

/* loaded from: classes.dex */
public class Channel {

    /* renamed from: id, reason: collision with root package name */
    public String f0id = "";
    public String name = "Channel";
    public String url = "";
    public String logo = "";
    public String group = "Nasional";
    public String userAgent = "";
    public String referrer = "";

    public String favKey() {
        StringBuilder append;
        String str;
        if (this.f0id == null || this.f0id.length() <= 0) {
            append = new StringBuilder().append("url:");
            str = this.url;
        } else {
            append = new StringBuilder().append("id:");
            str = this.f0id;
        }
        return append.append(str).toString();
    }

    public String displayGroup() {
        if (this.group == null || this.group.length() == 0 || "Undefined".equalsIgnoreCase(this.group)) {
            return "Nasional";
        }
        return this.group;
    }

    public String toM3uEntry() {
        StringBuilder sb = new StringBuilder();
        sb.append("#EXTINF:-1");
        if (this.f0id.length() > 0) {
            sb.append(" tvg-id=\"").append(escape(this.f0id)).append("\"");
        }
        if (this.logo.length() > 0) {
            sb.append(" tvg-logo=\"").append(escape(this.logo)).append("\"");
        }
        sb.append(" group-title=\"").append(escape(this.group)).append("\",");
        sb.append(this.name.replace("\n", " ")).append("\n");
        if (this.userAgent.length() > 0) {
            sb.append("#EXTVLCOPT:http-user-agent=").append(this.userAgent).append("\n");
        }
        if (this.referrer.length() > 0) {
            sb.append("#EXTVLCOPT:http-referrer=").append(this.referrer).append("\n");
        }
        sb.append(this.url).append("\n");
        return sb.toString();
    }

    private static String escape(String str) {
        return str.replace("\"", "");
    }
}
