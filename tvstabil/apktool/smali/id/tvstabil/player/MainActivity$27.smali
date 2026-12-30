.class Lid/tvstabil/player/MainActivity$27;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity;->setupList()V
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

    .line 1158
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$27;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 1160
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$27;->this$0:Lid/tvstabil/player/MainActivity;

    iget-object p2, p0, Lid/tvstabil/player/MainActivity$27;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p2}, Lid/tvstabil/player/MainActivity;->access$4000(Lid/tvstabil/player/MainActivity;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lid/tvstabil/player/Channel;

    invoke-static {p1, p2}, Lid/tvstabil/player/MainActivity;->access$4400(Lid/tvstabil/player/MainActivity;Lid/tvstabil/player/Channel;)V

    .line 1161
    const/4 p1, 0x1

    return p1
.end method
