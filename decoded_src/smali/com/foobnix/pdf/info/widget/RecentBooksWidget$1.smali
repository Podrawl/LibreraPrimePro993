.class Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;
.super Ljava/lang/Object;
.source "RecentBooksWidget.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->loadAndUpdateWidget(Landroid/widget/RemoteViews;Landroid/appwidget/AppWidgetManager;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/RecentBooksWidget;

.field final synthetic val$appWidgetId:I

.field final synthetic val$appWidgetManager:Landroid/appwidget/AppWidgetManager;

.field final synthetic val$recent:Ljava/util/List;

.field final synthetic val$remoteViews:Landroid/widget/RemoteViews;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/RecentBooksWidget;Landroid/widget/RemoteViews;Ljava/util/List;Landroid/appwidget/AppWidgetManager;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 173
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->this$0:Lcom/foobnix/pdf/info/widget/RecentBooksWidget;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->val$remoteViews:Landroid/widget/RemoteViews;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->val$recent:Ljava/util/List;

    iput-object p4, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->val$appWidgetManager:Landroid/appwidget/AppWidgetManager;

    iput p5, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->val$appWidgetId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x0

    .line 178
    :try_start_0
    const-class v1, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    .line 179
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 180
    const-class v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    .line 182
    :cond_0
    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->val$remoteViews:Landroid/widget/RemoteViews;

    sget v2, Lcom/foobnix/pdf/info/R$id;->linearLayout:I

    invoke-virtual {v1, v2}, Landroid/widget/RemoteViews;->removeAllViews(I)V

    .line 184
    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->val$recent:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_1

    .line 186
    new-instance v1, Landroid/widget/RemoteViews;

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->this$0:Lcom/foobnix/pdf/info/widget/RecentBooksWidget;

    invoke-static {v2}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->-$$Nest$fgetcontext(Lcom/foobnix/pdf/info/widget/RecentBooksWidget;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/foobnix/pdf/info/R$layout;->widget_list_image:I

    invoke-direct {v1, v2, v3}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 187
    sget v2, Lcom/foobnix/pdf/info/R$id;->imageView1:I

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->books_widget:I

    invoke-virtual {v1, v2, v3}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 189
    new-instance v2, Landroid/content/Intent;

    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->this$0:Lcom/foobnix/pdf/info/widget/RecentBooksWidget;

    invoke-static {v3}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->-$$Nest$fgetcontext(Lcom/foobnix/pdf/info/widget/RecentBooksWidget;)Landroid/content/Context;

    move-result-object v3

    const-class v4, Lcom/foobnix/ui2/MainTabs2;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 190
    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->this$0:Lcom/foobnix/pdf/info/widget/RecentBooksWidget;

    invoke-static {v3}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->-$$Nest$fgetcontext(Lcom/foobnix/pdf/info/widget/RecentBooksWidget;)Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x4000000

    invoke-static {v3, v0, v2, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 191
    sget v3, Lcom/foobnix/pdf/info/R$id;->imageView1:I

    invoke-virtual {v1, v3, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 193
    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->val$remoteViews:Landroid/widget/RemoteViews;

    sget v3, Lcom/foobnix/pdf/info/R$id;->linearLayout:I

    invoke-virtual {v2, v3, v1}, Landroid/widget/RemoteViews;->addView(ILandroid/widget/RemoteViews;)V

    goto :goto_1

    :cond_1
    move v1, v0

    .line 197
    :goto_0
    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->val$recent:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->widgetItemsCount:I

    if-ge v1, v2, :cond_2

    .line 198
    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->val$recent:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/foobnix/dao2/FileMeta;

    .line 200
    new-instance v3, Landroid/widget/RemoteViews;

    iget-object v4, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->this$0:Lcom/foobnix/pdf/info/widget/RecentBooksWidget;

    invoke-static {v4}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->-$$Nest$fgetcontext(Lcom/foobnix/pdf/info/widget/RecentBooksWidget;)Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    sget v5, Lcom/foobnix/pdf/info/R$layout;->widget_list_image:I

    invoke-direct {v3, v4, v5}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 201
    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->this$0:Lcom/foobnix/pdf/info/widget/RecentBooksWidget;

    invoke-static {v3}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->-$$Nest$fgetcontext(Lcom/foobnix/pdf/info/widget/RecentBooksWidget;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Lcom/foobnix/pdf/info/IMG;->getCoverPageWithEffect(Landroid/content/Context;Ljava/lang/String;Lcom/foobnix/pdf/info/IMG$ResourceReady;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v3

    new-instance v4, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1$1;

    invoke-direct {v4, p0, v2}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1$1;-><init>(Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;Lcom/foobnix/dao2/FileMeta;)V

    .line 202
    invoke-virtual {v3, v4}, Lcom/bumptech/glide/RequestBuilder;->into(Lcom/bumptech/glide/request/target/Target;)Lcom/bumptech/glide/request/target/Target;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 250
    :cond_2
    :goto_1
    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->this$0:Lcom/foobnix/pdf/info/widget/RecentBooksWidget;

    invoke-static {v1, v0}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->-$$Nest$fputisLoading(Lcom/foobnix/pdf/info/widget/RecentBooksWidget;Z)V

    return-void

    :catchall_0
    move-exception v1

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->this$0:Lcom/foobnix/pdf/info/widget/RecentBooksWidget;

    invoke-static {v2, v0}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->-$$Nest$fputisLoading(Lcom/foobnix/pdf/info/widget/RecentBooksWidget;Z)V

    .line 251
    throw v1
.end method
