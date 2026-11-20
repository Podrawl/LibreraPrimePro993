.class Lcom/foobnix/pdf/info/view/DragingDialogs$27;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogShowBookmarks(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$objects:Ljava/util/List;

.field final synthetic val$onRefeshUI:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2767
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$27;->val$objects:Ljava/util/List;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$27;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$27;->val$onRefeshUI:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 2771
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$27;->val$objects:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/foobnix/model/AppBookmark;

    .line 2772
    iget-boolean p2, p1, Lcom/foobnix/model/AppBookmark;->isF:Z

    if-eqz p2, :cond_0

    .line 2773
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$27;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p1, p2, Lcom/foobnix/pdf/info/wrapper/DocumentController;->floatingBookmark:Lcom/foobnix/model/AppBookmark;

    goto :goto_0

    .line 2775
    :cond_0
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$27;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    const/4 p3, 0x0

    iput-object p3, p2, Lcom/foobnix/pdf/info/wrapper/DocumentController;->floatingBookmark:Lcom/foobnix/model/AppBookmark;

    .line 2778
    :goto_0
    const-string p2, "onItem"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 2780
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$27;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/foobnix/model/AppBookmark;->getPage(I)I

    move-result p1

    .line 2782
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$27;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p2, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onGoToPage(I)V

    .line 2784
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$27;->val$onRefeshUI:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
