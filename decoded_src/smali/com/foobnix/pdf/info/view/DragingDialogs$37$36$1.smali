.class Lcom/foobnix/pdf/info/view/DragingDialogs$37$36$1;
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

    .line 4478
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$36$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$36;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 4480
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, 0x0

    iput v0, p1, Lcom/foobnix/model/AppState;->rotateViewPager:I

    .line 4481
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$36$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$36;->val$rotateViewPager:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->rotateViewPager:I

    if-nez v1, :cond_0

    .line 4482
    sget v1, Lcom/foobnix/pdf/info/R$string;->horizontal:I

    goto :goto_0

    .line 4483
    :cond_0
    sget v1, Lcom/foobnix/pdf/info/R$string;->vertical:I

    .line 4481
    :goto_0
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(I)V

    .line 4484
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$36$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$36;->val$rotateViewPager:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    return v0
.end method
