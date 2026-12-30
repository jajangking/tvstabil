.class Lid/tvstabil/player/MainActivity$34$2;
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

.field final synthetic val$fresh:Ljava/util/List;

.field final synthetic val$mirror:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/tvstabil/player/MainActivity$34;Ljava/util/List;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1389
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$34$2;->this$1:Lid/tvstabil/player/MainActivity$34;

    iput-object p2, p0, Lid/tvstabil/player/MainActivity$34$2;->val$fresh:Ljava/util/List;

    iput-object p3, p0, Lid/tvstabil/player/MainActivity$34$2;->val$mirror:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1391
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$34$2;->this$1:Lid/tvstabil/player/MainActivity$34;

    iget-object v0, v0, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity$34$2;->val$fresh:Ljava/util/List;

    invoke-static {v0, v1}, Lid/tvstabil/player/MainActivity;->access$4102(Lid/tvstabil/player/MainActivity;Ljava/util/List;)Ljava/util/List;

    .line 1392
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$34$2;->this$1:Lid/tvstabil/player/MainActivity$34;

    iget-object v0, v0, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$5000(Lid/tvstabil/player/MainActivity;)V

    .line 1393
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$34$2;->this$1:Lid/tvstabil/player/MainActivity$34;

    iget-object v0, v0, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity$34$2;->this$1:Lid/tvstabil/player/MainActivity$34;

    iget-object v1, v1, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v1}, Lid/tvstabil/player/MainActivity;->access$5100(Lid/tvstabil/player/MainActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lid/tvstabil/player/MainActivity;->access$5200(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V

    .line 1394
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$34$2;->this$1:Lid/tvstabil/player/MainActivity$34;

    iget-object v0, v0, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Sumber online ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/tvstabil/player/MainActivity$34$2;->this$1:Lid/tvstabil/player/MainActivity$34;

    iget-object v2, v2, Lid/tvstabil/player/MainActivity$34;->this$0:Lid/tvstabil/player/MainActivity;

    iget-object v3, p0, Lid/tvstabil/player/MainActivity$34$2;->val$mirror:Ljava/lang/String;

    invoke-static {v2, v3}, Lid/tvstabil/player/MainActivity;->access$5300(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") \u2022 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/tvstabil/player/MainActivity$34$2;->val$fresh:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " channel \u2022 cache diperbarui"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lid/tvstabil/player/MainActivity;->access$1300(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V

    .line 1395
    return-void
.end method
