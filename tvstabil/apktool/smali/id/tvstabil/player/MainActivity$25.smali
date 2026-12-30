.class Lid/tvstabil/player/MainActivity$25;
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

    .line 1097
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 8

    .line 1103
    const/4 p3, 0x1

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 1104
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1105
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1106
    const/16 v1, 0x10

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1107
    iget-object v1, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    const/16 v2, 0x8

    invoke-static {v1, v2}, Lid/tvstabil/player/MainActivity;->access$3900(Lid/tvstabil/player/MainActivity;I)I

    move-result v1

    iget-object v3, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v3, v2}, Lid/tvstabil/player/MainActivity;->access$3900(Lid/tvstabil/player/MainActivity;I)I

    move-result v3

    iget-object v4, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v4, v2}, Lid/tvstabil/player/MainActivity;->access$3900(Lid/tvstabil/player/MainActivity;I)I

    move-result v4

    iget-object v5, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v5, v2}, Lid/tvstabil/player/MainActivity;->access$3900(Lid/tvstabil/player/MainActivity;I)I

    move-result v5

    invoke-virtual {p2, v1, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1108
    new-instance v1, Landroid/widget/ImageView;

    iget-object v3, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {v1, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1109
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    const/16 v5, 0x40

    invoke-static {v4, v5}, Lid/tvstabil/player/MainActivity;->access$3900(Lid/tvstabil/player/MainActivity;I)I

    move-result v4

    iget-object v5, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    const/16 v6, 0x28

    invoke-static {v5, v6}, Lid/tvstabil/player/MainActivity;->access$3900(Lid/tvstabil/player/MainActivity;I)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1110
    iget-object v4, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    const/16 v5, 0xa

    invoke-static {v4, v5}, Lid/tvstabil/player/MainActivity;->access$3900(Lid/tvstabil/player/MainActivity;I)I

    move-result v4

    invoke-virtual {v3, v0, v0, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1111
    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1112
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1113
    const-string v3, "#10241A"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 1114
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1115
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1116
    invoke-virtual {v3, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1117
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1118
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1119
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1120
    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1121
    const/high16 v5, 0x41880000    # 17.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1122
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1123
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1124
    const-string v6, "#9FB3A8"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1125
    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1126
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1127
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1128
    new-instance v3, Landroid/widget/TextView;

    iget-object v6, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {v3, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1129
    const/high16 v6, 0x41a00000    # 20.0f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1130
    iget-object v6, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v6, v2}, Lid/tvstabil/player/MainActivity;->access$3900(Lid/tvstabil/player/MainActivity;I)I

    move-result v2

    iget-object v6, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    const/4 v7, 0x4

    invoke-static {v6, v7}, Lid/tvstabil/player/MainActivity;->access$3900(Lid/tvstabil/player/MainActivity;I)I

    move-result v6

    invoke-virtual {v3, v2, v0, v6, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1131
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1132
    filled-new-array {v1, v4, v5, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 1133
    goto :goto_0

    .line 1134
    :cond_0
    check-cast p2, Landroid/widget/LinearLayout;

    .line 1136
    :goto_0
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Object;

    .line 1137
    aget-object v0, v1, v0

    check-cast v0, Landroid/widget/ImageView;

    aget-object v2, v1, p3

    check-cast v2, Landroid/widget/TextView;

    const/4 v3, 0x2

    aget-object v3, v1, v3

    check-cast v3, Landroid/widget/TextView;

    const/4 v4, 0x3

    aget-object v1, v1, v4

    check-cast v1, Landroid/widget/TextView;

    .line 1138
    iget-object v4, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v4}, Lid/tvstabil/player/MainActivity;->access$4000(Lid/tvstabil/player/MainActivity;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lid/tvstabil/player/Channel;

    .line 1139
    iget-object v5, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v5}, Lid/tvstabil/player/MainActivity;->access$4100(Lid/tvstabil/player/MainActivity;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v5

    .line 1140
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    if-ltz v5, :cond_1

    add-int/2addr v5, p3

    goto :goto_1

    :cond_1
    add-int/lit8 v5, p1, 0x1

    :goto_1
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p3, v4, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    filled-new-array {p1, p3}, [Ljava/lang/Object;

    move-result-object p1

    const-string p3, "%02d  %s"

    invoke-static {v6, p3, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1141
    invoke-virtual {v4}, Lid/tvstabil/player/Channel;->displayGroup()Ljava/lang/String;

    move-result-object p1

    .line 1142
    iget-object p3, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p3}, Lid/tvstabil/player/MainActivity;->access$000(Lid/tvstabil/player/MainActivity;)Lid/tvstabil/player/Channel;

    move-result-object p3

    if-eqz p3, :cond_2

    iget-object p3, v4, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    iget-object v2, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v2}, Lid/tvstabil/player/MainActivity;->access$000(Lid/tvstabil/player/MainActivity;)Lid/tvstabil/player/Channel;

    move-result-object v2

    iget-object v2, v2, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u25b6 Sedang diputar \u2022 "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1143
    :cond_2
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1144
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$4200(Lid/tvstabil/player/MainActivity;)Ljava/util/Set;

    move-result-object p1

    invoke-virtual {v4}, Lid/tvstabil/player/Channel;->favKey()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    .line 1145
    if-eqz p1, :cond_3

    const-string p3, "\u2605"

    goto :goto_2

    :cond_3
    const-string p3, "\u2606"

    :goto_2
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1146
    if-eqz p1, :cond_4

    const-string p1, "#FFD34D"

    goto :goto_3

    :cond_4
    const-string p1, "#5A6B60"

    :goto_3
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1147
    iget-object p1, v4, Lid/tvstabil/player/Channel;->logo:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 1148
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$25;->this$0:Lid/tvstabil/player/MainActivity;

    iget-object p3, v4, Lid/tvstabil/player/Channel;->logo:Ljava/lang/String;

    invoke-static {p1, p3, v0}, Lid/tvstabil/player/MainActivity;->access$4300(Lid/tvstabil/player/MainActivity;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 1149
    return-object p2
.end method
