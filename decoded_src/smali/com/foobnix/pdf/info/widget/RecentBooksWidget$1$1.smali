.class Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1$1;
.super Lcom/bumptech/glide/request/target/CustomTarget;
.source "RecentBooksWidget.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bumptech/glide/request/target/CustomTarget<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;

.field final synthetic val$fileMeta:Lcom/foobnix/dao2/FileMeta;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;Lcom/foobnix/dao2/FileMeta;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 202
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1$1;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    invoke-direct {p0}, Lcom/bumptech/glide/request/target/CustomTarget;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadCleared(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    return-void
.end method

.method public onResourceReady(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Lcom/bumptech/glide/request/transition/Transition<",
            "-",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    const/4 p2, 0x0

    .line 208
    :try_start_0
    new-instance v0, Landroid/widget/RemoteViews;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;

    iget-object v1, v1, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->this$0:Lcom/foobnix/pdf/info/widget/RecentBooksWidget;

    invoke-static {v1}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->-$$Nest$fgetcontext(Lcom/foobnix/pdf/info/widget/RecentBooksWidget;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$layout;->widget_list_image:I

    invoke-direct {v0, v1, v2}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 209
    sget v1, Lcom/foobnix/pdf/info/R$id;->imageView1:I

    invoke-virtual {v0, v1, p1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    .line 211
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1$1;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v3}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {p1, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 213
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    const-class v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    goto :goto_0

    :cond_0
    const-class v1, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    .line 215
    :goto_0
    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;

    iget-object v2, v2, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->this$0:Lcom/foobnix/pdf/info/widget/RecentBooksWidget;

    invoke-static {v2}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->-$$Nest$fgetcontext(Lcom/foobnix/pdf/info/widget/RecentBooksWidget;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 217
    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;

    iget-object v1, v1, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->this$0:Lcom/foobnix/pdf/info/widget/RecentBooksWidget;

    invoke-static {v1}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget;->-$$Nest$fgetcontext(Lcom/foobnix/pdf/info/widget/RecentBooksWidget;)Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x4000000

    invoke-static {v1, p2, p1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 218
    sget v1, Lcom/foobnix/pdf/info/R$id;->imageView1:I

    invoke-virtual {v0, v1, p1}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 221
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt p1, v1, :cond_1

    .line 222
    sget p1, Lcom/foobnix/pdf/info/R$id;->imageView1:I

    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->getImageSize()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, p1, v1, p2}, Landroid/widget/RemoteViews;->setViewLayoutHeight(IFI)V

    .line 226
    :cond_1
    sget v1, Lcom/foobnix/pdf/info/R$id;->imageView1:I

    sget v2, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v3, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v4, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_2:I

    invoke-virtual/range {v0 .. v5}, Landroid/widget/RemoteViews;->setViewPadding(IIIII)V

    .line 228
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->val$remoteViews:Landroid/widget/RemoteViews;

    sget v1, Lcom/foobnix/pdf/info/R$id;->linearLayout:I

    invoke-virtual {p1, v1, v0}, Landroid/widget/RemoteViews;->addView(ILandroid/widget/RemoteViews;)V

    .line 231
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->val$appWidgetManager:Landroid/appwidget/AppWidgetManager;

    if-eqz p1, :cond_2

    .line 232
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->val$appWidgetManager:Landroid/appwidget/AppWidgetManager;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;

    iget v0, v0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->val$appWidgetId:I

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;

    iget-object v1, v1, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1;->val$remoteViews:Landroid/widget/RemoteViews;

    invoke-virtual {p1, v0, v1}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-void

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 237
    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic onResourceReady(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 202
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/widget/RecentBooksWidget$1$1;->onResourceReady(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V

    return-void
.end method
