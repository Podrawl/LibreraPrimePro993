.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$6;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

.field final synthetic val$bookCut:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/ImageView;)V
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

    .line 5205
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$6;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$6;->val$bookCut:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 5207
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$6;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->closeDialog()V

    .line 5208
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$6;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$anchor:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$6;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$6;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$updateUIRefresh:Ljava/lang/Runnable;

    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$43$6$1;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$6$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$6;)V

    invoke-static {p1, v0, v1, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogSlice(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Lcom/foobnix/android/utils/ResultResponse;)V

    return-void
.end method
