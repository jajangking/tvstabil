.class Lid/tvstabil/player/MainActivity$10;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity;->checkUpdates()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/tvstabil/player/MainActivity;

.field final synthetic val$cfgUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 540
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$10;->this$0:Lid/tvstabil/player/MainActivity;

    iput-object p2, p0, Lid/tvstabil/player/MainActivity$10;->val$cfgUrl:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 543
    const-string v0, "custom_playlist_url"

    const-string v1, ""

    :try_start_0
    iget-object v2, p0, Lid/tvstabil/player/MainActivity$10;->this$0:Lid/tvstabil/player/MainActivity;

    iget-object v3, p0, Lid/tvstabil/player/MainActivity$10;->val$cfgUrl:Ljava/lang/String;

    const v4, 0x30d40

    invoke-static {v2, v3, v4}, Lid/tvstabil/player/MainActivity;->access$2100(Lid/tvstabil/player/MainActivity;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 544
    if-nez v2, :cond_0

    return-void

    .line 545
    :cond_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 546
    const-string v2, "version_code"

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    .line 547
    const-string v4, "apk_url"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 548
    const-string v5, "playlist_url"

    invoke-virtual {v3, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 549
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_1

    iget-object v5, p0, Lid/tvstabil/player/MainActivity$10;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v5}, Lid/tvstabil/player/MainActivity;->access$2200(Lid/tvstabil/player/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 550
    iget-object v1, p0, Lid/tvstabil/player/MainActivity$10;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v1}, Lid/tvstabil/player/MainActivity;->access$2200(Lid/tvstabil/player/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 551
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$10;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$500(Lid/tvstabil/player/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lid/tvstabil/player/MainActivity$10$1;

    invoke-direct {v1, p0}, Lid/tvstabil/player/MainActivity$10$1;-><init>(Lid/tvstabil/player/MainActivity$10;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 555
    :cond_1
    const/4 v0, 0x7

    if-le v2, v0, :cond_2

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    .line 556
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$10;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0, v4}, Lid/tvstabil/player/MainActivity;->access$2400(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 557
    if-eqz v0, :cond_2

    .line 558
    iget-object v1, p0, Lid/tvstabil/player/MainActivity$10;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v1}, Lid/tvstabil/player/MainActivity;->access$500(Lid/tvstabil/player/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lid/tvstabil/player/MainActivity$10$2;

    invoke-direct {v2, p0, v0}, Lid/tvstabil/player/MainActivity$10$2;-><init>(Lid/tvstabil/player/MainActivity$10;Ljava/io/File;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 563
    :catchall_0
    move-exception v0

    :cond_2
    :goto_0
    nop

    .line 564
    return-void
.end method
