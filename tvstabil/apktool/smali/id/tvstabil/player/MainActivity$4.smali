.class Lid/tvstabil/player/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity;->showOverlay(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/tvstabil/player/MainActivity;

.field final synthetic val$fIdx:I


# direct methods
.method constructor <init>(Lid/tvstabil/player/MainActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 248
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$4;->this$0:Lid/tvstabil/player/MainActivity;

    iput p2, p0, Lid/tvstabil/player/MainActivity$4;->val$fIdx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 250
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$4;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$1000(Lid/tvstabil/player/MainActivity;)Landroid/widget/ListView;

    move-result-object v0

    iget v1, p0, Lid/tvstabil/player/MainActivity$4;->val$fIdx:I

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelection(I)V

    .line 251
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$4;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$1000(Lid/tvstabil/player/MainActivity;)Landroid/widget/ListView;

    move-result-object v0

    iget v1, p0, Lid/tvstabil/player/MainActivity$4;->val$fIdx:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 252
    return-void
.end method
