.class Lcom/foobnix/pdf/info/view/DragingDialogs$23$1$4;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;->getView(ILandroid/view/View;Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;

.field final synthetic val$spinner:Landroid/widget/Spinner;

.field final synthetic val$values:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;Landroid/widget/Spinner;Ljava/util/List;)V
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

    .line 2591
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1$4;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1$4;->val$spinner:Landroid/widget/Spinner;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1$4;->val$values:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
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

    .line 2594
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1$4;->val$spinner:Landroid/widget/Spinner;

    invoke-virtual {p1, p3}, Landroid/widget/Spinner;->setSelection(I)V

    .line 2595
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1$4;->val$values:Ljava/util/List;

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iput p2, p1, Lcom/foobnix/model/AppState;->editAlphaColor:I

    .line 2596
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->editAlphaColor:I

    .line 2597
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget-object p2, p2, Lcom/foobnix/model/AppState;->annotationDrawColor:Ljava/lang/String;

    .line 2596
    invoke-static {p1, p2}, Lcom/foobnix/pdf/info/IMG;->alphaColor(ILjava/lang/String;)I

    move-result p1

    .line 2598
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1$4;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;

    iget-object p2, p2, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$23;

    iget-object p2, p2, Lcom/foobnix/pdf/info/view/DragingDialogs$23;->val$drawView:Lcom/foobnix/pdf/info/view/DrawView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p3

    iget p3, p3, Lcom/foobnix/model/AppState;->editLineWidth:F

    invoke-virtual {p2, p1, p3}, Lcom/foobnix/pdf/info/view/DrawView;->setColor(IF)V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
