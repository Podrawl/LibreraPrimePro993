.class Lcom/foobnix/pdf/search/activity/ImagePageFragment$5;
.super Lcom/bumptech/glide/request/target/CustomTarget;
.source "ImagePageFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/ImagePageFragment;->loadImageGlide()V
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

    .line 175
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$5;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-direct {p0}, Lcom/bumptech/glide/request/target/CustomTarget;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadCleared(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    return-void
.end method

.method public onResourceReady(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V
    .locals 1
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

    .line 178
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$5;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-static {p2}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->-$$Nest$fgettext(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)Landroid/widget/TextView;

    move-result-object p2

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz p1, :cond_0

    .line 179
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$5;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-static {p2}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->-$$Nest$fgetimage(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)Lcom/foobnix/pdf/search/activity/PageImaveView;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 180
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$5;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-static {p2}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->-$$Nest$fgetimage(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)Lcom/foobnix/pdf/search/activity/PageImaveView;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->addBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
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

    .line 175
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/search/activity/ImagePageFragment$5;->onResourceReady(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V

    return-void
.end method
