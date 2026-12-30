.class Lid/tvstabil/player/MainActivity$8$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity$8;->onAvailable(Landroid/net/Network;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/tvstabil/player/MainActivity$8;


# direct methods
.method constructor <init>(Lid/tvstabil/player/MainActivity$8;)V
    .locals 0

    .line 330
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$8$1;->this$1:Lid/tvstabil/player/MainActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 332
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$8$1;->this$1:Lid/tvstabil/player/MainActivity$8;

    iget-object v0, v0, Lid/tvstabil/player/MainActivity$8;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$1600(Lid/tvstabil/player/MainActivity;)V

    .line 333
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$8$1;->this$1:Lid/tvstabil/player/MainActivity$8;

    iget-object v0, v0, Lid/tvstabil/player/MainActivity$8;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$000(Lid/tvstabil/player/MainActivity;)Lid/tvstabil/player/Channel;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$8$1;->this$1:Lid/tvstabil/player/MainActivity$8;

    iget-object v0, v0, Lid/tvstabil/player/MainActivity$8;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$1800(Lid/tvstabil/player/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$8$1;->this$1:Lid/tvstabil/player/MainActivity$8;

    iget-object v0, v0, Lid/tvstabil/player/MainActivity$8;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$100(Lid/tvstabil/player/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 334
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$8$1;->this$1:Lid/tvstabil/player/MainActivity$8;

    iget-object v0, v0, Lid/tvstabil/player/MainActivity$8;->this$0:Lid/tvstabil/player/MainActivity;

    const-string v1, "Koneksi kembali \u2014 mencoba memutar lagi\u2026"

    invoke-static {v0, v1}, Lid/tvstabil/player/MainActivity;->access$1300(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V

    .line 335
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$8$1;->this$1:Lid/tvstabil/player/MainActivity$8;

    iget-object v0, v0, Lid/tvstabil/player/MainActivity$8;->this$0:Lid/tvstabil/player/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lid/tvstabil/player/MainActivity;->access$1902(Lid/tvstabil/player/MainActivity;I)I

    .line 336
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$8$1;->this$1:Lid/tvstabil/player/MainActivity$8;

    iget-object v0, v0, Lid/tvstabil/player/MainActivity$8;->this$0:Lid/tvstabil/player/MainActivity;

    iget-object v2, p0, Lid/tvstabil/player/MainActivity$8$1;->this$1:Lid/tvstabil/player/MainActivity$8;

    iget-object v2, v2, Lid/tvstabil/player/MainActivity$8;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v2}, Lid/tvstabil/player/MainActivity;->access$000(Lid/tvstabil/player/MainActivity;)Lid/tvstabil/player/Channel;

    move-result-object v2

    invoke-static {v0, v2, v1}, Lid/tvstabil/player/MainActivity;->access$200(Lid/tvstabil/player/MainActivity;Lid/tvstabil/player/Channel;Z)V

    .line 338
    :cond_0
    return-void
.end method
