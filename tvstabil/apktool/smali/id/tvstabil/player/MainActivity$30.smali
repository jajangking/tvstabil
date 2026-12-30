.class Lid/tvstabil/player/MainActivity$30;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity;->loadLogo(Ljava/lang/String;Landroid/widget/ImageView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/tvstabil/player/MainActivity;

.field final synthetic val$img:Landroid/widget/ImageView;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/tvstabil/player/MainActivity;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1198
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$30;->this$0:Lid/tvstabil/player/MainActivity;

    iput-object p2, p0, Lid/tvstabil/player/MainActivity$30;->val$url:Ljava/lang/String;

    iput-object p3, p0, Lid/tvstabil/player/MainActivity$30;->val$img:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1201
    :try_start_0
    new-instance v0, Ljava/net/URL;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity$30;->val$url:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 1202
    const/16 v1, 0x1f40

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1203
    const-string v1, "User-Agent"

    const-string v2, "TVStabil/1.0"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1204
    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 1205
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1206
    const/4 v2, 0x1

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 1207
    const/4 v3, 0x0

    invoke-static {v1, v3, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 1208
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 1209
    nop

    .line 1210
    :goto_0
    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    mul-int/lit8 v4, v2, 0x2

    div-int/2addr v1, v4

    const/16 v5, 0xf0

    if-le v1, v5, :cond_0

    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    div-int/2addr v1, v4

    const/16 v5, 0xa0

    if-le v1, v5, :cond_0

    move v2, v4

    goto :goto_0

    .line 1211
    :cond_0
    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v4, Ljava/net/URL;

    iget-object v5, p0, Lid/tvstabil/player/MainActivity$30;->val$url:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    check-cast v4, Ljava/net/HttpURLConnection;

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 1212
    const/4 v4, 0x0

    iput-boolean v4, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    iput v2, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1213
    invoke-static {v1, v3, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1214
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 1215
    if-eqz v0, :cond_1

    .line 1216
    iget-object v1, p0, Lid/tvstabil/player/MainActivity$30;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v1}, Lid/tvstabil/player/MainActivity;->access$4500(Lid/tvstabil/player/MainActivity;)Ljava/util/Map;

    move-result-object v1

    iget-object v2, p0, Lid/tvstabil/player/MainActivity$30;->val$url:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1217
    iget-object v1, p0, Lid/tvstabil/player/MainActivity$30;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v1}, Lid/tvstabil/player/MainActivity;->access$500(Lid/tvstabil/player/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lid/tvstabil/player/MainActivity$30$1;

    invoke-direct {v2, p0, v0}, Lid/tvstabil/player/MainActivity$30$1;-><init>(Lid/tvstabil/player/MainActivity$30;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 1223
    :catchall_0
    move-exception v0

    :cond_1
    :goto_1
    nop

    .line 1224
    return-void
.end method
