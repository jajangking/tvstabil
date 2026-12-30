.class Lid/tvstabil/player/MainActivity$15;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity;->installCrashHandler()V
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

    .line 746
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$15;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 11

    .line 749
    const-string p1, "crash_count"

    const-string p2, "crash_first"

    :try_start_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$15;->this$0:Lid/tvstabil/player/MainActivity;

    const-string v1, "tvstabil"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lid/tvstabil/player/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 750
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 751
    invoke-interface {v0, p2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 752
    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 753
    sub-long v7, v3, v5

    const-wide/32 v9, 0xea60

    cmp-long v7, v7, v9

    const/4 v8, 0x1

    if-lez v7, :cond_0

    move-wide v5, v3

    goto :goto_0

    :cond_0
    add-int/2addr v8, v1

    .line 754
    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p2, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2, p1, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 755
    const/4 p1, 0x3

    if-ge v8, p1, :cond_1

    .line 756
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lid/tvstabil/player/MainActivity$15;->this$0:Lid/tvstabil/player/MainActivity;

    const-class v0, Lid/tvstabil/player/MainActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 757
    const p2, 0x10008000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 758
    iget-object p2, p0, Lid/tvstabil/player/MainActivity$15;->this$0:Lid/tvstabil/player/MainActivity;

    const/high16 v0, 0xc000000

    invoke-static {p2, v2, p1, v0}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 760
    iget-object p2, p0, Lid/tvstabil/player/MainActivity$15;->this$0:Lid/tvstabil/player/MainActivity;

    const-string v0, "alarm"

    invoke-virtual {p2, v0}, Lid/tvstabil/player/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/AlarmManager;

    .line 761
    if-eqz p2, :cond_1

    const-wide/16 v0, 0x4b0

    add-long/2addr v3, v0

    invoke-virtual {p2, v2, v3, v4, p1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 763
    :catchall_0
    move-exception p1

    :cond_1
    :goto_1
    nop

    .line 764
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    invoke-static {p1}, Landroid/os/Process;->killProcess(I)V

    .line 765
    const/16 p1, 0xa

    invoke-static {p1}, Ljava/lang/System;->exit(I)V

    .line 766
    return-void
.end method
