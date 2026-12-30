.class Lid/tvstabil/player/MainActivity$34;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity;->refreshInBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/tvstabil/player/MainActivity;


# direct methods
.method constructor <init>(Lid/tvstabil/player/MainActivity;)V
    .locals 0

    .line 1333
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 1335
    const-string v0, "UTF-8"

    iget-object v1, p0, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v1}, Lid/tvstabil/player/MainActivity;->access$2200(Lid/tvstabil/player/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "custom_playlist_url"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1336
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1337
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1338
    :cond_0
    invoke-static {}, Lid/tvstabil/player/MainActivity;->access$4600()[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v4, :cond_1

    aget-object v7, v3, v6

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1339
    :cond_1
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_13

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1341
    :try_start_0
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    check-cast v4, Ljava/net/HttpURLConnection;

    .line 1342
    const/16 v6, 0x2710

    invoke-virtual {v4, v6}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v6, 0x4e20

    invoke-virtual {v4, v6}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1343
    const-string v6, "User-Agent"

    const-string v7, "TVStabil/1.0 Android"

    invoke-virtual {v4, v6, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1344
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    .line 1345
    const/16 v7, 0xc8

    if-lt v6, v7, :cond_2

    const/16 v7, 0x12c

    if-lt v6, v7, :cond_3

    goto :goto_1

    .line 1346
    :cond_3
    new-instance v6, Ljava/io/BufferedInputStream;

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v6, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 1347
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1348
    const/16 v7, 0x2000

    new-array v7, v7, [B

    move v8, v5

    .line 1349
    :cond_4
    invoke-virtual {v6, v7}, Ljava/io/InputStream;->read([B)I

    move-result v9

    if-lez v9, :cond_5

    invoke-virtual {v4, v7, v5, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v8, v9

    const/high16 v9, 0x400000

    if-le v8, v9, :cond_4

    .line 1350
    :cond_5
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 1351
    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    invoke-direct {v6, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {v6}, Lid/tvstabil/player/PlaylistParser;->parse(Ljava/io/InputStream;)Ljava/util/List;

    move-result-object v4

    .line 1352
    if-eqz v1, :cond_6

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    const/4 v6, 0x1

    goto :goto_2

    :cond_6
    move v6, v5

    .line 1353
    :goto_2
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 1354
    if-eqz v6, :cond_7

    .line 1355
    invoke-interface {v7, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_4

    .line 1357
    :cond_7
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lid/tvstabil/player/Channel;

    .line 1358
    iget-object v10, p0, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v10}, Lid/tvstabil/player/MainActivity;->access$4700(Lid/tvstabil/player/MainActivity;)Ljava/util/Set;

    move-result-object v10

    iget-object v11, v9, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    invoke-interface {v10, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1359
    :cond_8
    goto :goto_3

    .line 1361
    :cond_9
    :goto_4
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    .line 1362
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_a
    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lid/tvstabil/player/Channel;

    iget-object v10, v9, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    if-eqz v10, :cond_a

    iget-object v10, v9, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_a

    iget-object v9, v9, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 1363
    :cond_b
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 1364
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_c
    :goto_6
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_d

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lid/tvstabil/player/Channel;

    iget-object v11, v10, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    if-eqz v11, :cond_c

    iget-object v11, v10, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_c

    iget-object v10, v10, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    invoke-interface {v4, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 1365
    :cond_d
    new-instance v9, Ljava/util/ArrayList;

    iget-object v10, p0, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v10}, Lid/tvstabil/player/MainActivity;->access$4100(Lid/tvstabil/player/MainActivity;)Ljava/util/List;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_7
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_f

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lid/tvstabil/player/Channel;

    .line 1366
    if-nez v6, :cond_e

    iget-object v11, v10, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    if-eqz v11, :cond_e

    iget-object v11, v10, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_e

    iget-object v11, v10, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    invoke-interface {v8, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_e

    iget-object v11, v10, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    invoke-interface {v4, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_e

    .line 1367
    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1369
    :cond_e
    goto :goto_7

    .line 1370
    :cond_f
    new-instance v4, Ljava/util/ArrayList;

    iget-object v6, p0, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v6}, Lid/tvstabil/player/MainActivity;->access$4800(Lid/tvstabil/player/MainActivity;)Ljava/util/List;

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1371
    new-instance v6, Lid/tvstabil/player/MainActivity$34$1;

    invoke-direct {v6, p0, v4}, Lid/tvstabil/player/MainActivity$34$1;-><init>(Lid/tvstabil/player/MainActivity$34;Ljava/util/List;)V

    invoke-static {v7, v6}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1380
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v4

    const/16 v6, 0xa

    if-lt v4, v6, :cond_12

    .line 1381
    iget-object v4, p0, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v4}, Lid/tvstabil/player/MainActivity;->access$4900(Lid/tvstabil/player/MainActivity;)Ljava/io/File;

    move-result-object v4

    .line 1382
    new-instance v6, Ljava/io/File;

    iget-object v8, p0, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-virtual {v8}, Lid/tvstabil/player/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v8

    const-string v9, "playlist_cache.tmp"

    invoke-direct {v6, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1383
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1384
    const-string v9, "#EXTM3U\n"

    invoke-virtual {v9, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/io/FileOutputStream;->write([B)V

    .line 1385
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_8
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_10

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lid/tvstabil/player/Channel;

    invoke-virtual {v10}, Lid/tvstabil/player/Channel;->toM3uEntry()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/io/FileOutputStream;->write([B)V

    goto :goto_8

    .line 1386
    :cond_10
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 1387
    invoke-virtual {v6, v4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_11

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 1388
    :cond_11
    nop

    .line 1389
    iget-object v4, p0, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v4}, Lid/tvstabil/player/MainActivity;->access$500(Lid/tvstabil/player/MainActivity;)Landroid/os/Handler;

    move-result-object v4

    new-instance v6, Lid/tvstabil/player/MainActivity$34$2;

    invoke-direct {v6, p0, v7, v3}, Lid/tvstabil/player/MainActivity$34$2;-><init>(Lid/tvstabil/player/MainActivity$34;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1397
    return-void

    .line 1399
    :catchall_0
    move-exception v3

    :cond_12
    nop

    .line 1400
    goto/16 :goto_1

    .line 1401
    :cond_13
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$500(Lid/tvstabil/player/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lid/tvstabil/player/MainActivity$34$3;

    invoke-direct {v1, p0}, Lid/tvstabil/player/MainActivity$34$3;-><init>(Lid/tvstabil/player/MainActivity$34;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1406
    return-void
.end method
