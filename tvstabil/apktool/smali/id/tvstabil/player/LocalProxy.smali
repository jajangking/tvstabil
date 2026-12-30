.class public Lid/tvstabil/player/LocalProxy;
.super Ljava/lang/Object;
.source "LocalProxy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lid/tvstabil/player/LocalProxy$Target;
    }
.end annotation


# static fields
.field private static final URI_ATTR:Ljava/util/regex/Pattern;

.field private static tokenMap:Ljava/util/concurrent/ConcurrentHashMap;


# instance fields
.field private acceptThread:Ljava/lang/Thread;

.field private final cacheDir:Ljava/io/File;

.field private final cookieJar:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private exec:Ljava/util/concurrent/ExecutorService;

.field private volatile maxBandwidth:J

.field private volatile maxHeight:I

.field private final pruneLock:Ljava/lang/Object;

.field private volatile running:Z

.field private server:Ljava/net/ServerSocket;

.field private final speedSamples:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "[J>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    const-string v0, "URI=\"([^\"]+)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lid/tvstabil/player/LocalProxy;->URI_ATTR:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 2

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    const/4 v0, 0x0

    iput-boolean v0, p0, Lid/tvstabil/player/LocalProxy;->running:Z

    .line 42
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lid/tvstabil/player/LocalProxy;->exec:Ljava/util/concurrent/ExecutorService;

    .line 45
    const-wide/32 v0, 0x2625a0

    iput-wide v0, p0, Lid/tvstabil/player/LocalProxy;->maxBandwidth:J

    .line 46
    const/16 v0, 0x21c

    iput v0, p0, Lid/tvstabil/player/LocalProxy;->maxHeight:I

    .line 47
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lid/tvstabil/player/LocalProxy;->pruneLock:Ljava/lang/Object;

    .line 48
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lid/tvstabil/player/LocalProxy;->speedSamples:Ljava/util/Deque;

    .line 49
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lid/tvstabil/player/LocalProxy;->cookieJar:Ljava/util/Map;

    .line 86
    iput-object p1, p0, Lid/tvstabil/player/LocalProxy;->cacheDir:Ljava/io/File;

    .line 87
    iget-object p1, p0, Lid/tvstabil/player/LocalProxy;->cacheDir:Ljava/io/File;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lid/tvstabil/player/LocalProxy;->cacheDir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lid/tvstabil/player/LocalProxy;->cacheDir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 88
    :cond_0
    return-void
.end method

.method static synthetic access$000(Lid/tvstabil/player/LocalProxy;)Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Lid/tvstabil/player/LocalProxy;->running:Z

    return p0
.end method

.method static synthetic access$100(Lid/tvstabil/player/LocalProxy;)Ljava/net/ServerSocket;
    .locals 0

    .line 38
    iget-object p0, p0, Lid/tvstabil/player/LocalProxy;->server:Ljava/net/ServerSocket;

    return-object p0
.end method

.method static synthetic access$200(Lid/tvstabil/player/LocalProxy;Ljava/net/Socket;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lid/tvstabil/player/LocalProxy;->handle(Ljava/net/Socket;)V

    return-void
.end method

.method static synthetic access$300(Lid/tvstabil/player/LocalProxy;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    .line 38
    iget-object p0, p0, Lid/tvstabil/player/LocalProxy;->exec:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method private addSample(I)V
    .locals 9

    .line 67
    if-gtz p1, :cond_0

    return-void

    .line 68
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 69
    iget-object v2, p0, Lid/tvstabil/player/LocalProxy;->speedSamples:Ljava/util/Deque;

    monitor-enter v2

    .line 70
    :try_start_0
    iget-object v3, p0, Lid/tvstabil/player/LocalProxy;->speedSamples:Ljava/util/Deque;

    int-to-long v4, p1

    const/4 p1, 0x2

    new-array p1, p1, [J

    const/4 v6, 0x0

    aput-wide v0, p1, v6

    const/4 v7, 0x1

    aput-wide v4, p1, v7

    invoke-interface {v3, p1}, Ljava/util/Deque;->addLast(Ljava/lang/Object;)V

    .line 71
    :goto_0
    iget-object p1, p0, Lid/tvstabil/player/LocalProxy;->speedSamples:Ljava/util/Deque;

    invoke-interface {p1}, Ljava/util/Deque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lid/tvstabil/player/LocalProxy;->speedSamples:Ljava/util/Deque;

    invoke-interface {p1}, Ljava/util/Deque;->peekFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [J

    aget-wide v3, p1, v6

    const-wide/16 v7, 0x2710

    sub-long v7, v0, v7

    cmp-long p1, v3, v7

    if-gez p1, :cond_1

    iget-object p1, p0, Lid/tvstabil/player/LocalProxy;->speedSamples:Ljava/util/Deque;

    invoke-interface {p1}, Ljava/util/Deque;->pollFirst()Ljava/lang/Object;

    goto :goto_0

    .line 72
    :cond_1
    monitor-exit v2

    .line 73
    return-void

    .line 72
    :catchall_0
    move-exception p1

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private bandwidthOf(Ljava/lang/String;)J
    .locals 3

    .line 321
    const-string v0, "BANDWIDTH=(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 322
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    :try_start_0
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    move-exception v0

    .line 323
    :cond_0
    const-string v0, "AVERAGE-BANDWIDTH=(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 324
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_1

    :try_start_1
    invoke-virtual {p1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-wide v0

    :catchall_1
    move-exception p1

    .line 325
    :cond_1
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private cacheFileFor(Ljava/lang/String;)Ljava/io/File;
    .locals 6

    .line 96
    iget-object v0, p0, Lid/tvstabil/player/LocalProxy;->cacheDir:Ljava/io/File;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 98
    :cond_0
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 99
    const-string v2, "UTF-8"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p1

    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 101
    array-length v2, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-byte v4, p1, v3

    const-string v5, "%02x"

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 102
    :cond_1
    new-instance p1, Ljava/io/File;

    iget-object v2, p0, Lid/tvstabil/player/LocalProxy;->cacheDir:Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ".bin"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 103
    :catchall_0
    move-exception p1

    .line 104
    return-object v1
.end method

.method private captureCookies(Ljava/net/HttpURLConnection;Ljava/lang/String;)V
    .locals 4

    .line 53
    :try_start_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object p1

    const-string v0, "Set-Cookie"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 54
    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 55
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 56
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 57
    const/16 v2, 0x3b

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 58
    if-ltz v2, :cond_1

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 59
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_2

    const-string v2, "; "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    :cond_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    goto :goto_0

    .line 62
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_5

    iget-object p1, p0, Lid/tvstabil/player/LocalProxy;->cookieJar:Ljava/util/Map;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 54
    :cond_4
    :goto_1
    return-void

    .line 63
    :catchall_0
    move-exception p1

    :cond_5
    :goto_2
    nop

    .line 64
    return-void
.end method

.method private decodeToken(Ljava/lang/String;)Lid/tvstabil/player/LocalProxy$Target;
    .locals 5

    .line 195
    const/4 v0, 0x0

    sget-object v1, Lid/tvstabil/player/LocalProxy;->tokenMap:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v1, :fallback

    invoke-virtual {v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :fallback

    check-cast v1, Lid/tvstabil/player/LocalProxy$Target;

    return-object v1

    :fallback

    :try_start_0
    new-instance v1, Ljava/lang/String;

    const/16 v2, 0x8

    invoke-static {p1, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    const-string v2, "UTF-8"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 196
    const-string p1, "\n"

    const/4 v2, -0x1

    invoke-virtual {v1, p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    .line 197
    new-instance v1, Lid/tvstabil/player/LocalProxy$Target;

    invoke-direct {v1, v0}, Lid/tvstabil/player/LocalProxy$Target;-><init>(Lid/tvstabil/player/LocalProxy$1;)V

    .line 198
    array-length v2, p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, ""

    if-lez v2, :cond_0

    const/4 v2, 0x0

    :try_start_1
    aget-object v2, p1, v2

    goto :goto_0

    :cond_0
    move-object v2, v3

    :goto_0
    iput-object v2, v1, Lid/tvstabil/player/LocalProxy$Target;->url:Ljava/lang/String;

    .line 199
    array-length v2, p1

    const/4 v4, 0x1

    if-le v2, v4, :cond_1

    aget-object v2, p1, v4

    goto :goto_1

    :cond_1
    move-object v2, v3

    :goto_1
    iput-object v2, v1, Lid/tvstabil/player/LocalProxy$Target;->ua:Ljava/lang/String;

    .line 200
    array-length v2, p1

    const/4 v4, 0x2

    if-le v2, v4, :cond_2

    aget-object v3, p1, v4

    :cond_2
    iput-object v3, v1, Lid/tvstabil/player/LocalProxy$Target;->referrer:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 201
    return-object v1

    .line 202
    :catchall_0
    move-exception p1

    .line 203
    return-object v0
.end method

.method private guessContentType(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 109
    const-string v0, "application/octet-stream"

    if-eqz p2, :cond_0

    const-string v1, "/"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object p2

    .line 110
    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 111
    const/16 v1, 0x3f

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 112
    if-ltz v1, :cond_1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 113
    :cond_1
    const-string v1, ".ts"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p1, "video/MP2T"

    return-object p1

    .line 114
    :cond_2
    const-string v1, ".m4s"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string p1, "video/iso.segment"

    return-object p1

    .line 115
    :cond_3
    const-string v1, ".mp4"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string p1, "video/mp4"

    return-object p1

    .line 116
    :cond_4
    const-string v1, ".aac"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string p1, "audio/aac"

    return-object p1

    .line 117
    :cond_5
    const-string v1, ".mp3"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string p1, "audio/mpeg"

    return-object p1

    .line 118
    :cond_6
    const-string v1, ".vtt"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "text/vtt"

    return-object p1

    .line 119
    :cond_7
    if-eqz p2, :cond_8

    goto :goto_0

    :cond_8
    move-object p2, v0

    :goto_0
    return-object p2
.end method

.method private handle(Ljava/net/Socket;)V
    .locals 7

    .line 209
    const/16 v0, 0x4e20

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 210
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const-string v3, "ISO-8859-1"

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 211
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    .line 212
    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 241
    :try_start_1
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 212
    :goto_0
    return-void

    .line 213
    :cond_0
    const/4 v2, 0x0

    .line 215
    :goto_1
    :try_start_2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2

    .line 216
    const/16 v5, 0x3a

    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 217
    if-lez v5, :cond_1

    .line 218
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 219
    const-string v6, "range"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 221
    :cond_1
    goto :goto_1

    .line 222
    :cond_2
    const-string v0, " "

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 223
    array-length v1, v0

    const/4 v3, 0x2

    if-lt v1, v3, :cond_8

    const-string v1, "GET"

    aget-object v3, v0, v4

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_5

    .line 227
    :cond_3
    const/4 v1, 0x1

    aget-object v0, v0, v1

    .line 228
    const/16 v1, 0x3f

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 229
    if-ltz v1, :cond_4

    invoke-virtual {v0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 230
    :cond_4
    const-string v1, "/p/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v3, ".m3u8"

    invoke-virtual {v0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :strip_m3u8

    const-string v3, ".ts"

    invoke-virtual {v0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :strip_ts

    goto :goto_2

    :strip_m3u8
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x5

    sub-int/2addr v3, v4

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :strip_ts
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x3

    sub-int/2addr v3, v4

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_5
    const-string v0, ""

    .line 231
    :goto_2
    invoke-direct {p0, v0}, Lid/tvstabil/player/LocalProxy;->decodeToken(Ljava/lang/String;)Lid/tvstabil/player/LocalProxy$Target;

    move-result-object v0

    .line 232
    if-eqz v0, :cond_7

    iget-object v1, v0, Lid/tvstabil/player/LocalProxy$Target;->url:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_6

    goto :goto_3

    .line 236
    :cond_6
    invoke-direct {p0, p1, v0, v2}, Lid/tvstabil/player/LocalProxy;->serve(Ljava/net/Socket;Lid/tvstabil/player/LocalProxy$Target;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 241
    :try_start_3
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    goto :goto_8

    .line 233
    :cond_7
    :goto_3
    :try_start_4
    const-string v0, "Not Found"

    const-string v1, "bad token"

    const/16 v2, 0x194

    invoke-direct {p0, p1, v2, v0, v1}, Lid/tvstabil/player/LocalProxy;->writeSimple(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 241
    :try_start_5
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception p1

    .line 234
    :goto_4
    return-void

    .line 224
    :cond_8
    :goto_5
    :try_start_6
    const-string v0, "Method Not Allowed"

    const-string v1, "GET only"

    const/16 v2, 0x195

    invoke-direct {p0, p1, v2, v0, v1}, Lid/tvstabil/player/LocalProxy;->writeSimple(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 241
    :try_start_7
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_6

    :catchall_2
    move-exception p1

    .line 225
    :goto_6
    return-void

    .line 237
    :catchall_3
    move-exception v0

    .line 238
    :try_start_8
    const-string v1, "TVProxy"

    const-string v2, "handle error"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    .line 239
    :try_start_9
    const-string v1, "Bad Gateway"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x1f6

    invoke-direct {p0, p1, v2, v1, v0}, Lid/tvstabil/player/LocalProxy;->writeSimple(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_7

    :catchall_4
    move-exception v0

    .line 241
    :goto_7
    :try_start_a
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_8

    :catchall_5
    move-exception p1

    .line 242
    nop

    .line 243
    :goto_8
    return-void

    .line 241
    :catchall_6
    move-exception v0

    :try_start_b
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    goto :goto_9

    :catchall_7
    move-exception p1

    .line 242
    :goto_9
    throw v0
.end method

.method private heightOf(Ljava/lang/String;)I
    .locals 1

    .line 329
    const-string v0, "RESOLUTION=\\d+x(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 330
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    .line 331
    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private pruneCache()V
    .locals 11

    .line 123
    iget-object v0, p0, Lid/tvstabil/player/LocalProxy;->cacheDir:Ljava/io/File;

    if-nez v0, :cond_0

    return-void

    .line 124
    :cond_0
    iget-object v0, p0, Lid/tvstabil/player/LocalProxy;->pruneLock:Ljava/lang/Object;

    monitor-enter v0

    .line 126
    :try_start_0
    iget-object v1, p0, Lid/tvstabil/player/LocalProxy;->cacheDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 127
    if-nez v1, :cond_1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-void

    .line 128
    :cond_1
    nop

    .line 129
    :try_start_2
    array-length v2, v1

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move v6, v3

    :goto_0
    if-ge v6, v2, :cond_3

    aget-object v7, v1, v6

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-long/2addr v4, v7

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 130
    :cond_3
    const-wide/32 v6, 0x5000000

    cmp-long v2, v4, v6

    if-gtz v2, :cond_4

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    return-void

    .line 131
    :cond_4
    :try_start_4
    new-instance v2, Lid/tvstabil/player/LocalProxy$1;

    invoke-direct {v2, p0}, Lid/tvstabil/player/LocalProxy$1;-><init>(Lid/tvstabil/player/LocalProxy;)V

    invoke-static {v1, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 136
    array-length v2, v1

    :goto_1
    if-ge v3, v2, :cond_7

    aget-object v8, v1, v3

    .line 137
    cmp-long v9, v4, v6

    if-gtz v9, :cond_5

    goto :goto_2

    .line 138
    :cond_5
    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v9

    .line 139
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    move-result v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v8, :cond_6

    sub-long/2addr v4, v9

    .line 136
    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 141
    :catchall_0
    move-exception v1

    :cond_7
    :goto_2
    nop

    .line 142
    :try_start_5
    monitor-exit v0

    .line 143
    return-void

    .line 142
    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v1
.end method

.method private resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 389
    :try_start_0
    new-instance v0, Ljava/net/URL;

    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1, p2}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 390
    :catchall_0
    move-exception p1

    .line 391
    return-object p2
.end method

.method private rewritePlaylist(Ljava/lang/String;Lid/tvstabil/player/LocalProxy$Target;)Ljava/lang/String;
    .locals 19

    .line 343
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/4 v2, -0x1

    const-string v3, "\n"

    move-object/from16 v4, p1

    invoke-virtual {v4, v3, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    .line 345
    nop

    .line 346
    nop

    .line 347
    array-length v4, v2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    const-string v9, "#EXT-X-STREAM-INF"

    const/4 v10, 0x1

    if-ge v6, v4, :cond_2

    aget-object v11, v2, v6

    .line 348
    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 349
    invoke-virtual {v11, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 350
    nop

    .line 351
    invoke-direct {v0, v11}, Lid/tvstabil/player/LocalProxy;->variantKept(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    move v7, v10

    move v8, v7

    goto :goto_1

    :cond_0
    move v7, v10

    .line 347
    :cond_1
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 354
    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 355
    nop

    .line 356
    array-length v6, v2

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_2
    if-ge v11, v6, :cond_d

    aget-object v13, v2, v11

    .line 357
    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    .line 358
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    if-nez v14, :cond_3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v16, v6

    goto/16 :goto_6

    .line 359
    :cond_3
    invoke-virtual {v13, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_7

    .line 360
    if-eqz v7, :cond_5

    if-eqz v8, :cond_5

    invoke-direct {v0, v13}, Lid/tvstabil/player/LocalProxy;->variantKept(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_4

    goto :goto_3

    :cond_4
    const/4 v12, 0x0

    goto :goto_4

    :cond_5
    :goto_3
    move v12, v10

    .line 361
    :goto_4
    nop

    .line 362
    xor-int/lit8 v14, v12, 0x1

    if-eqz v12, :cond_6

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 356
    :cond_6
    move/from16 v16, v6

    move v12, v14

    goto/16 :goto_6

    .line 365
    :cond_7
    const-string v14, "#EXT-X-I-FRAME-STREAM-INF"

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_8

    .line 366
    invoke-direct {v0, v13}, Lid/tvstabil/player/LocalProxy;->bandwidthOf(Ljava/lang/String;)J

    move-result-wide v14

    .line 367
    move/from16 v16, v6

    iget-wide v5, v0, Lid/tvstabil/player/LocalProxy;->maxBandwidth:J

    const-wide/16 v17, 0x0

    cmp-long v5, v5, v17

    if-lez v5, :cond_9

    iget-wide v5, v0, Lid/tvstabil/player/LocalProxy;->maxBandwidth:J

    cmp-long v5, v14, v5

    if-lez v5, :cond_9

    goto/16 :goto_6

    .line 365
    :cond_8
    move/from16 v16, v6

    .line 370
    :cond_9
    const-string v5, "#"

    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 371
    sget-object v5, Lid/tvstabil/player/LocalProxy;->URI_ATTR:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v13}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 372
    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    .line 373
    :goto_5
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v13

    if-eqz v13, :cond_a

    .line 374
    iget-object v13, v1, Lid/tvstabil/player/LocalProxy$Target;->url:Ljava/lang/String;

    invoke-virtual {v5, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v0, v13, v14}, Lid/tvstabil/player/LocalProxy;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 375
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "URI=\""

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    iget-object v15, v1, Lid/tvstabil/player/LocalProxy$Target;->ua:Ljava/lang/String;

    iget-object v10, v1, Lid/tvstabil/player/LocalProxy$Target;->referrer:Ljava/lang/String;

    invoke-virtual {v0, v13, v15, v10}, Lid/tvstabil/player/LocalProxy;->urlFor(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v13, "\""

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/util/regex/Matcher;->quoteReplacement(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v6, v10}, Ljava/util/regex/Matcher;->appendReplacement(Ljava/lang/StringBuffer;Ljava/lang/String;)Ljava/util/regex/Matcher;

    .line 376
    const/4 v10, 0x1

    goto :goto_5

    .line 377
    :cond_a
    invoke-virtual {v5, v6}, Ljava/util/regex/Matcher;->appendTail(Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    .line 378
    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 379
    goto :goto_6

    .line 380
    :cond_b
    if-eqz v12, :cond_c

    const/4 v12, 0x0

    goto :goto_6

    .line 381
    :cond_c
    iget-object v5, v1, Lid/tvstabil/player/LocalProxy$Target;->url:Ljava/lang/String;

    invoke-direct {v0, v5, v13}, Lid/tvstabil/player/LocalProxy;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v1, Lid/tvstabil/player/LocalProxy$Target;->ua:Ljava/lang/String;

    iget-object v10, v1, Lid/tvstabil/player/LocalProxy$Target;->referrer:Ljava/lang/String;

    invoke-virtual {v0, v5, v6, v10}, Lid/tvstabil/player/LocalProxy;->urlFor(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 356
    :goto_6
    add-int/lit8 v11, v11, 0x1

    move/from16 v6, v16

    const/4 v10, 0x1

    goto/16 :goto_2

    .line 384
    :cond_d
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private serve(Ljava/net/Socket;Lid/tvstabil/player/LocalProxy$Target;Ljava/lang/String;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 246
    move-object/from16 v8, p0

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    new-instance v2, Ljava/net/URL;

    iget-object v3, v0, Lid/tvstabil/player/LocalProxy$Target;->url:Ljava/lang/String;

    invoke-static {v3}, Ltvstabil/PocliveMinter;->resolve(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lid/tvstabil/player/LocalProxy$Target;->url:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Ljava/net/HttpURLConnection;

    .line 247
    iget-object v2, v0, Lid/tvstabil/player/LocalProxy$Target;->url:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ".m3u8"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    .line 248
    if-eqz v2, :cond_0

    const/16 v4, 0x1770

    goto :goto_0

    :cond_0
    const/16 v4, 0x3a98

    :goto_0
    invoke-virtual {v7, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 249
    if-eqz v2, :cond_1

    const/16 v2, 0x2710

    goto :goto_1

    :cond_1
    const/16 v2, 0x7530

    :goto_1
    invoke-virtual {v7, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 250
    const/4 v2, 0x1

    invoke-virtual {v7, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 251
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v2

    .line 252
    iget-object v4, v8, Lid/tvstabil/player/LocalProxy;->cookieJar:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 253
    if-eqz v4, :cond_2

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2

    const-string v5, "Cookie"

    invoke-virtual {v7, v5, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    :cond_2
    iget-object v4, v0, Lid/tvstabil/player/LocalProxy$Target;->ua:Ljava/lang/String;

    if-eqz v4, :cond_3

    iget-object v4, v0, Lid/tvstabil/player/LocalProxy$Target;->ua:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_3

    const-string v4, "User-Agent"

    iget-object v5, v0, Lid/tvstabil/player/LocalProxy$Target;->ua:Ljava/lang/String;

    invoke-virtual {v7, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    :cond_3
    iget-object v4, v0, Lid/tvstabil/player/LocalProxy$Target;->referrer:Ljava/lang/String;

    if-eqz v4, :cond_4

    iget-object v4, v0, Lid/tvstabil/player/LocalProxy$Target;->referrer:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_4

    const-string v4, "Referer"

    iget-object v5, v0, Lid/tvstabil/player/LocalProxy$Target;->referrer:Ljava/lang/String;

    invoke-virtual {v7, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    :cond_4
    if-eqz v1, :cond_5

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_5

    const-string v4, "Range"

    invoke-virtual {v7, v4, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    :cond_5
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    .line 258
    invoke-direct {v8, v7, v2}, Lid/tvstabil/player/LocalProxy;->captureCookies(Ljava/net/HttpURLConnection;Ljava/lang/String;)V

    .line 259
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " -> "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v0, Lid/tvstabil/player/LocalProxy$Target;->url:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "TVProxy"

    invoke-static {v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v2

    .line 261
    iget-object v5, v0, Lid/tvstabil/player/LocalProxy$Target;->url:Ljava/lang/String;

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    .line 262
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v9

    .line 263
    const/16 v5, 0x12c

    const/16 v6, 0xc8

    const/4 v10, 0x0

    if-eqz v3, :cond_8

    if-lt v4, v6, :cond_8

    if-ge v4, v5, :cond_8

    .line 264
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 265
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 266
    const/16 v3, 0x2000

    new-array v3, v3, [B

    move v5, v10

    .line 267
    :cond_6
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_7

    invoke-direct {v8, v6}, Lid/tvstabil/player/LocalProxy;->addSample(I)V

    invoke-virtual {v2, v3, v10, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v5, v6

    const/high16 v6, 0x400000

    if-le v5, v6, :cond_6

    .line 268
    :cond_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 269
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v5

    invoke-direct {v1, v2, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 270
    invoke-direct {v8, v1, v0}, Lid/tvstabil/player/LocalProxy;->rewritePlaylist(Ljava/lang/String;Lid/tvstabil/player/LocalProxy$Target;)Ljava/lang/String;

    move-result-object v0

    .line 271
    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 272
    array-length v1, v0

    int-to-long v5, v1

    const-string v10, "application/vnd.apple.mpegurl"

    move-object/from16 v1, p0

    move-object v2, v9

    move v3, v4

    move-object v4, v10

    invoke-direct/range {v1 .. v7}, Lid/tvstabil/player/LocalProxy;->writeHead(Ljava/io/OutputStream;ILjava/lang/String;JLjava/net/HttpURLConnection;)V

    .line 273
    invoke-virtual {v9, v0}, Ljava/io/OutputStream;->write([B)V

    .line 274
    invoke-virtual {v9}, Ljava/io/OutputStream;->flush()V

    .line 275
    return-void

    .line 278
    :cond_8
    const/4 v11, 0x0

    if-nez v1, :cond_9

    if-lt v4, v6, :cond_9

    if-ge v4, v5, :cond_9

    iget-object v1, v0, Lid/tvstabil/player/LocalProxy$Target;->url:Ljava/lang/String;

    invoke-direct {v8, v1}, Lid/tvstabil/player/LocalProxy;->cacheFileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    move-object v12, v1

    goto :goto_2

    :cond_9
    move-object v12, v11

    .line 279
    :goto_2
    const/16 v13, 0x4000

    if-eqz v12, :cond_b

    invoke-virtual {v12}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v14, 0x0

    cmp-long v1, v5, v14

    if-lez v1, :cond_b

    .line 280
    iget-object v0, v0, Lid/tvstabil/player/LocalProxy$Target;->url:Ljava/lang/String;

    invoke-direct {v8, v0, v2}, Lid/tvstabil/player/LocalProxy;->guessContentType(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v5

    const/4 v7, 0x0

    const/16 v3, 0xc8

    move-object/from16 v1, p0

    move-object v2, v9

    invoke-direct/range {v1 .. v7}, Lid/tvstabil/player/LocalProxy;->writeHead(Ljava/io/OutputStream;ILjava/lang/String;JLjava/net/HttpURLConnection;)V

    .line 281
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v12}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 282
    new-array v1, v13, [B

    .line 283
    :goto_3
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_a

    invoke-virtual {v9, v1, v10, v2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_3

    .line 284
    :cond_a
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 285
    invoke-virtual {v9}, Ljava/io/OutputStream;->flush()V

    .line 286
    return-void

    .line 288
    :cond_b
    const/16 v0, 0x190

    if-lt v4, v0, :cond_c

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    goto :goto_4

    :cond_c
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    :goto_4
    move-object v14, v0

    .line 289
    if-nez v2, :cond_d

    const-string v0, "application/octet-stream"

    goto :goto_5

    :cond_d
    move-object v0, v2

    .line 290
    :goto_5
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v5

    .line 291
    move-object/from16 v1, p0

    move-object v2, v9

    move v3, v4

    move-object v4, v0

    invoke-direct/range {v1 .. v7}, Lid/tvstabil/player/LocalProxy;->writeHead(Ljava/io/OutputStream;ILjava/lang/String;JLjava/net/HttpURLConnection;)V

    .line 292
    nop

    .line 293
    nop

    .line 294
    if-eqz v12, :cond_e

    if-eqz v14, :cond_e

    .line 296
    :try_start_0
    new-instance v1, Ljava/io/File;

    iget-object v0, v8, Lid/tvstabil/player/LocalProxy;->cacheDir:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 297
    :try_start_1
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 298
    move-object v11, v0

    goto :goto_6

    :catchall_0
    move-exception v0

    goto :goto_6

    :catchall_1
    move-exception v0

    move-object v1, v11

    goto :goto_6

    .line 300
    :cond_e
    move-object v1, v11

    :goto_6
    if-eqz v14, :cond_12

    .line 301
    new-array v0, v13, [B

    .line 303
    :cond_f
    :goto_7
    :try_start_2
    invoke-virtual {v14, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_10

    .line 304
    invoke-direct {v8, v2}, Lid/tvstabil/player/LocalProxy;->addSample(I)V

    .line 305
    invoke-virtual {v9, v0, v10, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 306
    if-eqz v11, :cond_f

    invoke-virtual {v11, v0, v10, v2}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    goto :goto_7

    .line 309
    :cond_10
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V

    .line 310
    if-eqz v11, :cond_12

    .line 311
    :try_start_3
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_8

    :catchall_2
    move-exception v0

    .line 312
    :goto_8
    :try_start_4
    invoke-virtual {v1, v12}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_9

    :catchall_3
    move-exception v0

    .line 313
    :goto_9
    invoke-direct/range {p0 .. p0}, Lid/tvstabil/player/LocalProxy;->pruneCache()V

    goto :goto_c

    .line 309
    :catchall_4
    move-exception v0

    move-object v2, v0

    invoke-virtual {v14}, Ljava/io/InputStream;->close()V

    .line 310
    if-eqz v11, :cond_11

    .line 311
    :try_start_5
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_a

    :catchall_5
    move-exception v0

    .line 312
    :goto_a
    :try_start_6
    invoke-virtual {v1, v12}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_b

    :catchall_6
    move-exception v0

    .line 313
    :goto_b
    invoke-direct/range {p0 .. p0}, Lid/tvstabil/player/LocalProxy;->pruneCache()V

    .line 315
    :cond_11
    throw v2

    .line 317
    :cond_12
    :goto_c
    invoke-virtual {v9}, Ljava/io/OutputStream;->flush()V

    .line 318
    return-void
.end method

.method private variantKept(Ljava/lang/String;)Z
    .locals 6

    .line 335
    invoke-direct {p0, p1}, Lid/tvstabil/player/LocalProxy;->bandwidthOf(Ljava/lang/String;)J

    move-result-wide v0

    .line 336
    invoke-direct {p0, p1}, Lid/tvstabil/player/LocalProxy;->heightOf(Ljava/lang/String;)I

    move-result p1

    .line 337
    iget-wide v2, p0, Lid/tvstabil/player/LocalProxy;->maxBandwidth:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    const/4 v3, 0x0

    if-lez v2, :cond_0

    iget-wide v4, p0, Lid/tvstabil/player/LocalProxy;->maxBandwidth:J

    cmp-long v0, v0, v4

    if-lez v0, :cond_0

    return v3

    .line 338
    :cond_0
    iget v0, p0, Lid/tvstabil/player/LocalProxy;->maxHeight:I

    if-lez v0, :cond_1

    iget v0, p0, Lid/tvstabil/player/LocalProxy;->maxHeight:I

    if-le p1, v0, :cond_1

    return v3

    .line 339
    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method private writeHead(Ljava/io/OutputStream;ILjava/lang/String;JLjava/net/HttpURLConnection;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 396
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 397
    const-string v1, "HTTP/1.1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " OK\r\n"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 398
    const-string p2, "Content-Type: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\r\n"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    const-wide/16 v1, 0x0

    cmp-long p2, p4, v1

    if-ltz p2, :cond_0

    const-string p2, "Content-Length: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 400
    :cond_0
    if-eqz p6, :cond_2

    .line 401
    const-string p2, "Accept-Ranges"

    invoke-virtual {p6, p2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 402
    if-eqz p2, :cond_1

    const-string p4, "Accept-Ranges: "

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 403
    :cond_1
    const-string p2, "ETag"

    invoke-virtual {p6, p2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 404
    if-eqz p2, :cond_2

    const-string p4, "ETag: "

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 406
    :cond_2
    const-string p2, "Connection: close\r\n"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 407
    const-string p2, "Cache-Control: no-cache\r\n"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 408
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 409
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "ISO-8859-1"

    invoke-static {p3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    .line 410
    return-void
.end method

.method private writeSimple(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 413
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    .line 414
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p4

    .line 415
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP/1.1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\r\nContent-Type: text/plain\r\nContent-Length: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    array-length p3, p4

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\r\nConnection: close\r\n\r\n"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 416
    const-string p3, "ISO-8859-1"

    invoke-static {p3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    .line 417
    invoke-virtual {p1, p4}, Ljava/io/OutputStream;->write([B)V

    .line 418
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 419
    return-void
.end method


# virtual methods
.method public getSpeedBps()J
    .locals 8

    .line 76
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 77
    nop

    .line 78
    iget-object v2, p0, Lid/tvstabil/player/LocalProxy;->speedSamples:Ljava/util/Deque;

    monitor-enter v2

    .line 79
    :goto_0
    :try_start_0
    iget-object v3, p0, Lid/tvstabil/player/LocalProxy;->speedSamples:Ljava/util/Deque;

    invoke-interface {v3}, Ljava/util/Deque;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lid/tvstabil/player/LocalProxy;->speedSamples:Ljava/util/Deque;

    invoke-interface {v3}, Ljava/util/Deque;->peekFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [J

    const/4 v4, 0x0

    aget-wide v4, v3, v4

    const-wide/16 v6, 0x1388

    sub-long v6, v0, v6

    cmp-long v3, v4, v6

    if-gez v3, :cond_0

    iget-object v3, p0, Lid/tvstabil/player/LocalProxy;->speedSamples:Ljava/util/Deque;

    invoke-interface {v3}, Ljava/util/Deque;->pollFirst()Ljava/lang/Object;

    goto :goto_0

    .line 80
    :cond_0
    iget-object v0, p0, Lid/tvstabil/player/LocalProxy;->speedSamples:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v3, 0x0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    const/4 v5, 0x1

    aget-wide v5, v1, v5

    add-long/2addr v3, v5

    goto :goto_1

    .line 81
    :cond_1
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 82
    const-wide/16 v0, 0x8

    mul-long/2addr v3, v0

    const-wide/16 v0, 0x5

    div-long/2addr v3, v0

    return-wide v3

    .line 81
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public port()I
    .locals 1

    .line 179
    iget-object v0, p0, Lid/tvstabil/player/LocalProxy;->server:Ljava/net/ServerSocket;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/LocalProxy;->server:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method public setQuality(JI)V
    .locals 0

    .line 91
    iput-wide p1, p0, Lid/tvstabil/player/LocalProxy;->maxBandwidth:J

    .line 92
    iput p3, p0, Lid/tvstabil/player/LocalProxy;->maxHeight:I

    .line 93
    return-void
.end method

.method public declared-synchronized start()Z
    .locals 5

    monitor-enter p0

    .line 146
    :try_start_0
    iget-boolean v0, p0, Lid/tvstabil/player/LocalProxy;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    monitor-exit p0

    return v1

    .line 148
    :cond_0
    const/4 v0, 0x0

    :try_start_1
    new-instance v2, Ljava/net/ServerSocket;

    const-string v3, "127.0.0.1"

    invoke-static {v3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    const/16 v4, 0x32

    invoke-direct {v2, v0, v4, v3}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    iput-object v2, p0, Lid/tvstabil/player/LocalProxy;->server:Ljava/net/ServerSocket;

    .line 149
    iput-boolean v1, p0, Lid/tvstabil/player/LocalProxy;->running:Z

    .line 150
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lid/tvstabil/player/LocalProxy$2;

    invoke-direct {v3, p0}, Lid/tvstabil/player/LocalProxy$2;-><init>(Lid/tvstabil/player/LocalProxy;)V

    const-string v4, "tvstabil-proxy-accept"

    invoke-direct {v2, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v2, p0, Lid/tvstabil/player/LocalProxy;->acceptThread:Ljava/lang/Thread;

    .line 165
    iget-object v2, p0, Lid/tvstabil/player/LocalProxy;->acceptThread:Ljava/lang/Thread;

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 166
    monitor-exit p0

    return v1

    .line 167
    :catchall_0
    move-exception v1

    .line 168
    monitor-exit p0

    return v0

    .line 145
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method public declared-synchronized stop()V
    .locals 1

    monitor-enter p0

    .line 173
    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lid/tvstabil/player/LocalProxy;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 174
    :try_start_1
    iget-object v0, p0, Lid/tvstabil/player/LocalProxy;->server:Ljava/net/ServerSocket;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/LocalProxy;->server:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 175
    :cond_0
    :goto_0
    :try_start_2
    iget-object v0, p0, Lid/tvstabil/player/LocalProxy;->exec:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/tvstabil/player/LocalProxy;->exec:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 176
    :cond_1
    monitor-exit p0

    return-void

    .line 172
    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method public urlFor(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 183
    move-object v5, p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ""

    if-nez p2, :cond_0

    move-object p2, v1

    :cond_0
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-nez p3, :cond_1

    move-object p3, v1

    :cond_1
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 184
    sget-object v0, Lid/tvstabil/player/LocalProxy;->tokenMap:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v0, :map_ready

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lid/tvstabil/player/LocalProxy;->tokenMap:Ljava/util/concurrent/ConcurrentHashMap;

    :map_ready
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lid/tvstabil/player/LocalProxy$Target;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lid/tvstabil/player/LocalProxy$Target;-><init>(Lid/tvstabil/player/LocalProxy$1;)V

    iput-object v5, v3, Lid/tvstabil/player/LocalProxy$Target;->url:Ljava/lang/String;

    iput-object p2, v3, Lid/tvstabil/player/LocalProxy$Target;->ua:Ljava/lang/String;

    iput-object p3, v3, Lid/tvstabil/player/LocalProxy$Target;->referrer:Ljava/lang/String;

    sget-object v0, Lid/tvstabil/player/LocalProxy;->tokenMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, v2

    .line 186
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "http://127.0.0.1:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p0}, Lid/tvstabil/player/LocalProxy;->port()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "/p/"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ".m3u8"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
