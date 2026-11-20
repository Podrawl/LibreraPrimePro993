.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$24$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43$24;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$24;

.field final synthetic val$j:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$24;I)V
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

    .line 5477
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$24$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$24;

    iput p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$24$1;->val$j:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 5479
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget-object v0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->orientationIds:Ljava/util/List;

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$24$1;->val$j:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p1, Lcom/foobnix/model/AppState;->orientation:I

    .line 5480
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$24$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$24;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$24;->val$screenOrientation:Landroid/widget/TextView;

    sget-object v0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->orientationTexts:Ljava/util/List;

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$24$1;->val$j:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 5481
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$24$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$24;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$24;->val$screenOrientation:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 5482
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$24$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$24;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$24;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->doRotation(Landroid/app/Activity;)V

    const/4 p1, 0x0

    return p1
.end method
