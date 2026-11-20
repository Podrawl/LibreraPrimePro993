.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$28$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Lcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 5574
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$28$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChooseColor(III)V
    .locals 1

    .line 5579
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$28$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;->val$textNigthColor:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5580
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$28$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;->val$textNigthColor:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 5581
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$28$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;->val$onNigthColorImage:Landroid/widget/ImageView;

    invoke-static {v0, p1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 5583
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p1, v0, Lcom/foobnix/model/AppState;->colorNigthText:I

    .line 5584
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput p2, p1, Lcom/foobnix/model/AppState;->colorNigthBg:I

    .line 5585
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput p3, p1, Lcom/foobnix/model/AppState;->colorNigthForeground:I

    .line 5587
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isUseBGImageNight:Z

    if-eqz p1, :cond_0

    .line 5588
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$28$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;->val$textNigthColor:Landroid/widget/TextView;

    const/4 p2, 0x1

    invoke-static {p2}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBgImageNightDrawable(Z)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method
