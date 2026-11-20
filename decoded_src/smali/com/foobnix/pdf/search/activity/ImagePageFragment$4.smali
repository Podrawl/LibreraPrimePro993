.class Lcom/foobnix/pdf/search/activity/ImagePageFragment$4;
.super Ljava/lang/Object;
.source "ImagePageFragment.java"

# interfaces
.implements Landroidx/loader/app/LoaderManager$LoaderCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/ImagePageFragment;->loadImageGlide2()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/loader/app/LoaderManager$LoaderCallbacks<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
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

    .line 138
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$4;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateLoader(ILandroid/os/Bundle;)Landroidx/loader/content/Loader;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/os/Bundle;",
            ")",
            "Landroidx/loader/content/Loader<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 142
    new-instance p1, Lcom/foobnix/pdf/search/activity/ImagePageFragment$4$1;

    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$4;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-virtual {p2}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lcom/foobnix/pdf/search/activity/ImagePageFragment$4$1;-><init>(Lcom/foobnix/pdf/search/activity/ImagePageFragment$4;Landroid/content/Context;)V

    return-object p1
.end method

.method public onLoadFinished(Landroidx/loader/content/Loader;Landroid/graphics/Bitmap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/loader/content/Loader<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Landroid/graphics/Bitmap;",
            ")V"
        }
    .end annotation

    const/4 p1, 0x0

    .line 155
    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "loadImageGlide-onLoadFinished"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 157
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$4;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-static {p1}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->-$$Nest$fgettext(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz p2, :cond_0

    .line 158
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$4;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-static {p1}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->-$$Nest$fgetimage(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)Lcom/foobnix/pdf/search/activity/PageImaveView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 159
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$4;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-static {p1}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->-$$Nest$fgetimage(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)Lcom/foobnix/pdf/search/activity/PageImaveView;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/search/activity/PageImaveView;->addBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onLoadFinished(Landroidx/loader/content/Loader;Ljava/lang/Object;)V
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

    .line 138
    check-cast p2, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/search/activity/ImagePageFragment$4;->onLoadFinished(Landroidx/loader/content/Loader;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public onLoaderReset(Landroidx/loader/content/Loader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/loader/content/Loader<",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    const/4 p1, 0x0

    .line 165
    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "loadImageGlide-onLoaderReset"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method
