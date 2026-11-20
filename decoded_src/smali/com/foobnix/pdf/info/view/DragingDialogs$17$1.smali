.class Lcom/foobnix/pdf/info/view/DragingDialogs$17$1;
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

.field final synthetic val$offsetY:Ljava/lang/Integer;

.field final synthetic val$page:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$17;Ljava/lang/Integer;I)V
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

    .line 1601
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$17;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$1;->val$offsetY:Ljava/lang/Integer;

    iput p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$1;->val$page:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1604
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$17;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$17;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getLinkHistory()Ljava/util/LinkedList;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$1;->val$offsetY:Ljava/lang/Integer;

    invoke-virtual {p1, v0}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1605
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$17;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$17;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getLinkHistory()Ljava/util/LinkedList;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$1;->val$offsetY:Ljava/lang/Integer;

    invoke-virtual {p1, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 1607
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$17;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$17;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$1;->val$page:I

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onGoToPage(I)V

    .line 1608
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$17;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$17;->val$updateLinks:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 1609
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$17;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$17;->val$updateLinks:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method
