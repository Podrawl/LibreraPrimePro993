.class Lcom/foobnix/pdf/info/view/DragingDialogs$17$2;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$17;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$17;

.field final synthetic val$currentPage:I

.field final synthetic val$offsetY:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$17;ILjava/lang/Integer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1614
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$17;

    iput p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$2;->val$currentPage:I

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$2;->val$offsetY:Ljava/lang/Integer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1616
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$17;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$17;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$2;->val$currentPage:I

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onGoToPage(I)V

    .line 1617
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$17;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$17;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getLinkHistory()Ljava/util/LinkedList;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$2;->val$offsetY:Ljava/lang/Integer;

    invoke-virtual {p1, v0}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    .line 1618
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$17;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$17;->val$updateLinks:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 1619
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$17;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$17;->val$updateLinks:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
