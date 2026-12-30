.class Lid/tvstabil/player/MainActivity$42;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity;->showMenuDialog()V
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

    .line 1941
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$42;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 1943
    const/4 p1, 0x1

    if-nez p2, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$42;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$000(Lid/tvstabil/player/MainActivity;)Lid/tvstabil/player/Channel;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p2, p0, Lid/tvstabil/player/MainActivity$42;->this$0:Lid/tvstabil/player/MainActivity;

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$42;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$000(Lid/tvstabil/player/MainActivity;)Lid/tvstabil/player/Channel;

    move-result-object v0

    invoke-static {p2, v0, p1}, Lid/tvstabil/player/MainActivity;->access$200(Lid/tvstabil/player/MainActivity;Lid/tvstabil/player/Channel;Z)V

    goto/16 :goto_2

    .line 1944
    :cond_0
    if-ne p2, p1, :cond_2

    .line 1945
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$42;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$6000(Lid/tvstabil/player/MainActivity;)Lid/tvstabil/player/Channel;

    move-result-object p1

    .line 1946
    if-eqz p1, :cond_1

    iget-object p2, p0, Lid/tvstabil/player/MainActivity$42;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p2, p1}, Lid/tvstabil/player/MainActivity;->access$4400(Lid/tvstabil/player/MainActivity;Lid/tvstabil/player/Channel;)V

    .line 1947
    :cond_1
    goto/16 :goto_2

    .line 1948
    :cond_2
    const/4 v0, 0x2

    if-ne p2, v0, :cond_5

    .line 1949
    iget-object p2, p0, Lid/tvstabil/player/MainActivity$42;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p2}, Lid/tvstabil/player/MainActivity;->access$2200(Lid/tvstabil/player/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string v0, "quality"

    const-string v1, "hemat"

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1950
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "sedang"

    if-eqz v0, :cond_3

    move-object v1, v2

    goto :goto_0

    :cond_3
    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    const-string v1, "terbaik"

    .line 1951
    :cond_4
    :goto_0
    iget-object p2, p0, Lid/tvstabil/player/MainActivity$42;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p2, v1, p1}, Lid/tvstabil/player/MainActivity;->access$6100(Lid/tvstabil/player/MainActivity;Ljava/lang/String;Z)V

    .line 1952
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$42;->this$0:Lid/tvstabil/player/MainActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Kualitas: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$42;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$6200(Lid/tvstabil/player/MainActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lid/tvstabil/player/MainActivity;->access$6300(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V

    .line 1953
    goto :goto_2

    .line 1954
    :cond_5
    const/4 p1, 0x3

    if-ne p2, p1, :cond_6

    iget-object p1, p0, Lid/tvstabil/player/MainActivity$42;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$2300(Lid/tvstabil/player/MainActivity;)V

    goto :goto_2

    .line 1955
    :cond_6
    const/4 p1, 0x4

    if-ne p2, p1, :cond_7

    iget-object p1, p0, Lid/tvstabil/player/MainActivity$42;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$6400(Lid/tvstabil/player/MainActivity;)V

    goto :goto_2

    .line 1956
    :cond_7
    const/4 p1, 0x5

    if-ne p2, p1, :cond_8

    .line 1957
    :try_start_0
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$42;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$4900(Lid/tvstabil/player/MainActivity;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 1958
    :goto_1
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$42;->this$0:Lid/tvstabil/player/MainActivity;

    const-string p2, "Cache dihapus \u2014 memakai paket bawaan"

    invoke-static {p1, p2}, Lid/tvstabil/player/MainActivity;->access$6300(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V

    .line 1959
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$42;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$6500(Lid/tvstabil/player/MainActivity;)V

    .line 1960
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$42;->this$0:Lid/tvstabil/player/MainActivity;

    iget-object p2, p0, Lid/tvstabil/player/MainActivity$42;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p2}, Lid/tvstabil/player/MainActivity;->access$5100(Lid/tvstabil/player/MainActivity;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lid/tvstabil/player/MainActivity;->access$5200(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V

    .line 1962
    :cond_8
    :goto_2
    return-void
.end method
