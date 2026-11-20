.class Lcom/foobnix/pdf/info/view/DragingDialogs$36$17$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$36$17;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$17;

.field final synthetic val$j:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36$17;I)V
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

    .line 3656
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$17$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$17;

    iput p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$17$1;->val$j:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 3

    .line 3658
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget-object v0, Lcom/foobnix/pdf/info/OutlineHelper;->CHAPTER_FORMATS:Ljava/util/List;

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$17$1;->val$j:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p1, Lcom/foobnix/model/AppState;->chapterFormat:I

    .line 3659
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$17$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$17;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$17;->val$chapterFormat:Landroid/widget/TextView;

    sget-object v0, Lcom/foobnix/pdf/info/OutlineHelper;->CHAPTER_STRINGS:Ljava/util/List;

    sget-object v1, Lcom/foobnix/pdf/info/OutlineHelper;->CHAPTER_FORMATS:Ljava/util/List;

    .line 3660
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->chapterFormat:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 3659
    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3661
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$17$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$17;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$17;->val$chapterFormat:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 3662
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$17$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$17;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$17;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 3663
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$17$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$17;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$17;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
