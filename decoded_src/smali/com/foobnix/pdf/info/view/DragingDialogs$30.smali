.class Lcom/foobnix/pdf/info/view/DragingDialogs$30;
.super Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogShowContent(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference<",
        "Lcom/foobnix/pdf/info/view/DragingPopup;",
        ">;"
    }
.end annotation


# instance fields
.field prev:I

.field final synthetic val$anchor:Landroid/widget/FrameLayout;

.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/FrameLayout;)V
    .locals 0

    .line 2934
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$30;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$30;->val$anchor:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;-><init>()V

    const/4 p1, -0x1

    .line 2935
    iput p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$30;->prev:I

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

    .line 2942
    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    .line 2952
    iget p2, p1, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I

    const/4 p4, -0x1

    if-eq p2, p4, :cond_3

    .line 2953
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$30;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result p2

    .line 2954
    iget p4, p1, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I

    const/4 p5, 0x1

    if-lt p4, p5, :cond_2

    iget p4, p1, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I

    if-le p4, p2, :cond_0

    goto :goto_0

    .line 2957
    :cond_0
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$30;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget p1, p1, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I

    invoke-virtual {p2, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onGoToPage(I)V

    .line 2960
    iget p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$30;->prev:I

    if-ne p3, p1, :cond_1

    .line 2961
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$30;->reference:Ljava/lang/Object;

    check-cast p1, Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->closeDialog()V

    .line 2963
    :cond_1
    iput p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$30;->prev:I

    return-void

    .line 2955
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$30;->val$anchor:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "no"

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_3
    return-void
.end method
