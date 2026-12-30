.class Lid/tvstabil/player/MainActivity$29;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

    .line 1185
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$29;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 1187
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$29;->this$0:Lid/tvstabil/player/MainActivity;

    iget-object p2, p0, Lid/tvstabil/player/MainActivity$29;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p2}, Lid/tvstabil/player/MainActivity;->access$4000(Lid/tvstabil/player/MainActivity;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lid/tvstabil/player/Channel;

    const/4 p3, 0x1

    invoke-static {p1, p2, p3}, Lid/tvstabil/player/MainActivity;->access$200(Lid/tvstabil/player/MainActivity;Lid/tvstabil/player/Channel;Z)V

    .line 1188
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$29;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$900(Lid/tvstabil/player/MainActivity;)V

    .line 1189
    return-void
.end method
