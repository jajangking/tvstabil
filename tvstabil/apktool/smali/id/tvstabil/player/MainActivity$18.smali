.class Lid/tvstabil/player/MainActivity$18;
.super Landroid/webkit/WebViewClient;
.source "MainActivity.java"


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

    .line 920
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$18;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    .line 925
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$18;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$600(Lid/tvstabil/player/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$18;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$600(Lid/tvstabil/player/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 926
    :cond_0
    if-eqz p2, :cond_1

    const-string v0, "about:blank"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    return-void

    .line 927
    :cond_1
    iget-object p2, p0, Lid/tvstabil/player/MainActivity$18;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p2}, Lid/tvstabil/player/MainActivity;->access$2800(Lid/tvstabil/player/MainActivity;)Landroid/widget/TextView;

    move-result-object p2

    if-eqz p2, :cond_2

    iget-object p2, p0, Lid/tvstabil/player/MainActivity$18;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p2}, Lid/tvstabil/player/MainActivity;->access$2800(Lid/tvstabil/player/MainActivity;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 928
    :cond_2
    iget-object p2, p0, Lid/tvstabil/player/MainActivity$18;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p2, p1}, Lid/tvstabil/player/MainActivity;->access$2900(Lid/tvstabil/player/MainActivity;Landroid/webkit/WebView;)V

    .line 929
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 922
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$18;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$600(Lid/tvstabil/player/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lid/tvstabil/player/MainActivity$18;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$600(Lid/tvstabil/player/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 923
    :cond_0
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .locals 0

    .line 931
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 932
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$18;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$600(Lid/tvstabil/player/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/16 p2, 0x8

    if-eqz p1, :cond_0

    iget-object p1, p0, Lid/tvstabil/player/MainActivity$18;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$600(Lid/tvstabil/player/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 933
    :cond_0
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$18;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$3000(Lid/tvstabil/player/MainActivity;)V

    .line 934
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$18;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$3100(Lid/tvstabil/player/MainActivity;)Landroid/webkit/WebView;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lid/tvstabil/player/MainActivity$18;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$3100(Lid/tvstabil/player/MainActivity;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 935
    :cond_1
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$18;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$3200(Lid/tvstabil/player/MainActivity;)Landroid/view/TextureView;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lid/tvstabil/player/MainActivity$18;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$3200(Lid/tvstabil/player/MainActivity;)Landroid/view/TextureView;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/TextureView;->setVisibility(I)V

    .line 936
    :cond_2
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$18;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$1500(Lid/tvstabil/player/MainActivity;)V

    .line 938
    :cond_3
    return-void
.end method
