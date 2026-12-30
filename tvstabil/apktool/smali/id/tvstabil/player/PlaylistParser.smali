.class public Lid/tvstabil/player/PlaylistParser;
.super Ljava/lang/Object;
.source "PlaylistParser.java"


# static fields
.field private static final ATTR:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    const-string v0, "([\\w-]+)=\"([^\"]*)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lid/tvstabil/player/PlaylistParser;->ATTR:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static cleanName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 73
    const-string v0, "\\s*\\[[^\\]]*\\]\\s*$"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 74
    const-string v0, "\\s*\\(\\d{3,4}[pi]\\)\\s*$"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 75
    const-string v0, "\\s*\\(\\d{3,4}[pi]\\)\\s+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 76
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/io/InputStream;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")",
            "Ljava/util/List<",
            "Lid/tvstabil/player/Channel;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 18
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    const-string v3, "UTF-8"

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 19
    const/4 p0, 0x0

    move-object v2, p0

    .line 21
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_8

    .line 22
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 23
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    .line 24
    :cond_0
    const-string v4, "#EXTINF"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 25
    invoke-static {v3}, Lid/tvstabil/player/PlaylistParser;->parseExtInf(Ljava/lang/String;)Lid/tvstabil/player/Channel;

    move-result-object v2

    goto :goto_2

    .line 26
    :cond_1
    const-string v4, "#EXTVLCOPT:"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    if-eqz v2, :cond_4

    .line 27
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 28
    const/16 v4, 0x3d

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 29
    if-lez v4, :cond_6

    .line 30
    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    .line 31
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 32
    const-string v4, "user-agent"

    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    iput-object v3, v2, Lid/tvstabil/player/Channel;->userAgent:Ljava/lang/String;

    goto :goto_1

    .line 33
    :cond_2
    const-string v4, "referrer"

    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "referer"

    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6

    :cond_3
    iput-object v3, v2, Lid/tvstabil/player/Channel;->referrer:Ljava/lang/String;

    goto :goto_1

    .line 35
    :cond_4
    const-string v4, "#"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 36
    if-eqz v2, :cond_7

    .line 37
    iput-object v3, v2, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    .line 38
    iget-object v3, v2, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 39
    :cond_5
    move-object v2, p0

    goto :goto_2

    .line 35
    :cond_6
    :goto_1
    nop

    .line 42
    :cond_7
    :goto_2
    goto/16 :goto_0

    .line 43
    :cond_8
    return-object v0
.end method

.method private static parseExtInf(Ljava/lang/String;)Lid/tvstabil/player/Channel;
    .locals 6

    .line 47
    new-instance v0, Lid/tvstabil/player/Channel;

    invoke-direct {v0}, Lid/tvstabil/player/Channel;-><init>()V

    .line 48
    nop

    .line 49
    nop

    .line 50
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    if-ge v1, v3, :cond_2

    .line 51
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 52
    const/16 v5, 0x22

    if-ne v3, v5, :cond_0

    xor-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 53
    :cond_0
    const/16 v5, 0x2c

    if-ne v3, v5, :cond_1

    if-nez v2, :cond_1

    add-int/2addr v1, v4

    goto :goto_2

    .line 50
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, -0x1

    .line 55
    :goto_2
    if-ltz v1, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 56
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lid/tvstabil/player/PlaylistParser;->cleanName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    .line 58
    :cond_3
    sget-object v1, Lid/tvstabil/player/PlaylistParser;->ATTR:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 59
    :goto_3
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 60
    invoke-virtual {p0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 61
    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    .line 62
    const-string v3, "tvg-id"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    iput-object v2, v0, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    goto :goto_4

    .line 63
    :cond_4
    const-string v3, "tvg-logo"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    iput-object v2, v0, Lid/tvstabil/player/Channel;->logo:Ljava/lang/String;

    goto :goto_4

    .line 64
    :cond_5
    const-string v3, "group-title"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    iput-object v2, v0, Lid/tvstabil/player/Channel;->group:Ljava/lang/String;

    goto :goto_4

    .line 65
    :cond_6
    const-string v3, "http-user-agent"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    iput-object v2, v0, Lid/tvstabil/player/Channel;->userAgent:Ljava/lang/String;

    goto :goto_4

    .line 66
    :cond_7
    const-string v3, "http-referrer"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    const-string v3, "http-referer"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    :cond_8
    iput-object v2, v0, Lid/tvstabil/player/Channel;->referrer:Ljava/lang/String;

    .line 67
    :cond_9
    :goto_4
    goto :goto_3

    .line 68
    :cond_a
    iget-object p0, v0, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_b

    const-string p0, "Channel"

    iput-object p0, v0, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    .line 69
    :cond_b
    return-object v0
.end method
