.class Lid/tvstabil/player/MainActivity$34$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity$34;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/tvstabil/player/MainActivity$34;


# direct methods
.method constructor <init>(Lid/tvstabil/player/MainActivity$34;)V
    .locals 0

    .line 1401
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$34$3;->this$1:Lid/tvstabil/player/MainActivity$34;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1403
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$34$3;->this$1:Lid/tvstabil/player/MainActivity$34;

    iget-object v0, v0, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$4100(Lid/tvstabil/player/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$34$3;->this$1:Lid/tvstabil/player/MainActivity$34;

    iget-object v0, v0, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Offline/tidak terjangkau \u2014 memakai cache terakhir ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/tvstabil/player/MainActivity$34$3;->this$1:Lid/tvstabil/player/MainActivity$34;

    iget-object v2, v2, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v2}, Lid/tvstabil/player/MainActivity;->access$4100(Lid/tvstabil/player/MainActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " channel)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lid/tvstabil/player/MainActivity;->access$1300(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V

    .line 1404
    :cond_0
    return-void
.end method
