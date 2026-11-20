.class Lcom/foobnix/pdf/info/view/DragingDialogs$36$15$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;

.field final synthetic val$j:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;I)V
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

    .line 3576
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;

    iput p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15$1;->val$j:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 4

    .line 3578
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;->val$modeIds:Ljava/util/List;

    iget v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15$1;->val$j:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/foobnix/model/AppState;->statusBarPosition:I

    .line 3579
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;->val$statusBarPosition:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;->val$modeStrings:Ljava/util/List;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;->val$modeIds:Ljava/util/List;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->statusBarPosition:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3580
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;->val$statusBarPosition:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 3582
    invoke-interface {p1}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v1, Lcom/foobnix/pdf/info/R$string;->top:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 3583
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isShowPanelBookNameBookMode:Z

    .line 3584
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;->val$isShowPanelBookName:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3585
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;->val$isShowPanelBookName:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setEnabled(Z)V

    goto :goto_0

    .line 3587
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;->val$isShowPanelBookName:Landroid/widget/CheckBox;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 3590
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 3591
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_1
    return v0
.end method
