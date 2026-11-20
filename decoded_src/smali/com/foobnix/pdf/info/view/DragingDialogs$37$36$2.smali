.class Lcom/foobnix/pdf/info/view/DragingDialogs$37$36$2;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$37$36;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$36;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37$36;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 4490
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$36$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$36;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 4492
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/16 v0, 0x5a

    iput v0, p1, Lcom/foobnix/model/AppState;->rotateViewPager:I

    .line 4493
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$36$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$36;->val$rotateViewPager:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->rotateViewPager:I

    if-nez v0, :cond_0

    .line 4494
    sget v0, Lcom/foobnix/pdf/info/R$string;->horizontal:I

    goto :goto_0

    .line 4495
    :cond_0
    sget v0, Lcom/foobnix/pdf/info/R$string;->vertical:I

    .line 4493
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 4496
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$36$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$36;->val$rotateViewPager:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    const/4 p1, 0x0

    return p1
.end method
