.class Lcom/foobnix/pdf/info/view/DragingDialogs$14$2;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$14;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$14;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$14;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1415
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$14;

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

    .line 1417
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$14;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    long-to-int p2, p4

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onGoToPage(I)V

    return-void
.end method
