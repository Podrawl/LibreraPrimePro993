.class Lcom/foobnix/pdf/info/view/DragingPopup$10;
.super Ljava/lang/Object;
.source "DragingPopup.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingPopup;->show(Ljava/lang/String;ZZ)Lcom/foobnix/pdf/info/view/DragingPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field h:I

.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

.field w:I

.field x:F

.field x2:F

.field y:F

.field y2:F


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingPopup;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 374
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 380
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->postAction()V

    .line 381
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$fgetpopupView(Lcom/foobnix/pdf/info/view/DragingPopup;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 382
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->x:F

    .line 383
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->y:F

    .line 384
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$fgetpopupView(Lcom/foobnix/pdf/info/view/DragingPopup;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->w:I

    .line 385
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$fgetpopupView(Lcom/foobnix/pdf/info/view/DragingPopup;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iput p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->h:I

    .line 386
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$fgetanchor(Lcom/foobnix/pdf/info/view/DragingPopup;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getX()F

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->x2:F

    .line 387
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$fgetanchor(Lcom/foobnix/pdf/info/view/DragingPopup;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getY()F

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->y2:F

    goto/16 :goto_0

    .line 388
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_3

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$fgetpopupView(Lcom/foobnix/pdf/info/view/DragingPopup;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 389
    iget p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->w:I

    int-to-float p1, p1

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->x:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    sub-float/2addr v1, v2

    add-float/2addr p1, v1

    float-to-int p1, p1

    .line 390
    invoke-static {}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$sfgetMIN_WH()I

    move-result v1

    if-le p1, v1, :cond_1

    .line 391
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-static {v1}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$fgetpopupView(Lcom/foobnix/pdf/info/view/DragingPopup;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 392
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$fgetanchor(Lcom/foobnix/pdf/info/view/DragingPopup;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iget v2, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->x2:F

    iget v3, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->x:F

    sub-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setX(F)V

    .line 395
    :cond_1
    iget p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->h:I

    int-to-float p1, p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->y:F

    sub-float/2addr p2, v1

    add-float/2addr p1, p2

    float-to-int p1, p1

    .line 396
    invoke-static {}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$sfgetMIN_WH()I

    move-result p2

    if-le p1, p2, :cond_2

    .line 397
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-static {p2}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$fgetpopupView(Lcom/foobnix/pdf/info/view/DragingPopup;)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 400
    :cond_2
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$fgetanchor(Lcom/foobnix/pdf/info/view/DragingPopup;)Landroid/widget/FrameLayout;

    move-result-object p1

    iget p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->y2:F

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setY(F)V

    .line 401
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$fgetpopupView(Lcom/foobnix/pdf/info/view/DragingPopup;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 403
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$fgetanchor(Lcom/foobnix/pdf/info/view/DragingPopup;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result p1

    invoke-static {p1}, Lcom/foobnix/android/utils/Dips;->pxToDp(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-static {p2}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$fgetanchor(Lcom/foobnix/pdf/info/view/DragingPopup;)Landroid/widget/FrameLayout;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result p2

    invoke-static {p2}, Lcom/foobnix/android/utils/Dips;->pxToDp(I)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Anchor WxH"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    .line 405
    :cond_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v0, :cond_4

    .line 406
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$10;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$msaveLayout(Lcom/foobnix/pdf/info/view/DragingPopup;)V

    :cond_4
    :goto_0
    return v0
.end method
