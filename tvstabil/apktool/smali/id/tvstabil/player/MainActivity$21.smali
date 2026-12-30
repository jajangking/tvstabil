.class Lid/tvstabil/player/MainActivity$21;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity;->buildUi()V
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

    .line 1011
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$21;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1012
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$21;->this$0:Lid/tvstabil/player/MainActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0, v0}, Lid/tvstabil/player/MainActivity;->access$1100(Lid/tvstabil/player/MainActivity;IZ)V

    return-void
.end method
