.class public Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;
.super Ljava/lang/Object;
.source "DraggbleTouchListener.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field private anchor:Landroid/view/View;

.field private heigh:I

.field initLatout:Landroid/graphics/PointF;

.field initPoint:Landroid/graphics/PointF;

.field private onClickListener:Landroid/view/View$OnClickListener;

.field private onEventDetected:Ljava/lang/Runnable;

.field onMove:Ljava/lang/Runnable;

.field onMoveFinish:Ljava/lang/Runnable;

.field private popup:Lcom/foobnix/pdf/info/view/DragingPopup;

.field private root:Landroid/view/View;

.field private sHeigh:I

.field private sWidth:I

.field time:J

.field time1:J

.field private width:I


# direct methods
.method public constructor <init>(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->initLatout:Landroid/graphics/PointF;

    .line 16
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->initPoint:Landroid/graphics/PointF;

    .line 40
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->anchor:Landroid/view/View;

    .line 41
    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->root:Landroid/view/View;

    .line 42
    invoke-virtual {p1, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public constructor <init>(Landroid/view/View;Lcom/foobnix/pdf/info/view/DragingPopup;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->initLatout:Landroid/graphics/PointF;

    .line 16
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->initPoint:Landroid/graphics/PointF;

    .line 34
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->anchor:Landroid/view/View;

    .line 35
    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->popup:Lcom/foobnix/pdf/info/view/DragingPopup;

    .line 36
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->root:Landroid/view/View;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;Lcom/foobnix/pdf/info/view/DragingPopup;Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->initLatout:Landroid/graphics/PointF;

    .line 16
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->initPoint:Landroid/graphics/PointF;

    .line 27
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->anchor:Landroid/view/View;

    .line 28
    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->popup:Lcom/foobnix/pdf/info/view/DragingPopup;

    .line 29
    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->onClickListener:Landroid/view/View$OnClickListener;

    .line 30
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->root:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public getOnEventDetected()Ljava/lang/Runnable;
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->onEventDetected:Ljava/lang/Runnable;

    return-object v0
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 51
    const-string p1, "DraggbleTouchListener"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 52
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->onEventDetected:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 53
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 55
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->anchor:Landroid/view/View;

    const/4 v0, 0x0

    if-eqz p1, :cond_e

    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->root:Landroid/view/View;

    if-nez p1, :cond_1

    goto/16 :goto_1

    .line 59
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_3

    .line 60
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->anchor:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->width:I

    .line 61
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->anchor:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->heigh:I

    .line 63
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->root:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->sWidth:I

    .line 64
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->root:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->sHeigh:I

    .line 66
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->initLatout:Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->anchor:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getX()F

    move-result v1

    iput v1, p1, Landroid/graphics/PointF;->x:F

    .line 67
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->initLatout:Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->anchor:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getY()F

    move-result v1

    iput v1, p1, Landroid/graphics/PointF;->y:F

    .line 69
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->initPoint:Landroid/graphics/PointF;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iput v1, p1, Landroid/graphics/PointF;->x:F

    .line 70
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->initPoint:Landroid/graphics/PointF;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iput v1, p1, Landroid/graphics/PointF;->y:F

    .line 72
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->time:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0xfa

    cmp-long p1, v1, v3

    if-gez p1, :cond_2

    .line 73
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->popup:Lcom/foobnix/pdf/info/view/DragingPopup;

    if-eqz p1, :cond_2

    .line 74
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->initState()V

    .line 78
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->time:J

    .line 82
    :cond_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_a

    .line 83
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->initPoint:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    sub-float/2addr p1, v1

    .line 84
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->initPoint:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    sub-float/2addr v1, v2

    .line 85
    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->initLatout:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    add-float/2addr v2, p1

    const/4 p1, 0x0

    cmpg-float v3, v2, p1

    if-gez v3, :cond_4

    move v2, p1

    .line 90
    :cond_4
    iget v3, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->sWidth:I

    iget v4, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->width:I

    sub-int v5, v3, v4

    int-to-float v5, v5

    cmpl-float v5, v2, v5

    if-lez v5, :cond_5

    sub-int/2addr v3, v4

    int-to-float v2, v3

    .line 94
    :cond_5
    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->initLatout:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    add-float/2addr v3, v1

    cmpg-float v1, v3, p1

    if-gez v1, :cond_6

    goto :goto_0

    :cond_6
    move p1, v3

    .line 98
    :goto_0
    iget v1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->sHeigh:I

    iget v3, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->heigh:I

    sub-int v4, v1, v3

    int-to-float v4, v4

    cmpl-float v4, p1, v4

    if-lez v4, :cond_7

    sub-int/2addr v1, v3

    int-to-float p1, v1

    .line 102
    :cond_7
    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->anchor:Landroid/view/View;

    invoke-static {v1, v2, p1}, Lcom/foobnix/pdf/info/view/AnchorHelper;->setXY(Landroid/view/View;FF)V

    .line 104
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->popup:Lcom/foobnix/pdf/info/view/DragingPopup;

    if-eqz p1, :cond_9

    .line 105
    iget p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->heigh:I

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v1

    sget v2, Lcom/foobnix/android/utils/Dips;->DP_25:I

    sub-int/2addr v1, v2

    if-le p1, v1, :cond_8

    .line 106
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->popup:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v1

    sget v2, Lcom/foobnix/android/utils/Dips;->DP_25:I

    sub-int/2addr v1, v2

    iput v1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 107
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->popup:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 110
    :cond_8
    iget p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->width:I

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v1

    sget v2, Lcom/foobnix/android/utils/Dips;->DP_25:I

    sub-int/2addr v1, v2

    if-le p1, v1, :cond_9

    .line 111
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->popup:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v1

    sget v2, Lcom/foobnix/android/utils/Dips;->DP_25:I

    sub-int/2addr v1, v2

    iput v1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 112
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->popup:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 116
    :cond_9
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->onMove:Ljava/lang/Runnable;

    if-eqz p1, :cond_a

    .line 117
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->time1:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0xc8

    cmp-long p1, v1, v3

    if-lez p1, :cond_a

    .line 119
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->time1:J

    .line 120
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->onMove:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 125
    :cond_a
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_d

    .line 126
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->initPoint:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    sub-float/2addr p1, v2

    .line 127
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->initPoint:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    sub-float/2addr p2, v2

    .line 128
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    add-float/2addr p1, p2

    const/16 p2, 0xa

    invoke-static {p2}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result p2

    int-to-float p2, p2

    cmpg-float p1, p1, p2

    if-gez p1, :cond_b

    move v0, v1

    .line 129
    :cond_b
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->onClickListener:Landroid/view/View$OnClickListener;

    if-eqz p1, :cond_c

    if-eqz v0, :cond_c

    .line 130
    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->anchor:Landroid/view/View;

    invoke-interface {p1, p2}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 132
    :cond_c
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->onMoveFinish:Ljava/lang/Runnable;

    if-eqz p1, :cond_d

    .line 133
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_d
    return v1

    .line 56
    :cond_e
    :goto_1
    const-string p1, "anchor or root is null"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return v0
.end method

.method public setOnEventDetected(Ljava/lang/Runnable;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->onEventDetected:Ljava/lang/Runnable;

    return-void
.end method

.method public setOnMove(Ljava/lang/Runnable;)V
    .locals 0

    .line 147
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->onMove:Ljava/lang/Runnable;

    return-void
.end method

.method public setOnMoveFinish(Ljava/lang/Runnable;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->onMoveFinish:Ljava/lang/Runnable;

    return-void
.end method
