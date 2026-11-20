.class Lcom/foobnix/pdf/info/view/DragingDialogs$37$32$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;

.field final synthetic val$j:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;I)V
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

    .line 4378
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;

    iput p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32$1;->val$j:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 3

    .line 4380
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;->val$doubleTapIDS:Ljava/util/List;

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32$1;->val$j:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p1, Lcom/foobnix/model/AppState;->doubleClickAction1:I

    .line 4381
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;->val$doubleClickAction1:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;->val$doubleTapNames:Ljava/util/List;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;->val$doubleTapIDS:Ljava/util/List;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->doubleClickAction1:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4382
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;->val$doubleClickAction1:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    const/4 p1, 0x0

    return p1
.end method
