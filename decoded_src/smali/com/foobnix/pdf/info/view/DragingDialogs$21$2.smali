.class Lcom/foobnix/pdf/info/view/DragingDialogs$21$2;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$21;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$21;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2314
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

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

    .line 2316
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    add-int/lit8 p2, p3, 0x1

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onGoToPage(I)V

    .line 2317
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->grid:Landroid/widget/GridView;

    invoke-virtual {p1}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    check-cast p1, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;

    invoke-virtual {p1, p3}, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;->setCurrentPage(I)V

    .line 2318
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->grid:Landroid/widget/GridView;

    invoke-virtual {p1}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    check-cast p1, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;->notifyDataSetChanged()V

    return-void
.end method
