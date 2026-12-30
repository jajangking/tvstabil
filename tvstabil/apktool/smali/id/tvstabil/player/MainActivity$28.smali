.class Lid/tvstabil/player/MainActivity$28;
.super Landroid/widget/ArrayAdapter;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity;->setupList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lid/tvstabil/player/Channel;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lid/tvstabil/player/MainActivity;


# direct methods
.method constructor <init>(Lid/tvstabil/player/MainActivity;Landroid/content/Context;ILjava/util/List;)V
    .locals 0

    .line 1165
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$28;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    .line 1168
    instance-of p3, p2, Landroid/widget/TextView;

    if-eqz p3, :cond_0

    .line 1169
    check-cast p2, Landroid/widget/TextView;

    goto :goto_0

    .line 1171
    :cond_0
    new-instance p2, Landroid/widget/TextView;

    iget-object p3, p0, Lid/tvstabil/player/MainActivity$28;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1172
    iget-object p3, p0, Lid/tvstabil/player/MainActivity$28;->this$0:Lid/tvstabil/player/MainActivity;

    const/16 v0, 0xc

    invoke-static {p3, v0}, Lid/tvstabil/player/MainActivity;->access$3900(Lid/tvstabil/player/MainActivity;I)I

    move-result p3

    iget-object v1, p0, Lid/tvstabil/player/MainActivity$28;->this$0:Lid/tvstabil/player/MainActivity;

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lid/tvstabil/player/MainActivity;->access$3900(Lid/tvstabil/player/MainActivity;I)I

    move-result v1

    iget-object v3, p0, Lid/tvstabil/player/MainActivity$28;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v3, v0}, Lid/tvstabil/player/MainActivity;->access$3900(Lid/tvstabil/player/MainActivity;I)I

    move-result v0

    iget-object v3, p0, Lid/tvstabil/player/MainActivity$28;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v3, v2}, Lid/tvstabil/player/MainActivity;->access$3900(Lid/tvstabil/player/MainActivity;I)I

    move-result v2

    invoke-virtual {p2, p3, v1, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1173
    const/high16 p3, 0x41800000    # 16.0f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1175
    :goto_0
    iget-object p3, p0, Lid/tvstabil/player/MainActivity$28;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p3}, Lid/tvstabil/player/MainActivity;->access$4000(Lid/tvstabil/player/MainActivity;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lid/tvstabil/player/Channel;

    .line 1176
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$28;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$000(Lid/tvstabil/player/MainActivity;)Lid/tvstabil/player/Channel;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p3, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    iget-object v2, p0, Lid/tvstabil/player/MainActivity$28;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v2}, Lid/tvstabil/player/MainActivity;->access$000(Lid/tvstabil/player/MainActivity;)Lid/tvstabil/player/Channel;

    move-result-object v2

    iget-object v2, v2, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 1177
    :goto_1
    iget-object v2, p0, Lid/tvstabil/player/MainActivity$28;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v2}, Lid/tvstabil/player/MainActivity;->access$4100(Lid/tvstabil/player/MainActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, p3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 1178
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    if-ltz v2, :cond_2

    add-int/2addr v2, v1

    goto :goto_2

    :cond_2
    add-int/lit8 v2, p1, 0x1

    :goto_2
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p3, p3, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    filled-new-array {p1, p3}, [Ljava/lang/Object;

    move-result-object p1

    const-string p3, "%02d  %s"

    invoke-static {v3, p3, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1179
    if-eqz v0, :cond_3

    const-string p1, "#35E08A"

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    goto :goto_3

    :cond_3
    const/4 p1, -0x1

    :goto_3
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1180
    if-eqz v0, :cond_4

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_4

    :cond_4
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_4
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1181
    return-object p2
.end method
