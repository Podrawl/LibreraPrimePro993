.class public Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;
.super Ljava/lang/Object;
.source "MultiTouchGestureDetector.java"

# interfaces
.implements Lorg/ebookdroid/common/touch/IGestureDetector;


# instance fields
.field private final listener:Lorg/ebookdroid/common/touch/IMultiTouchListener;

.field private multiCenter:Landroid/graphics/PointF;

.field private multiEventCatched:Z

.field private twoFingerDistance:F

.field private twoFingerMove:Z

.field private twoFingerPress:Z


# direct methods
.method public constructor <init>(Lorg/ebookdroid/common/touch/IMultiTouchListener;)V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput-boolean v0, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerPress:Z

    .line 15
    iput-boolean v0, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerMove:Z

    .line 18
    iput-object p1, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->listener:Lorg/ebookdroid/common/touch/IMultiTouchListener;

    return-void
.end method

.method private calculateCenter(Landroid/view/MotionEvent;)Landroid/graphics/PointF;
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v1

    move v1, v0

    .line 106
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 107
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    add-float/2addr v0, v3

    .line 108
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    add-float/2addr v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 110
    :cond_0
    new-instance v2, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v0, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v1, p1

    invoke-direct {v2, v0, v1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v2
.end method

.method private calculateCenterEvent(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;
    .locals 2

    .line 114
    invoke-direct {p0, p1}, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->calculateCenter(Landroid/view/MotionEvent;)Landroid/graphics/PointF;

    move-result-object v0

    .line 115
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    .line 116
    iget v1, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, v1, v0}, Landroid/view/MotionEvent;->setLocation(FF)V

    return-object p1
.end method

.method private distance(Landroid/graphics/PointF;Landroid/graphics/PointF;)F
    .locals 3

    .line 101
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget v1, p2, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    iget v1, p1, Landroid/graphics/PointF;->x:F

    iget v2, p2, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, v2

    mul-float/2addr v0, v1

    iget v1, p1, Landroid/graphics/PointF;->y:F

    iget v2, p2, Landroid/graphics/PointF;->y:F

    sub-float/2addr v1, v2

    iget p1, p1, Landroid/graphics/PointF;->y:F

    iget p2, p2, Landroid/graphics/PointF;->y:F

    sub-float/2addr p1, p2

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    float-to-double p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method

.method private getTwoFingerDistance(Landroid/view/MotionEvent;)F
    .locals 4

    const/4 v0, 0x0

    .line 122
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    const/4 v2, 0x1

    .line 123
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    .line 124
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    .line 125
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sub-float/2addr v1, v3

    mul-float/2addr v1, v1

    sub-float/2addr v0, p1

    mul-float/2addr v0, v0

    add-float/2addr v1, v0

    float-to-double v0, v1

    .line 126
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method


# virtual methods
.method public enabled()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 28
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x5

    and-int/2addr v0, v1

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v0, v1, :cond_1

    .line 30
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-lt v0, v3, :cond_0

    .line 31
    invoke-direct {p0, p1}, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->getTwoFingerDistance(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerDistance:F

    .line 32
    iput-boolean v4, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerPress:Z

    .line 33
    iput-boolean v5, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerMove:Z

    goto :goto_0

    .line 35
    :cond_0
    iput-boolean v5, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerPress:Z

    .line 36
    iput-boolean v5, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerMove:Z

    .line 37
    iput v2, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerDistance:F

    .line 40
    :goto_0
    invoke-direct {p0, p1}, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->calculateCenter(Landroid/view/MotionEvent;)Landroid/graphics/PointF;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->multiCenter:Landroid/graphics/PointF;

    .line 42
    iput-boolean v4, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->multiEventCatched:Z

    return v5

    .line 46
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v3, :cond_5

    .line 48
    iget-boolean v0, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerPress:Z

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-lt v0, v3, :cond_4

    .line 49
    invoke-direct {p0, p1}, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->calculateCenter(Landroid/view/MotionEvent;)Landroid/graphics/PointF;

    move-result-object v0

    .line 51
    iget-object v1, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->multiCenter:Landroid/graphics/PointF;

    invoke-direct {p0, v0, v1}, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->distance(Landroid/graphics/PointF;Landroid/graphics/PointF;)F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_2

    iget-boolean v0, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerMove:Z

    if-eqz v0, :cond_3

    .line 52
    :cond_2
    invoke-direct {p0, p1}, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->getTwoFingerDistance(Landroid/view/MotionEvent;)F

    move-result v0

    .line 53
    iget-object v1, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->listener:Lorg/ebookdroid/common/touch/IMultiTouchListener;

    invoke-direct {p0, p1}, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->calculateCenterEvent(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    iget v2, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerDistance:F

    invoke-interface {v1, p1, v2, v0}, Lorg/ebookdroid/common/touch/IMultiTouchListener;->onTwoFingerPinch(Landroid/view/MotionEvent;FF)V

    .line 54
    iput v0, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerDistance:F

    .line 55
    iput-boolean v4, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerMove:Z

    .line 57
    :cond_3
    iput-boolean v4, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->multiEventCatched:Z

    :cond_4
    return v5

    .line 62
    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x6

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_8

    .line 64
    iget-boolean v0, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerPress:Z

    if-eqz v0, :cond_7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-lt v0, v3, :cond_7

    .line 65
    iget-boolean v0, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerMove:Z

    if-eqz v0, :cond_6

    .line 66
    iget-object v0, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->listener:Lorg/ebookdroid/common/touch/IMultiTouchListener;

    invoke-direct {p0, p1}, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->calculateCenterEvent(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/ebookdroid/common/touch/IMultiTouchListener;->onTwoFingerPinchEnd(Landroid/view/MotionEvent;)V

    .line 67
    iput v2, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerDistance:F

    .line 68
    iput-boolean v5, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerMove:Z

    goto :goto_1

    .line 70
    :cond_6
    iget-object v0, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->listener:Lorg/ebookdroid/common/touch/IMultiTouchListener;

    invoke-direct {p0, p1}, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->calculateCenterEvent(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/ebookdroid/common/touch/IMultiTouchListener;->onTwoFingerTap(Landroid/view/MotionEvent;)V

    .line 72
    :goto_1
    iput-boolean v5, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerPress:Z

    .line 73
    iput-boolean v4, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->multiEventCatched:Z

    .line 75
    :cond_7
    iput-boolean v5, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerPress:Z

    .line 76
    iput-boolean v5, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerMove:Z

    .line 77
    iput v2, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerDistance:F

    return v5

    .line 81
    :cond_8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v4, :cond_b

    iget-boolean v0, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->multiEventCatched:Z

    if-eqz v0, :cond_b

    .line 83
    iget-boolean v0, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerPress:Z

    if-eqz v0, :cond_a

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ge v0, v3, :cond_a

    .line 84
    iget-boolean v0, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerMove:Z

    if-eqz v0, :cond_9

    .line 85
    iget-object v0, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->listener:Lorg/ebookdroid/common/touch/IMultiTouchListener;

    invoke-direct {p0, p1}, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->calculateCenterEvent(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/ebookdroid/common/touch/IMultiTouchListener;->onTwoFingerPinchEnd(Landroid/view/MotionEvent;)V

    goto :goto_2

    .line 87
    :cond_9
    iget-object v0, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->listener:Lorg/ebookdroid/common/touch/IMultiTouchListener;

    invoke-direct {p0, p1}, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->calculateCenterEvent(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/ebookdroid/common/touch/IMultiTouchListener;->onTwoFingerTap(Landroid/view/MotionEvent;)V

    .line 90
    :cond_a
    :goto_2
    iput-boolean v5, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->multiEventCatched:Z

    .line 91
    iput-boolean v5, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerPress:Z

    .line 92
    iput-boolean v5, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerMove:Z

    .line 93
    iput v2, p0, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;->twoFingerDistance:F

    :cond_b
    return v5
.end method
