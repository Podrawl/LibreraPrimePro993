.class Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;
.super Ljava/lang/Object;
.source "ImagePageFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/ImagePageFragment;->loadImageGlide21()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 108
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 111
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->submit:Ljava/util/concurrent/Future;

    invoke-interface {v0}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 112
    const-string v0, "loadImageGlide-isCancelled 1"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 115
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/sys/ImageExtractor;->getInstance(Landroid/content/Context;)Lcom/foobnix/sys/ImageExtractor;

    move-result-object v0

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-virtual {v2}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/foobnix/sys/ImageExtractor;->proccessOtherPage(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 117
    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->submit:Ljava/util/concurrent/Future;

    invoke-interface {v2}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 118
    const-string v0, "loadImageGlide-isCancelled 2"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 122
    :cond_1
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3$1;

    invoke-direct {v2, p0, v0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3$1;-><init>(Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
