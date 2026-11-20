.class Lcom/foobnix/pdf/info/view/DragingDialogs$21$4;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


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

    .line 2365
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$4;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 0

    .line 2380
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$4;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object p3, p3, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPage()I

    move-result p3

    sub-int p3, p2, p3

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p1, p3}, [Ljava/lang/Object;

    move-result-object p1

    const-string p3, "onScroll"

    invoke-static {p3, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 p1, 0x3

    if-lt p2, p1, :cond_0

    .line 2381
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$4;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPage()I

    move-result p1

    sub-int/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    :cond_0
    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0

    const/4 p1, 0x2

    if-ne p2, p1, :cond_0

    .line 2368
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$4;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->grid:Landroid/widget/GridView;

    invoke-virtual {p1}, Landroid/widget/GridView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/IMG;->pauseRequests(Landroid/content/Context;)V

    goto :goto_0

    .line 2370
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$4;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->grid:Landroid/widget/GridView;

    invoke-virtual {p1}, Landroid/widget/GridView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/IMG;->resumeRequests(Landroid/content/Context;)V

    .line 2372
    :goto_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "onScrollStateChanged"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method
