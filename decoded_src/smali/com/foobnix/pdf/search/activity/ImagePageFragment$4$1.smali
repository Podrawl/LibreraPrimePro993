.class Lcom/foobnix/pdf/search/activity/ImagePageFragment$4$1;
.super Landroidx/loader/content/AsyncTaskLoader;
.source "ImagePageFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/ImagePageFragment$4;->onCreateLoader(ILandroid/os/Bundle;)Landroidx/loader/content/Loader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/loader/content/AsyncTaskLoader<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/search/activity/ImagePageFragment$4;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/ImagePageFragment$4;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 142
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$4$1;->this$1:Lcom/foobnix/pdf/search/activity/ImagePageFragment$4;

    invoke-direct {p0, p2}, Landroidx/loader/content/AsyncTaskLoader;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public loadInBackground()Landroid/graphics/Bitmap;
    .locals 2

    .line 147
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment$4$1;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/sys/ImageExtractor;->getInstance(Landroid/content/Context;)Lcom/foobnix/sys/ImageExtractor;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$4$1;->this$1:Lcom/foobnix/pdf/search/activity/ImagePageFragment$4;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/ImagePageFragment$4;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/sys/ImageExtractor;->proccessOtherPage(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic loadInBackground()Ljava/lang/Object;
    .locals 1

    .line 142
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment$4$1;->loadInBackground()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method
