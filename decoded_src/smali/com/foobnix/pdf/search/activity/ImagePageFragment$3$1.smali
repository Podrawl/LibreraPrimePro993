.class Lcom/foobnix/pdf/search/activity/ImagePageFragment$3$1;
.super Ljava/lang/Object;
.source "ImagePageFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;

.field final synthetic val$bitmap:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;Landroid/graphics/Bitmap;)V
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 122
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3$1;->this$1:Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3$1;->val$bitmap:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 125
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3$1;->this$1:Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-static {v0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->-$$Nest$fgettext(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 126
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3$1;->val$bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3$1;->this$1:Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-static {v0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->-$$Nest$fgetimage(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)Lcom/foobnix/pdf/search/activity/PageImaveView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 127
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3$1;->this$1:Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-static {v0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->-$$Nest$fgetimage(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)Lcom/foobnix/pdf/search/activity/PageImaveView;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3$1;->val$bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->addBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method
