.class Lcom/foobnix/pdf/info/widget/StackRemoteViewsFactory;
.super Ljava/lang/Object;
.source "StackGridWidgetService.java"

# interfaces
.implements Landroid/widget/RemoteViewsService$RemoteViewsFactory;


# instance fields
.field private context:Landroid/content/Context;

.field private recent:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/StackRemoteViewsFactory;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 2

    .line 73
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/StackRemoteViewsFactory;->recent:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->widgetItemsCount:I

    if-le v0, v1, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->widgetItemsCount:I

    return v0

    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/StackRemoteViewsFactory;->recent:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getLoadingView()Landroid/widget/RemoteViews;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getViewAt(I)Landroid/widget/RemoteViews;
    .locals 8

    .line 78
    new-instance v1, Landroid/widget/RemoteViews;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/StackRemoteViewsFactory;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    sget v2, Lcom/foobnix/pdf/info/R$layout;->widget_grid_image:I

    invoke-direct {v1, v0, v2}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 80
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/StackRemoteViewsFactory;->recent:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gt v0, p1, :cond_0

    return-object v1

    .line 84
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/StackRemoteViewsFactory;->recent:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/foobnix/dao2/FileMeta;

    const/4 v7, 0x0

    .line 87
    :try_start_0
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    .line 88
    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bumptech/glide/RequestManager;->asBitmap()Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/pdf/info/IMG;->getCoverUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bumptech/glide/RequestBuilder;->submit()Lcom/bumptech/glide/request/FutureTarget;

    move-result-object v0

    invoke-interface {v0}, Lcom/bumptech/glide/request/FutureTarget;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 89
    sget v2, Lcom/foobnix/pdf/info/R$id;->imageView1:I

    invoke-virtual {v1, v2, v0}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    .line 90
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_1

    .line 91
    sget v0, Lcom/foobnix/pdf/info/R$id;->imageView1:I

    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->getImageSize()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v0, v2, v7}, Landroid/widget/RemoteViews;->setViewLayoutWidth(IFI)V

    .line 93
    :cond_1
    sget v2, Lcom/foobnix/pdf/info/R$id;->imageView1:I

    sget v3, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v4, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v6, Lcom/foobnix/android/utils/Dips;->DP_2:I

    invoke-virtual/range {v1 .. v6}, Landroid/widget/RemoteViews;->setViewPadding(IIIII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 95
    new-array v2, v7, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 99
    :goto_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 100
    new-instance v2, Ljava/io/File;

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    const-string v2, "uri"

    invoke-virtual {v0, v2, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 101
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 102
    invoke-virtual {p1, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 104
    sget v0, Lcom/foobnix/pdf/info/R$id;->imageView1:I

    invoke-virtual {v1, v0, p1}, Landroid/widget/RemoteViews;->setOnClickFillInIntent(ILandroid/content/Intent;)V

    return-object v1
.end method

.method public getViewTypeCount()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public hasStableIds()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public onCreate()V
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/StackRemoteViewsFactory;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/foobnix/model/AppProfile;->init(Landroid/content/Context;)V

    .line 53
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/widget/StackRemoteViewsFactory;->onDataSetChanged()V

    return-void
.end method

.method public onDataSetChanged()V
    .locals 2

    .line 58
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isStarsInWidget:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 59
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/foobnix/model/AppData;->getAllFavoriteFiles(Z)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/widget/StackRemoteViewsFactory;->recent:Ljava/util/List;

    goto :goto_0

    .line 61
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/foobnix/model/AppData;->getAllRecent(Z)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/widget/StackRemoteViewsFactory;->recent:Ljava/util/List;

    .line 63
    :goto_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/StackRemoteViewsFactory;->recent:Ljava/util/List;

    invoke-static {v0}, Lcom/foobnix/ui2/AppDB;->removeClouds(Ljava/util/List;)V

    return-void
.end method

.method public onDestroy()V
    .locals 0

    return-void
.end method
