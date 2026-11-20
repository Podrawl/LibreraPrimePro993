.class public Lcom/foobnix/pdf/info/widget/TTSWidget;
.super Landroid/appwidget/AppWidgetProvider;
.source "TTSWidget.java"


# instance fields
.field bookPath:Ljava/lang/String;

.field handler:Landroid/os/Handler;

.field private volatile isLoading:Z

.field textUpdate:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$-Ee-f4pWf7LZKszgd3dl_wMzIXE(Lcom/foobnix/pdf/info/widget/TTSWidget;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/foobnix/pdf/info/widget/TTSWidget;->lambda$onUpdate$0(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 43
    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Lcom/foobnix/pdf/info/widget/TTSWidget;->isLoading:Z

    .line 50
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/foobnix/pdf/info/widget/TTSWidget;->handler:Landroid/os/Handler;

    return-void
.end method

.method private synthetic lambda$onUpdate$0(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 0

    .line 58
    invoke-virtual {p0, p1, p2, p3}, Lcom/foobnix/pdf/info/widget/TTSWidget;->onUpdateAsync(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 160
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.appwidget.action.APPWIDGET_UPDATE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 162
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 163
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "android.intent.extra.TEXT"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/widget/TTSWidget;->textUpdate:Ljava/lang/String;

    .line 164
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "bookPath"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/widget/TTSWidget;->bookPath:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 167
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 169
    :cond_0
    :goto_0
    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lcom/foobnix/pdf/info/widget/TTSWidget;

    invoke-direct {v1, p1, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v0

    .line 170
    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    invoke-virtual {p0, p1, v1, v0}, Lcom/foobnix/pdf/info/widget/TTSWidget;->onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V

    .line 173
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/appwidget/AppWidgetProvider;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method public declared-synchronized onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 2

    monitor-enter p0

    .line 54
    :try_start_0
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/widget/TTSWidget;->isLoading:Z

    if-eqz v0, :cond_0

    .line 55
    const-string p1, "TTSWidget update skipped \u2013 load already running"

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 56
    monitor-exit p0

    return-void

    .line 58
    :cond_0
    :try_start_1
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->executorService:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/foobnix/pdf/info/widget/TTSWidget$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/foobnix/pdf/info/widget/TTSWidget$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/pdf/info/widget/TTSWidget;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 59
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized onUpdateAsync(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 3

    monitor-enter p0

    .line 62
    :try_start_0
    const-string v0, "TTSWidget"

    const-string v1, "onUpdate1"

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/TTSWidget;->bookPath:Ljava/lang/String;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v0, 0x1

    .line 63
    iput-boolean v0, p0, Lcom/foobnix/pdf/info/widget/TTSWidget;->isLoading:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v0, 0x0

    .line 66
    :try_start_1
    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/TTSWidget;->bookPath:Ljava/lang/String;

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 67
    invoke-static {p1}, Lcom/foobnix/model/AppProfile;->init(Landroid/content/Context;)V

    .line 68
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/foobnix/model/AppData;->getAllRecent(Z)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 69
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_0

    .line 70
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/dao2/FileMeta;

    .line 71
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->getFileMetaBookName(Lcom/foobnix/dao2/FileMeta;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/foobnix/pdf/info/widget/TTSWidget;->textUpdate:Ljava/lang/String;

    .line 72
    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/foobnix/pdf/info/widget/TTSWidget;->bookPath:Ljava/lang/String;

    .line 77
    :cond_0
    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/TTSWidget;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/foobnix/pdf/info/widget/TTSWidget$1;

    invoke-direct {v2, p0, p1, p3, p2}, Lcom/foobnix/pdf/info/widget/TTSWidget$1;-><init>(Lcom/foobnix/pdf/info/widget/TTSWidget;Landroid/content/Context;[ILandroid/appwidget/AppWidgetManager;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 152
    :try_start_2
    iput-boolean v0, p0, Lcom/foobnix/pdf/info/widget/TTSWidget;->isLoading:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 156
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 152
    :try_start_3
    iput-boolean v0, p0, Lcom/foobnix/pdf/info/widget/TTSWidget;->isLoading:Z

    .line 153
    throw p1

    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method
