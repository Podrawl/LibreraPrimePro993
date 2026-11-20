.class public Lcom/foobnix/pdf/info/widget/RecentUpates;
.super Ljava/lang/Object;
.source "RecentUpates.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static updateAll()V
    .locals 7

    .line 43
    const-string v0, "android.appwidget.action.APPWIDGET_UPDATE"

    sget-object v1, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 48
    :cond_0
    invoke-static {v1}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    .line 50
    const-string v2, "MUPDF!"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "RecentUpates"

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v2, 0x0

    .line 54
    :try_start_0
    new-instance v3, Landroid/content/Intent;

    const-class v4, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;

    invoke-direct {v3, v1, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 55
    invoke-virtual {v3, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 56
    invoke-virtual {v1, v3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 59
    new-instance v3, Landroid/content/Intent;

    const-class v4, Lcom/foobnix/pdf/info/widget/TTSWidget;

    invoke-direct {v3, v1, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 60
    invoke-virtual {v3, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 61
    invoke-virtual {v1, v3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 65
    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v0, v3}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 68
    :goto_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x19

    if-lt v0, v3, :cond_2

    .line 71
    :try_start_1
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/ui2/AppDB;->getRecentLastNoFolder()Lcom/foobnix/dao2/FileMeta;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 72
    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 73
    new-instance v3, Ljava/io/File;

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 74
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-nez v4, :cond_1

    .line 75
    const-string v0, "Book not found"

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_1

    .line 79
    :cond_1
    const-class v4, Landroid/content/pm/ShortcutManager;

    invoke-virtual {v1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ShortcutManager;

    .line 83
    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v1, v5, v6}, Lcom/foobnix/pdf/info/IMG;->getCoverPageWithEffect(Landroid/content/Context;Ljava/lang/String;Lcom/foobnix/pdf/info/IMG$ResourceReady;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v5

    new-instance v6, Lcom/foobnix/pdf/info/widget/RecentUpates$1;

    invoke-direct {v6, v1, v3, v0, v4}, Lcom/foobnix/pdf/info/widget/RecentUpates$1;-><init>(Landroid/content/Context;Ljava/io/File;Lcom/foobnix/dao2/FileMeta;Landroid/content/pm/ShortcutManager;)V

    invoke-virtual {v5, v6}, Lcom/bumptech/glide/RequestBuilder;->into(Lcom/bumptech/glide/request/target/Target;)Lcom/bumptech/glide/request/target/Target;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 129
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_2
    :goto_1
    return-void
.end method
