.class Lid/tvstabil/player/MainActivity$35;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity;->rebuildChips()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/tvstabil/player/MainActivity;

.field final synthetic val$g:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1430
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$35;->this$0:Lid/tvstabil/player/MainActivity;

    iput-object p2, p0, Lid/tvstabil/player/MainActivity$35;->val$g:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1431
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$35;->this$0:Lid/tvstabil/player/MainActivity;

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$35;->val$g:Ljava/lang/String;

    invoke-static {p1, v0}, Lid/tvstabil/player/MainActivity;->access$5200(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V

    iget-object p1, p0, Lid/tvstabil/player/MainActivity$35;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$2600(Lid/tvstabil/player/MainActivity;)Landroid/widget/ListView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ListView;->requestFocus()Z

    return-void
.end method
