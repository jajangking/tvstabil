.class Lid/tvstabil/player/MainActivity$12;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/tvstabil/player/MainActivity;

.field final synthetic val$lastCh:Lid/tvstabil/player/Channel;


# direct methods
.method constructor <init>(Lid/tvstabil/player/MainActivity;Lid/tvstabil/player/Channel;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 712
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$12;->this$0:Lid/tvstabil/player/MainActivity;

    iput-object p2, p0, Lid/tvstabil/player/MainActivity$12;->val$lastCh:Lid/tvstabil/player/Channel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 713
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$12;->this$0:Lid/tvstabil/player/MainActivity;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity$12;->val$lastCh:Lid/tvstabil/player/Channel;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lid/tvstabil/player/MainActivity;->access$200(Lid/tvstabil/player/MainActivity;Lid/tvstabil/player/Channel;Z)V

    return-void
.end method
