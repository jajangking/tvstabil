.class Lid/tvstabil/player/MainActivity$7;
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

    .line 278
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$7;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 280
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$7;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$1600(Lid/tvstabil/player/MainActivity;)V

    .line 281
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$7;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$1700(Lid/tvstabil/player/MainActivity;)V

    .line 282
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$7;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$500(Lid/tvstabil/player/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 283
    return-void
.end method
