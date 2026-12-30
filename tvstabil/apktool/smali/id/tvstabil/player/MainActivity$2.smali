.class Lid/tvstabil/player/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/tvstabil/player/MainActivity;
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

    .line 177
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$2;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 179
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$2;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$300(Lid/tvstabil/player/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 180
    :cond_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$2;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$400(Lid/tvstabil/player/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$2;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$500(Lid/tvstabil/player/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 181
    :cond_1
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$2;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$600(Lid/tvstabil/player/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$2;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$600(Lid/tvstabil/player/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$2;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$500(Lid/tvstabil/player/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 182
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lid/tvstabil/player/MainActivity$2;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v2}, Lid/tvstabil/player/MainActivity;->access$700(Lid/tvstabil/player/MainActivity;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 183
    const-wide/16 v2, 0xfa0

    cmp-long v4, v0, v2

    if-gez v4, :cond_3

    iget-object v4, p0, Lid/tvstabil/player/MainActivity$2;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v4}, Lid/tvstabil/player/MainActivity;->access$500(Lid/tvstabil/player/MainActivity;)Landroid/os/Handler;

    move-result-object v4

    sub-long/2addr v2, v0

    invoke-virtual {v4, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 184
    :cond_3
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$2;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$800(Lid/tvstabil/player/MainActivity;)V

    .line 185
    return-void
.end method
