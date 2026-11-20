.class Lcom/foobnix/pdf/info/view/DragingDialogs$36$16$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;

.field final synthetic val$j:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;I)V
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

    .line 3626
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;

    iput p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16$1;->val$j:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 3

    .line 3628
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;->val$modeIds:Ljava/util/List;

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16$1;->val$j:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p1, Lcom/foobnix/model/AppState;->pageNumberFormat:I

    .line 3629
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;->val$pageNumberFormat:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;->val$modeStrings:Ljava/util/List;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;->val$modeIds:Ljava/util/List;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->pageNumberFormat:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3630
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;->val$pageNumberFormat:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 3631
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 3632
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
