.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$27$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Lcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43$27;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$27;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$27;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 5538
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$27$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$27;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChooseColor(III)V
    .locals 1

    .line 5543
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$27$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$27;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$27;->val$textDayColor:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5544
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$27$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$27;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$27;->val$textDayColor:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 5545
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$27$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$27;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$27;->val$onDayColorImage:Landroid/widget/ImageView;

    invoke-static {v0, p1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 5547
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p1, v0, Lcom/foobnix/model/AppState;->colorDayText:I

    .line 5548
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput p2, p1, Lcom/foobnix/model/AppState;->colorDayBg:I

    .line 5549
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput p3, p1, Lcom/foobnix/model/AppState;->colorDayForeground:I

    .line 5551
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearMemoryCache()V

    .line 5552
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearDiscCache()V

    .line 5554
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isUseBGImageDay:Z

    if-eqz p1, :cond_0

    .line 5555
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$27$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$27;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$27;->val$textDayColor:Landroid/widget/TextView;

    const/4 p2, 0x1

    invoke-static {p2}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBgImageDayDrawable(Z)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method
