.class public Lcom/foobnix/pdf/info/widget/RecentBooksWidget;
.super Landroid/appwidget/AppWidgetProvider;
.source "RecentBooksWidget.java"


# static fields
.field private static final ACTION_MY:Ljava/lang/String; = "my"

.field public static final TEST_LOCALE_POS:Ljava/lang/String; = "TEST_LOCALE_POS"


# instance fields
.field private context:Landroid/content/Context;

.field handler:Landroid/os/Handler;

.field private volatile isLoading:Z


# direct methods
.method public static synthetic $r8$lambda$hNuP2JDbTXaKI1iCXF9C8snMrHk(Lcom/foobnix/pdf/info/widget/RecentBooksWidget;Landroid/widget/RemoteViews;Landroid/appwidget/AppWidgetManager;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->lambda$updateList$0(Landroid/widget/RemoteViews;Landroid/appwidget/AppWidgetManager;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetcontext(Lcom/foobnix/pdf/info/widget/RecentBooksWidget;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->context:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputisLoading(Lcom/foobnix/pdf/info/widget/RecentBooksWidget;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->isLoading:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 53
    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    const/4 v0, 0x0

    .line 60
    iput-boolean v0, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->isLoading:Z

    .line 62
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->handler:Landroid/os/Handler;

    return-void
.end method

.method private synthetic lambda$updateList$0(Landroid/widget/RemoteViews;Landroid/appwidget/AppWidgetManager;I)V
    .locals 0

    .line 149
    invoke-direct {p0, p1, p2, p3}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->loadAndUpdateWidget(Landroid/widget/RemoteViews;Landroid/appwidget/AppWidgetManager;I)V

    return-void
.end method

.method private loadAndUpdateWidget(Landroid/widget/RemoteViews;Landroid/appwidget/AppWidgetManager;I)V
    .locals 7

    const/4 v0, 0x1

    .line 154
    iput-boolean v0, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->isLoading:Z

    .line 156
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v0, 0xfa

    const/4 v2, 0x0

    .line 159
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 160
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isStarsInWidget:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v0, :cond_0

    .line 161
    :try_start_1
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/foobnix/model/AppData;->getAllFavoriteFiles(Z)Ljava/util/List;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p1, v0

    move-object p2, p1

    move-object p1, p0

    goto :goto_1

    .line 163
    :cond_0
    :try_start_2
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/foobnix/model/AppData;->getAllRecent(Z)Ljava/util/List;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 165
    :goto_0
    invoke-static {v4}, Lcom/foobnix/ui2/AppDB;->removeClouds(Ljava/util/List;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 173
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;

    move-object v2, p0

    move-object v3, p1

    move-object v5, p2

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;-><init>(Lcom/foobnix/pdf/info/widget/RecentBooksWidget;Landroid/widget/RemoteViews;Ljava/util/List;Landroid/appwidget/AppWidgetManager;I)V

    move-object p1, v2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catch_1
    move-exception v0

    move-object p1, p0

    move-object p2, v0

    .line 168
    :goto_1
    new-array p3, v2, [Ljava/lang/Object;

    invoke-static {p2, p3}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 169
    iput-boolean v2, p1, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->isLoading:Z

    return-void
.end method

.method private updateGrid(Landroid/widget/RemoteViews;Landroid/appwidget/AppWidgetManager;I)V
    .locals 2

    .line 134
    new-instance p2, Landroid/content/Intent;

    iget-object p3, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->context:Landroid/content/Context;

    const-class v0, Lcom/foobnix/pdf/info/widget/StackGridWidgetService;

    invoke-direct {p2, p3, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 135
    sget p3, Lcom/foobnix/pdf/info/R$id;->gridView1:I

    invoke-virtual {p1, p3, p2}, Landroid/widget/RemoteViews;->setRemoteAdapter(ILandroid/content/Intent;)V

    .line 137
    new-instance p2, Landroid/content/Intent;

    iget-object p3, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->context:Landroid/content/Context;

    const-class v0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;

    invoke-direct {p2, p3, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 138
    const-string p3, "my"

    invoke-virtual {p2, p3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 139
    iget-object p3, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->context:Landroid/content/Context;

    const/4 v0, 0x0

    const/high16 v1, 0x2000000

    invoke-static {p3, v0, p2, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p2

    .line 140
    sget p3, Lcom/foobnix/pdf/info/R$id;->gridView1:I

    invoke-virtual {p1, p3, p2}, Landroid/widget/RemoteViews;->setPendingIntentTemplate(ILandroid/app/PendingIntent;)V

    return-void
.end method

.method private updateList(Landroid/widget/RemoteViews;Landroid/appwidget/AppWidgetManager;I)V
    .locals 2

    .line 145
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->isLoading:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    .line 146
    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "RecentBooksWidget update skipped \u2013 load already running"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 149
    :cond_0
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->executorService:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/pdf/info/widget/RecentBooksWidget;Landroid/widget/RemoteViews;Landroid/appwidget/AppWidgetManager;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public onAppWidgetOptionsChanged(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;ILandroid/os/Bundle;)V
    .locals 0

    .line 127
    new-instance p2, Landroid/content/Intent;

    const-class p3, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;

    invoke-direct {p2, p1, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 128
    const-string p3, "android.appwidget.action.APPWIDGET_UPDATE"

    invoke-virtual {p2, p3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 129
    invoke-virtual {p1, p2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 67
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->context:Landroid/content/Context;

    .line 68
    invoke-static {p1}, Lcom/foobnix/model/AppProfile;->init(Landroid/content/Context;)V

    .line 70
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    filled-new-array {p2, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "RecentBooksWidget"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 71
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "my"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 73
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const-class v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    goto :goto_0

    :cond_0
    const-class v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    .line 75
    :goto_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "uri"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/net/Uri;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v1, v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 76
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v0, 0x0

    const/high16 v2, 0xc000000

    .line 79
    invoke-static {p1, v0, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 82
    :try_start_0
    invoke-virtual {v0}, Landroid/app/PendingIntent;->send()V
    :try_end_0
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_0 .. :try_end_0} :catch_0

    .line 88
    :catch_0
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.appwidget.action.APPWIDGET_UPDATE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 89
    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;

    invoke-direct {v1, p1, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v0

    .line 90
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->widgetType:I

    sget v2, Lcom/foobnix/model/AppState;->WIDGET_GRID:I

    if-ne v1, v2, :cond_2

    .line 91
    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$id;->gridView1:I

    invoke-virtual {v1, v0, v2}, Landroid/appwidget/AppWidgetManager;->notifyAppWidgetViewDataChanged([II)V

    .line 93
    :cond_2
    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    invoke-virtual {p0, p1, v1, v0}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V

    .line 96
    :cond_3
    invoke-super {p0, p1, p2}, Landroid/appwidget/AppWidgetProvider;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method public declared-synchronized onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 7

    monitor-enter p0

    const/4 v0, 0x0

    .line 104
    :try_start_0
    array-length v1, p3

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_1

    aget v3, p3, v2

    .line 106
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->widgetType:I

    sget v5, Lcom/foobnix/model/AppState;->WIDGET_GRID:I

    if-ne v4, v5, :cond_0

    .line 107
    new-instance v4, Landroid/widget/RemoteViews;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    sget v6, Lcom/foobnix/pdf/info/R$layout;->recent_images_widget_grid:I

    invoke-direct {v4, v5, v6}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 109
    invoke-direct {p0, v4, p2, v3}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->updateGrid(Landroid/widget/RemoteViews;Landroid/appwidget/AppWidgetManager;I)V

    .line 112
    invoke-virtual {p2, v3, v4}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    goto :goto_1

    .line 114
    :cond_0
    new-instance v4, Landroid/widget/RemoteViews;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    sget v6, Lcom/foobnix/pdf/info/R$layout;->recent_images_widget_list:I

    invoke-direct {v4, v5, v6}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 115
    invoke-direct {p0, v4, p2, v3}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->updateList(Landroid/widget/RemoteViews;Landroid/appwidget/AppWidgetManager;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    .line 120
    :try_start_1
    new-array p2, v0, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 122
    :cond_1
    monitor-exit p0

    return-void

    :goto_2
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public scaleCenterCrop(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .locals 6

    .line 262
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 263
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v2, p3

    int-to-float v0, v0

    div-float v3, v2, v0

    int-to-float v4, p2

    int-to-float v1, v1

    div-float v5, v4, v1

    .line 271
    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    mul-float/2addr v0, v3

    mul-float/2addr v3, v1

    sub-float/2addr v2, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v2, v1

    sub-float/2addr v4, v3

    div-float/2addr v4, v1

    .line 285
    new-instance v1, Landroid/graphics/RectF;

    add-float/2addr v0, v2

    add-float/2addr v3, v4

    invoke-direct {v1, v2, v4, v0, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 290
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    invoke-static {p3, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 291
    new-instance p3, Landroid/graphics/Canvas;

    invoke-direct {p3, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    .line 292
    invoke-virtual {p3, p1, v0, v1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-object p2
.end method
