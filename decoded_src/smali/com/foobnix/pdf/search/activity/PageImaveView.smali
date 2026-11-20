.class public Lcom/foobnix/pdf/search/activity/PageImaveView;
.super Landroid/view/View;
.source "PageImaveView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;
    }
.end annotation


# static fields
.field public static MIN:I

.field static volatile isFirstZoomInOut:Z

.field static volatile prevLock:Z

.field static rect:Landroid/graphics/Paint;


# instance fields
.field brightnessHelper:Lcom/foobnix/pdf/info/view/BrightnessHelper;

.field clickUtils:Lcom/foobnix/sys/ClickUtils;

.field cx:F

.field cy:F

.field distance:F

.field dp1:I

.field drawableHeight:I

.field drawableWidth:I

.field gestureDetector:Landroid/view/GestureDetector;

.field private handler:Landroid/os/Handler;

.field private imageDrawable:Landroid/graphics/drawable/BitmapDrawable;

.field imageGestureListener:Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;

.field private isIgronerClick:Z

.field private isLognPress:Z

.field private isMoveNextPrev:I

.field private isReadyForMove:Z

.field private pageNumber:I

.field paintWrods:Landroid/graphics/Paint;

.field scroller:Landroid/widget/Scroller;

.field scrolling:Ljava/lang/Runnable;

.field x:F

.field xInit:F

.field y:F

.field yInit:F


# direct methods
.method static bridge synthetic -$$Nest$fgethandler(Lcom/foobnix/pdf/search/activity/PageImaveView;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetisIgronerClick(Lcom/foobnix/pdf/search/activity/PageImaveView;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->isIgronerClick:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetisLognPress(Lcom/foobnix/pdf/search/activity/PageImaveView;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->isLognPress:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetisMoveNextPrev(Lcom/foobnix/pdf/search/activity/PageImaveView;)I
    .locals 0

    iget p0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->isMoveNextPrev:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetisReadyForMove(Lcom/foobnix/pdf/search/activity/PageImaveView;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->isReadyForMove:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpageNumber(Lcom/foobnix/pdf/search/activity/PageImaveView;)I
    .locals 0

    iget p0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputisIgronerClick(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->isIgronerClick:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputisLognPress(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->isLognPress:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputisMoveNextPrev(Lcom/foobnix/pdf/search/activity/PageImaveView;I)V
    .locals 0

    iput p1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->isMoveNextPrev:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputisReadyForMove(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->isReadyForMove:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mcenterX(Lcom/foobnix/pdf/search/activity/PageImaveView;Landroid/view/MotionEvent;)F
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->centerX(Landroid/view/MotionEvent;)F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcenterY(Lcom/foobnix/pdf/search/activity/PageImaveView;Landroid/view/MotionEvent;)F
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->centerY(Landroid/view/MotionEvent;)F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mdiscance(Lcom/foobnix/pdf/search/activity/PageImaveView;Landroid/view/MotionEvent;)F
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->discance(Landroid/view/MotionEvent;)F

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0xf

    .line 57
    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    sput v0, Lcom/foobnix/pdf/search/activity/PageImaveView;->MIN:I

    const/4 v0, 0x1

    .line 58
    sput-boolean v0, Lcom/foobnix/pdf/search/activity/PageImaveView;->isFirstZoomInOut:Z

    const/4 v1, 0x0

    .line 59
    sput-boolean v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->prevLock:Z

    .line 60
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->rect:Landroid/graphics/Paint;

    const v2, -0xbbbbbc

    .line 63
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 64
    sget-object v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->rect:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 65
    sget-object v0, Lcom/foobnix/pdf/search/activity/PageImaveView;->rect:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 112
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 73
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->paintWrods:Landroid/graphics/Paint;

    const/4 p2, 0x0

    .line 74
    iput p2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->distance:F

    const/4 p2, 0x1

    .line 77
    invoke-static {p2}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    iput v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->dp1:I

    .line 80
    new-instance v0, Lcom/foobnix/pdf/search/activity/PageImaveView$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/search/activity/PageImaveView$1;-><init>(Lcom/foobnix/pdf/search/activity/PageImaveView;)V

    iput-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->scrolling:Ljava/lang/Runnable;

    const/4 v0, 0x0

    .line 105
    iput-boolean v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->isReadyForMove:Z

    .line 106
    iput-boolean v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->isLognPress:Z

    .line 107
    iput-boolean v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->isIgronerClick:Z

    .line 108
    iput v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->isMoveNextPrev:I

    .line 114
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->handler:Landroid/os/Handler;

    .line 115
    new-instance v1, Landroid/widget/Scroller;

    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-direct {v1, v2, v3}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object v1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->scroller:Landroid/widget/Scroller;

    .line 116
    new-instance v1, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;-><init>(Lcom/foobnix/pdf/search/activity/PageImaveView;)V

    iput-object v1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageGestureListener:Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;

    .line 117
    new-instance v1, Landroid/view/GestureDetector;

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageGestureListener:Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;

    invoke-direct {v1, p1, v2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->gestureDetector:Landroid/view/GestureDetector;

    .line 119
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->paintWrods:Landroid/graphics/Paint;

    invoke-static {p2}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 120
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->paintWrods:Landroid/graphics/Paint;

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 122
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p2

    invoke-virtual {p2, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 123
    new-instance p2, Lcom/foobnix/sys/ClickUtils;

    invoke-direct {p2}, Lcom/foobnix/sys/ClickUtils;-><init>()V

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->clickUtils:Lcom/foobnix/sys/ClickUtils;

    .line 124
    new-instance p2, Lcom/foobnix/pdf/info/view/BrightnessHelper;

    invoke-direct {p2, p1}, Lcom/foobnix/pdf/info/view/BrightnessHelper;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->brightnessHelper:Lcom/foobnix/pdf/info/view/BrightnessHelper;

    .line 125
    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->setSaveEnabled(Z)V

    return-void
.end method

.method private centerX(Landroid/view/MotionEvent;)F
    .locals 2

    .line 479
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    add-float/2addr v0, p1

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr v0, p1

    return v0
.end method

.method private centerY(Landroid/view/MotionEvent;)F
    .locals 2

    .line 483
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    add-float/2addr v0, p1

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr v0, p1

    return v0
.end method

.method private discance(Landroid/view/MotionEvent;)F
    .locals 6

    .line 487
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 488
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    const/4 v2, 0x1

    .line 490
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    .line 491
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sub-float/2addr v0, v3

    float-to-double v2, v0

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    .line 493
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    sub-float/2addr v1, p1

    float-to-double v0, v1

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    add-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method


# virtual methods
.method public addBitmap(Landroid/graphics/Bitmap;)V
    .locals 4

    .line 425
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageDrawable:Landroid/graphics/drawable/BitmapDrawable;

    .line 426
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableHeight:I

    .line 427
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableWidth:I

    .line 428
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageDrawable:Landroid/graphics/drawable/BitmapDrawable;

    const/4 v2, 0x0

    iget v3, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableHeight:I

    invoke-virtual {v1, v2, v2, v0, v3}, Landroid/graphics/drawable/BitmapDrawable;->setBounds(IIII)V

    .line 430
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->autoFit()V

    .line 431
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->invalidate()V

    .line 433
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getWidth()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getHeight()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "Real WH:"

    filled-new-array {v0, p1, v3, v1, v2}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "addBitmap"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public autoFit()V
    .locals 6

    .line 457
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/pdf/search/activity/PageImageState;->isAutoFit:Z

    if-nez v0, :cond_0

    return-void

    .line 461
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getWidth()I

    move-result v0

    .line 462
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 463
    iget v2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableHeight:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    int-to-float v0, v0

    .line 464
    iget v2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableWidth:I

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 466
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Matrix;->reset()V

    cmpg-float v2, v1, v0

    const/high16 v3, 0x40000000    # 2.0f

    const/4 v4, 0x0

    if-gez v2, :cond_1

    .line 468
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "image pre scale scaleH"

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 469
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Matrix;->preScale(FF)Z

    .line 470
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget v5, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableWidth:I

    int-to-float v5, v5

    mul-float/2addr v5, v1

    sub-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v1

    div-float/2addr v1, v3

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void

    .line 472
    :cond_1
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "image pre scale scaleW"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 473
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v1

    invoke-virtual {v1, v0, v0}, Landroid/graphics/Matrix;->preScale(FF)Z

    .line 474
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v1

    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget v5, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableHeight:I

    int-to-float v5, v5

    mul-float/2addr v5, v0

    sub-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    div-float/2addr v0, v3

    invoke-virtual {v1, v4, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void
.end method

.method public centerHorizontally()V
    .locals 6

    const/16 v0, 0x9

    .line 447
    new-array v0, v0, [F

    .line 448
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 v1, 0x2

    .line 449
    aget v2, v0, v1

    const/4 v3, 0x0

    .line 450
    aget v0, v0, v3

    .line 452
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v3

    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getWidth()I

    move-result v4

    div-int/2addr v4, v1

    int-to-float v1, v4

    sub-float/2addr v1, v2

    iget v4, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableWidth:I

    int-to-float v4, v4

    mul-float/2addr v4, v0

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float/2addr v1, v4

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 453
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getWidth()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iget v3, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableWidth:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v1, v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "centerHorizontally"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public drawLink(Landroid/graphics/Canvas;Lorg/ebookdroid/core/codec/PageLink;)V
    .locals 6

    .line 517
    iget-object v0, p2, Lorg/ebookdroid/core/codec/PageLink;->sourceRect:Landroid/graphics/RectF;

    iget p2, p2, Lorg/ebookdroid/core/codec/PageLink;->number:I

    invoke-virtual {p0, v0, p2}, Lcom/foobnix/pdf/search/activity/PageImaveView;->transform(Landroid/graphics/RectF;I)Landroid/graphics/RectF;

    move-result-object p2

    .line 518
    iget v1, p2, Landroid/graphics/RectF;->left:F

    iget v2, p2, Landroid/graphics/RectF;->bottom:F

    iget v3, p2, Landroid/graphics/RectF;->right:F

    iget v4, p2, Landroid/graphics/RectF;->bottom:F

    iget-object v5, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->paintWrods:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public drawWord(Landroid/graphics/Canvas;Lorg/ebookdroid/droids/mupdf/codec/TextWord;)V
    .locals 1

    .line 512
    iget v0, p2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->number:I

    invoke-virtual {p0, p2, v0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->transform(Landroid/graphics/RectF;I)Landroid/graphics/RectF;

    move-result-object p2

    .line 513
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->paintWrods:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method public getMyScale()F
    .locals 4

    .line 497
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getWidth()I

    move-result v0

    .line 498
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getHeight()I

    move-result v1

    .line 500
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "WxH"

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 501
    iget v2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableWidth:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableHeight:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "image WxH"

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    int-to-float v1, v1

    .line 503
    iget v2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableHeight:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    int-to-float v0, v0

    .line 504
    iget v2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableWidth:I

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 505
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 506
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v3, v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "scale min"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return v2
.end method

.method public getPageLinkClicked(FF)Landroid/util/Pair;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FF)",
            "Landroid/util/Pair<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;"
        }
    .end annotation

    .line 524
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 525
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 527
    iget v1, v0, Landroid/graphics/RectF;->left:F

    sub-float v1, p1, v1

    .line 528
    iget v2, v0, Landroid/graphics/RectF;->top:F

    sub-float/2addr p2, v2

    const/16 v2, 0x9

    .line 530
    new-array v2, v2, [F

    .line 531
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 v3, 0x0

    .line 533
    aget v2, v2, v3

    div-float/2addr v1, v2

    div-float/2addr p2, v2

    .line 538
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v1, p2, v1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 540
    iget p2, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, p2

    div-float/2addr p1, v2

    .line 544
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p2

    iget-boolean p2, p2, Lcom/foobnix/model/AppSP;->isDouble:Z

    if-eqz p2, :cond_1

    .line 545
    iget p2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableWidth:I

    const/4 v0, 0x2

    div-int/2addr p2, v0

    int-to-float p2, p2

    cmpg-float p2, p1, p2

    if-gez p2, :cond_0

    const/4 p2, 0x1

    move v3, p2

    goto :goto_0

    :cond_0
    move v3, v0

    .line 555
    :cond_1
    :goto_0
    invoke-virtual {p0, v3}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getPageLinks(I)Landroid/util/Pair;

    move-result-object p2

    iget-object p2, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p2, Ljava/util/List;

    .line 556
    invoke-virtual {p0, v3}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getPageLinks(I)Landroid/util/Pair;

    move-result-object v0

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    .line 558
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    iget p1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableWidth:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v6, "w"

    const-string v9, "links"

    filled-new-array/range {v5 .. v10}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "getPageLinkClicked"

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 560
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    const/4 v1, 0x0

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/ebookdroid/core/codec/PageLink;

    if-nez p2, :cond_3

    goto :goto_1

    .line 564
    :cond_3
    iget-object v2, p2, Lorg/ebookdroid/core/codec/PageLink;->sourceRect:Landroid/graphics/RectF;

    invoke-virtual {p0, v2, v3}, Lcom/foobnix/pdf/search/activity/PageImaveView;->transform(Landroid/graphics/RectF;I)Landroid/graphics/RectF;

    move-result-object v2

    .line 565
    invoke-static {v2, v4}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_4
    move-object p2, v1

    .line 571
    :goto_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/core/codec/Annotation;

    if-nez v0, :cond_6

    goto :goto_3

    .line 575
    :cond_6
    invoke-virtual {p0, v0, v3}, Lcom/foobnix/pdf/search/activity/PageImaveView;->transform(Landroid/graphics/RectF;I)Landroid/graphics/RectF;

    move-result-object v2

    .line 576
    invoke-static {v2, v4}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 579
    iget-object p1, v0, Lorg/ebookdroid/core/codec/Annotation;->text:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "Link Clicked"

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    move-object v1, v0

    .line 584
    :cond_7
    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, p2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method public declared-synchronized getPageLinks(I)Landroid/util/Pair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/util/Pair<",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;>;"
        }
    .end annotation

    monitor-enter p0

    .line 186
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isCut:Z

    if-nez v0, :cond_1

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isCrop:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 189
    :cond_0
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getPageLinksInner(I)Landroid/util/Pair;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 187
    :cond_1
    :goto_0
    :try_start_1
    new-instance p1, Landroid/util/Pair;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized getPageLinksInner(I)Landroid/util/Pair;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/util/Pair<",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;>;"
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x0

    .line 199
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isDouble:Z

    if-eqz v1, :cond_3

    if-eqz p1, :cond_3

    .line 201
    iget v1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    const/4 v2, 0x2

    mul-int/2addr v1, v2

    .line 202
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppSP;->isDoubleCoverAlone:Z

    if-eqz v3, :cond_0

    add-int/lit8 v1, v1, -0x1

    :cond_0
    const/4 v3, 0x1

    if-ne p1, v3, :cond_1

    .line 206
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesLinks:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 207
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesAnnotation:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    goto :goto_0

    :cond_1
    if-ne p1, v2, :cond_2

    .line 209
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesLinks:Landroid/util/SparseArray;

    add-int/2addr v1, v3

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 210
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesAnnotation:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    goto :goto_0

    :cond_2
    move-object v1, v0

    move-object v2, v1

    :goto_0
    if-eqz v2, :cond_4

    .line 214
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/ebookdroid/core/codec/PageLink;

    .line 215
    const-string v5, "PageLinks targetPage after"

    iget v6, v4, Lorg/ebookdroid/core/codec/PageLink;->targetPage:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 216
    iput p1, v4, Lorg/ebookdroid/core/codec/PageLink;->number:I

    .line 217
    const-string v5, "PageLinks targetPage before"

    iget v4, v4, Lorg/ebookdroid/core/codec/PageLink;->targetPage:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_1

    .line 221
    :cond_3
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesLinks:Landroid/util/SparseArray;

    iget v1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Ljava/util/List;

    .line 222
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesAnnotation:Landroid/util/SparseArray;

    iget v1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/util/List;

    :cond_4
    if-nez v2, :cond_5

    .line 226
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    :cond_5
    if-nez v1, :cond_6

    .line 229
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    .line 231
    :cond_6
    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    const/4 v1, 0x0

    .line 233
    :try_start_1
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 234
    monitor-exit p0

    return-object v0

    :goto_2
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public getPageText(I)[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;
    .locals 1

    .line 148
    iget v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-virtual {p0, v0, p1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getPageText(II)[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    move-result-object p1

    return-object p1
.end method

.method public getPageText(II)[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 153
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppSP;->isDouble:Z

    if-eqz v2, :cond_5

    if-eqz p2, :cond_5

    const/4 v2, 0x2

    mul-int/2addr p1, v2

    .line 156
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppSP;->isDoubleCoverAlone:Z

    if-eqz v3, :cond_0

    add-int/lit8 p1, p1, -0x1

    :cond_0
    const/4 v3, 0x1

    if-ne p2, v3, :cond_1

    .line 162
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesText:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    goto :goto_0

    :cond_1
    if-ne p2, v2, :cond_2

    .line 164
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesText:Landroid/util/SparseArray;

    add-int/2addr p1, v3

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    goto :goto_0

    :cond_2
    move-object p1, v0

    :goto_0
    move v2, v1

    .line 167
    :goto_1
    array-length v3, p1

    if-ge v2, v3, :cond_4

    move v3, v1

    .line 168
    :goto_2
    aget-object v4, p1, v2

    array-length v5, v4

    if-ge v3, v5, :cond_3

    .line 171
    aget-object v4, v4, v3

    iput p2, v4, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->number:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    return-object p1

    .line 177
    :cond_5
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object p2

    iget-object p2, p2, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesText:Landroid/util/SparseArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[Lorg/ebookdroid/droids/mupdf/codec/TextWord;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 180
    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public imageMatrix()Landroid/graphics/Matrix;
    .locals 1

    .line 244
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/PageImageState;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    return-object v0
.end method

.method public invalidateAndMsg()V
    .locals 2

    .line 336
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/InvalidateMessage;

    invoke-direct {v1}, Lcom/foobnix/pdf/search/activity/msg/InvalidateMessage;-><init>()V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public onAutoFit(Lcom/foobnix/pdf/search/activity/msg/MessageAutoFit;)V
    .locals 3
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    const/4 v0, 0x0

    .line 264
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "onAutoFit recive"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 265
    iget v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MessageAutoFit;->getPage()I

    move-result v2

    if-ne v0, v2, :cond_0

    .line 266
    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MessageAutoFit;->getPage()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 267
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->autoFit()V

    .line 268
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->invalidate()V

    const/4 p1, 0x1

    .line 269
    sput-boolean p1, Lcom/foobnix/pdf/search/activity/PageImaveView;->isFirstZoomInOut:Z

    :cond_0
    return-void
.end method

.method public onCenterHorizontally(Lcom/foobnix/pdf/search/activity/msg/MessageCenterHorizontally;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    const/4 v0, 0x0

    .line 319
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "onCenterHorizontally recive"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 320
    iget v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MessageCenterHorizontally;->getPage()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 321
    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MessageCenterHorizontally;->getPage()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "onAutoFit recive"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 322
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->centerHorizontally()V

    .line 323
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->invalidate()V

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 341
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 342
    const-string v0, "onDetachedFromWindow"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "ImagePageFragment"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 348
    iput-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageDrawable:Landroid/graphics/drawable/BitmapDrawable;

    .line 349
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 361
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    const/4 v1, 0x0

    .line 368
    :try_start_0
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getForegroundColor()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 370
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getSaveCount()I

    move-result v0

    .line 371
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 373
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 375
    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageDrawable:Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v2, :cond_0

    .line 376
    invoke-virtual {v2, p1}, Landroid/graphics/drawable/BitmapDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 379
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/pdf/search/activity/PageImageState;->isShowCuttingLine:Z

    if-eqz v2, :cond_1

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppSP;->isCut:Z

    if-nez v2, :cond_1

    .line 380
    iget v2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableWidth:I

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->cutP:I

    mul-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x64

    int-to-float v4, v2

    .line 381
    iget v2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableHeight:I

    int-to-float v7, v2

    iget-object v8, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->paintWrods:Landroid/graphics/Paint;

    const/4 v5, 0x0

    move v6, v4

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_1
    move-object v3, p1

    .line 384
    :goto_0
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object p1

    iget v2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-virtual {p1, v2}, Lcom/foobnix/pdf/search/activity/PageImageState;->getSelectedWords(I)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 386
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    .line 387
    invoke-virtual {p0, v3, v2}, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawWord(Landroid/graphics/Canvas;Lorg/ebookdroid/droids/mupdf/codec/TextWord;)V

    goto :goto_1

    .line 395
    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppSP;->isCut:Z

    if-nez p1, :cond_6

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppSP;->isCrop:Z

    if-nez p1, :cond_6

    .line 397
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->paintWrods:Landroid/graphics/Paint;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v2, :cond_3

    const v2, -0xffff01

    goto :goto_2

    :cond_3
    const/16 v2, -0x100

    :goto_2
    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 398
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->paintWrods:Landroid/graphics/Paint;

    const/16 v2, 0x3c

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 400
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/model/BookCSS;->isTextFormat()Z

    move-result p1

    if-nez p1, :cond_6

    .line 401
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppSP;->isDouble:Z

    if-eqz p1, :cond_5

    const/4 p1, 0x1

    .line 402
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getPageLinks(I)Landroid/util/Pair;

    move-result-object p1

    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ebookdroid/core/codec/PageLink;

    .line 403
    invoke-virtual {p0, v3, v2}, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawLink(Landroid/graphics/Canvas;Lorg/ebookdroid/core/codec/PageLink;)V

    goto :goto_3

    :cond_4
    const/4 p1, 0x2

    .line 406
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getPageLinks(I)Landroid/util/Pair;

    move-result-object p1

    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ebookdroid/core/codec/PageLink;

    .line 407
    invoke-virtual {p0, v3, v2}, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawLink(Landroid/graphics/Canvas;Lorg/ebookdroid/core/codec/PageLink;)V

    goto :goto_4

    .line 410
    :cond_5
    invoke-virtual {p0, v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getPageLinks(I)Landroid/util/Pair;

    move-result-object p1

    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ebookdroid/core/codec/PageLink;

    .line 411
    invoke-virtual {p0, v3, v2}, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawLink(Landroid/graphics/Canvas;Lorg/ebookdroid/core/codec/PageLink;)V

    goto :goto_5

    .line 417
    :cond_6
    invoke-virtual {v3, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 420
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public onInvalidate(Lcom/foobnix/pdf/search/activity/msg/InvalidateMessage;)V
    .locals 0
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 249
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->invalidate()V

    return-void
.end method

.method public onMovePage(Lcom/foobnix/pdf/search/activity/msg/MovePageAction;)V
    .locals 8
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 277
    iget v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->getPage()I

    move-result v1

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x3

    .line 280
    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    const/16 v1, 0x9

    .line 283
    new-array v1, v1, [F

    .line 284
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 v2, 0x0

    .line 285
    aget v1, v1, v2

    .line 287
    iget v3, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableWidth:I

    div-int/lit8 v3, v3, 0x2

    .line 288
    iget v4, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableHeight:I

    div-int/lit8 v4, v4, 0x2

    .line 290
    sget v5, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->CENTER:I

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->getAction()I

    move-result v6

    if-ne v5, v6, :cond_1

    .line 291
    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->getPage()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Action center"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 292
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/foobnix/pdf/search/activity/PageImageState;->isAutoFit:Z

    .line 293
    new-instance v0, Lcom/foobnix/pdf/search/activity/msg/MessageAutoFit;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->getPage()I

    move-result p1

    invoke-direct {v0, p1}, Lcom/foobnix/pdf/search/activity/msg/MessageAutoFit;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->onAutoFit(Lcom/foobnix/pdf/search/activity/msg/MessageAutoFit;)V

    return-void

    .line 297
    :cond_1
    sget v5, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->LEFT:I

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->getAction()I

    move-result v6

    const/4 v7, 0x0

    if-ne v5, v6, :cond_2

    .line 298
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object p1

    mul-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    invoke-virtual {p1, v0, v7}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    .line 299
    :cond_2
    sget v5, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->RIGHT:I

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->getAction()I

    move-result v6

    if-ne v5, v6, :cond_3

    .line 300
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object p1

    int-to-float v0, v0

    invoke-virtual {p1, v0, v7}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    .line 301
    :cond_3
    sget v5, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->UP:I

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->getAction()I

    move-result v6

    if-ne v5, v6, :cond_4

    .line 302
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object p1

    mul-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    invoke-virtual {p1, v7, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    .line 303
    :cond_4
    sget v5, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->DOWN:I

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->getAction()I

    move-result v6

    if-ne v5, v6, :cond_5

    .line 304
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object p1

    int-to-float v0, v0

    invoke-virtual {p1, v7, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    .line 305
    :cond_5
    sget v0, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->ZOOM_PLUS:I

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->getAction()I

    move-result v5

    if-ne v0, v5, :cond_6

    .line 306
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object p1

    int-to-float v0, v3

    int-to-float v3, v4

    const v4, 0x3f83d70a    # 1.03f

    invoke-virtual {p1, v4, v4, v0, v3}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    goto :goto_0

    .line 307
    :cond_6
    sget v0, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->ZOOM_MINUS:I

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->getAction()I

    move-result p1

    if-ne v0, p1, :cond_7

    .line 308
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object p1

    int-to-float v0, v3

    int-to-float v3, v4

    const v4, 0x3f7851ec    # 0.97f

    invoke-virtual {p1, v4, v4, v0, v3}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 310
    :cond_7
    :goto_0
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "MMM SCALE"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 312
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object p1

    iput-boolean v2, p1, Lcom/foobnix/pdf/search/activity/PageImageState;->isAutoFit:Z

    .line 313
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->invalidateAndMsg()V

    return-void
.end method

.method public onSelectTextByAnchors(Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;)V
    .locals 3
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 254
    iget v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->getPage()I

    move-result v1

    if-ne v0, v1, :cond_0

    sget v0, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_SELECT_TEXT:I

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->getType()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 255
    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->getX1()F

    move-result v0

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->getY1()F

    move-result v1

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->getX()F

    move-result v2

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->getY()F

    move-result p1

    invoke-virtual {p0, v0, v1, v2, p1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->selectText(FFFF)Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public onTextWords(Lcom/foobnix/pdf/search/activity/msg/TextWordsMessage;)V
    .locals 1
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 329
    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/TextWordsMessage;->getPage()I

    move-result p1

    iget v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    if-ne p1, v0, :cond_0

    .line 331
    iget p1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->xInit:F

    iget v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->yInit:F

    invoke-virtual {p0, p1, v0, p1, v0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->selectText(FFFF)Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 354
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 355
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageGestureListener:Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public recycle()V
    .locals 2

    .line 438
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageDrawable:Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 439
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageDrawable:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 442
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public selectText(FFFF)Ljava/lang/String;
    .locals 21

    move-object/from16 v1, p0

    .line 589
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isDouble:Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v0, :cond_0

    invoke-virtual {v1, v3}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getPageText(I)[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    move-result-object v0

    if-nez v0, :cond_0

    .line 590
    iget v0, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "get pag No page text"

    invoke-static {v3, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object v2

    :cond_0
    sub-float v0, p1, p3

    .line 594
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    sget v4, Lcom/foobnix/pdf/search/activity/PageImaveView;->MIN:I

    int-to-float v4, v4

    cmpg-float v0, v0, v4

    if-gez v0, :cond_1

    sub-float v0, p2, p4

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    sget v5, Lcom/foobnix/pdf/search/activity/PageImaveView;->MIN:I

    int-to-float v5, v5

    cmpg-float v0, v0, v5

    if-gez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v3

    .line 596
    :goto_0
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    .line 597
    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 599
    iget v6, v5, Landroid/graphics/RectF;->left:F

    sub-float v6, p1, v6

    .line 600
    iget v7, v5, Landroid/graphics/RectF;->top:F

    sub-float v7, p2, v7

    .line 602
    iget v8, v5, Landroid/graphics/RectF;->left:F

    sub-float v8, p3, v8

    .line 603
    iget v5, v5, Landroid/graphics/RectF;->top:F

    sub-float v5, p4, v5

    const/16 v9, 0x9

    .line 605
    new-array v9, v9, [F

    .line 606
    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v10

    invoke-virtual {v10, v9}, Landroid/graphics/Matrix;->getValues([F)V

    .line 608
    aget v9, v9, v3

    div-float/2addr v6, v9

    div-float/2addr v7, v9

    div-float/2addr v8, v9

    div-float/2addr v5, v9

    .line 616
    new-instance v9, Landroid/graphics/RectF;

    invoke-direct {v9, v8, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    cmpl-float v6, v5, v7

    if-lez v6, :cond_2

    .line 618
    invoke-virtual {v9}, Landroid/graphics/RectF;->sort()V

    .line 621
    :cond_2
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v6

    invoke-virtual {v6}, Lcom/foobnix/pdf/search/activity/PageImageState;->cleanSelectedWords()V

    .line 623
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 629
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v10

    iget-boolean v10, v10, Lcom/foobnix/model/AppSP;->isDouble:Z

    const/4 v11, 0x2

    if-eqz v10, :cond_4

    .line 630
    iget v10, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableWidth:I

    div-int/2addr v10, v11

    int-to-float v10, v10

    cmpg-float v8, v8, v10

    if-gez v8, :cond_3

    const/4 v8, 0x1

    goto :goto_1

    :cond_3
    move v8, v11

    goto :goto_1

    :cond_4
    move v8, v3

    .line 632
    :goto_1
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v10

    iput v8, v10, Lcom/foobnix/sys/TempHolder;->textFromPage:I

    .line 634
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    const-string v12, "firstNumber"

    invoke-static {v12, v10}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 635
    invoke-virtual {v1, v8}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getPageText(I)[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    move-result-object v10

    if-nez v10, :cond_5

    return-object v2

    .line 639
    :cond_5
    array-length v12, v10

    move v13, v3

    move v14, v13

    :goto_2
    if-ge v13, v12, :cond_1a

    aget-object v15, v10, v13

    if-nez v15, :cond_6

    move/from16 v18, v0

    move/from16 p3, v5

    const/16 v16, 0x1

    goto/16 :goto_8

    :cond_6
    const/16 v16, 0x1

    .line 644
    array-length v4, v15

    :goto_3
    const-string v11, "-"

    move/from16 v18, v0

    const-string v0, " "

    if-ge v3, v4, :cond_18

    move/from16 p2, v3

    aget-object v3, v15, p2

    if-nez v3, :cond_7

    move/from16 v19, v4

    goto :goto_4

    .line 648
    :cond_7
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lcom/foobnix/pdf/info/model/BookCSS;->isTextFormat()Z

    move-result v19

    if-nez v19, :cond_9

    move/from16 v19, v4

    iget v4, v3, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->left:F

    const/16 v20, 0x0

    cmpg-float v4, v4, v20

    if-ltz v4, :cond_8

    iget v4, v3, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->top:F

    cmpg-float v4, v4, v20

    if-gez v4, :cond_a

    :cond_8
    :goto_4
    move/from16 p3, v5

    goto/16 :goto_7

    :cond_9
    move/from16 v19, v4

    .line 652
    :cond_a
    invoke-virtual {v1, v3, v8}, Lcom/foobnix/pdf/search/activity/PageImaveView;->transform(Landroid/graphics/RectF;I)Landroid/graphics/RectF;

    move-result-object v4

    if-eqz v18, :cond_11

    .line 654
    invoke-static {v4, v9}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v4

    if-nez v4, :cond_c

    if-eqz v14, :cond_b

    goto :goto_5

    :cond_b
    move/from16 p3, v5

    goto/16 :goto_6

    .line 656
    :cond_c
    :goto_5
    const-string v4, "ADD TEXT"

    move/from16 p3, v5

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz v2, :cond_d

    .line 658
    iget-object v4, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v4, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d

    if-nez v14, :cond_d

    .line 659
    iget-object v4, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    const-string v5, ""

    invoke-virtual {v4, v11, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 660
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v4

    iget v5, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-virtual {v4, v5, v2}, Lcom/foobnix/pdf/search/activity/PageImageState;->addWord(ILorg/ebookdroid/droids/mupdf/codec/TextWord;)V

    :cond_d
    if-nez v14, :cond_e

    .line 664
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v4

    iget v5, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-virtual {v4, v5, v3}, Lcom/foobnix/pdf/search/activity/PageImageState;->addWord(ILorg/ebookdroid/droids/mupdf/codec/TextWord;)V

    :cond_e
    if-eqz v14, :cond_f

    .line 667
    invoke-virtual {v3}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->getWord()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_f

    .line 668
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v4

    iget v5, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-virtual {v4, v5, v3}, Lcom/foobnix/pdf/search/activity/PageImageState;->addWord(ILorg/ebookdroid/droids/mupdf/codec/TextWord;)V

    const/4 v14, 0x0

    .line 671
    :cond_f
    invoke-virtual {v3}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->getWord()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_10

    move/from16 v14, v16

    .line 674
    :cond_10
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->getWord()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_6

    :cond_11
    move/from16 p3, v5

    cmpl-float v5, v7, p3

    if-lez v5, :cond_14

    .line 678
    iget v0, v4, Landroid/graphics/RectF;->top:F

    iget v5, v9, Landroid/graphics/RectF;->top:F

    cmpg-float v0, v0, v5

    if-gez v0, :cond_12

    iget v0, v4, Landroid/graphics/RectF;->bottom:F

    iget v5, v9, Landroid/graphics/RectF;->top:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_12

    iget v0, v4, Landroid/graphics/RectF;->right:F

    iget v5, v9, Landroid/graphics/RectF;->left:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_12

    .line 679
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    iget v4, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-virtual {v0, v4, v3}, Lcom/foobnix/pdf/search/activity/PageImageState;->addWord(ILorg/ebookdroid/droids/mupdf/codec/TextWord;)V

    .line 680
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->getWord()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/android/utils/TxtUtils;->space()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_6

    .line 681
    :cond_12
    iget v0, v4, Landroid/graphics/RectF;->top:F

    iget v5, v9, Landroid/graphics/RectF;->bottom:F

    cmpg-float v0, v0, v5

    if-gez v0, :cond_13

    iget v0, v4, Landroid/graphics/RectF;->bottom:F

    iget v5, v9, Landroid/graphics/RectF;->bottom:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_13

    iget v0, v4, Landroid/graphics/RectF;->left:F

    iget v5, v9, Landroid/graphics/RectF;->right:F

    cmpg-float v0, v0, v5

    if-gez v0, :cond_13

    .line 682
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    iget v4, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-virtual {v0, v4, v3}, Lcom/foobnix/pdf/search/activity/PageImageState;->addWord(ILorg/ebookdroid/droids/mupdf/codec/TextWord;)V

    .line 683
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->getWord()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/android/utils/TxtUtils;->space()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6

    .line 684
    :cond_13
    iget v0, v4, Landroid/graphics/RectF;->top:F

    iget v5, v9, Landroid/graphics/RectF;->top:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_16

    iget v0, v4, Landroid/graphics/RectF;->bottom:F

    iget v4, v9, Landroid/graphics/RectF;->bottom:F

    cmpg-float v0, v0, v4

    if-gez v0, :cond_16

    .line 685
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    iget v4, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-virtual {v0, v4, v3}, Lcom/foobnix/pdf/search/activity/PageImageState;->addWord(ILorg/ebookdroid/droids/mupdf/codec/TextWord;)V

    .line 686
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->getWord()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/android/utils/TxtUtils;->space()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6

    .line 688
    :cond_14
    invoke-static {v4, v9}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v4

    if-eqz v4, :cond_16

    .line 689
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v4

    iget v5, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    invoke-virtual {v4, v5, v3}, Lcom/foobnix/pdf/search/activity/PageImageState;->addWord(ILorg/ebookdroid/droids/mupdf/codec/TextWord;)V

    .line 690
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->selectingByLetters:Z

    if-eqz v4, :cond_15

    .line 691
    iget-object v0, v3, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6

    .line 693
    :cond_15
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v3, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 698
    :cond_16
    :goto_6
    iget-object v0, v3, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    move-object v2, v3

    :cond_17
    :goto_7
    add-int/lit8 v3, p2, 0x1

    move/from16 v5, p3

    move/from16 v0, v18

    move/from16 v4, v19

    goto/16 :goto_3

    :cond_18
    move/from16 p3, v5

    .line 704
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->selectingByLetters:Z

    if-eqz v3, :cond_19

    array-length v3, v15

    const/4 v4, 0x2

    if-lt v3, v4, :cond_19

    array-length v3, v15

    add-int/lit8 v3, v3, -0x1

    aget-object v3, v15, v3

    invoke-virtual {v3}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->getWord()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_19

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_19

    .line 705
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_19
    :goto_8
    add-int/lit8 v13, v13, 0x1

    move/from16 v5, p3

    move/from16 v0, v18

    const/4 v3, 0x0

    const/4 v11, 0x2

    goto/16 :goto_2

    :cond_1a
    const/16 v16, 0x1

    .line 710
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 711
    const-string v0, "- "

    invoke-virtual {v2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    if-nez v8, :cond_1c

    .line 714
    :try_start_0
    iget v0, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    add-int/lit8 v0, v0, 0x1

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getPageText(II)[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    move-result-object v0

    .line 715
    aget-object v4, v0, v3

    array-length v4, v4

    move/from16 v5, v16

    if-le v4, v5, :cond_1b

    .line 716
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v0, v0, v3

    aget-object v0, v0, v5

    iget-object v0, v0, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    .line 718
    :cond_1b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v17, 0x0

    aget-object v0, v0, v17

    aget-object v0, v0, v17

    iget-object v0, v0, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    :catch_0
    move-exception v0

    const/4 v3, 0x0

    goto :goto_a

    :cond_1c
    move/from16 v5, v16

    if-ne v8, v5, :cond_1d

    .line 721
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    const/4 v4, 0x2

    invoke-virtual {v1, v3, v4}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getPageText(II)[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    move-result-object v3

    const/16 v17, 0x0

    aget-object v3, v3, v17

    const/16 v16, 0x1

    aget-object v3, v3, v16

    iget-object v3, v3, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    .line 723
    :cond_1d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    const/4 v5, 0x1

    add-int/2addr v3, v5

    invoke-virtual {v1, v3, v5}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getPageText(II)[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    move-result-object v3

    const/16 v17, 0x0

    aget-object v3, v3, v17

    aget-object v3, v3, v5

    iget-object v3, v3, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_9
    move-object v2, v0

    goto :goto_b

    .line 726
    :goto_a
    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v0, v3}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 729
    :cond_1e
    :goto_b
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->filterString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 732
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iput-object v0, v2, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    .line 733
    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->invalidate()V

    return-object v0
.end method

.method public setPageNumber(I)V
    .locals 0

    .line 240
    iput p1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->pageNumber:I

    return-void
.end method

.method public transform(Landroid/graphics/RectF;I)Landroid/graphics/RectF;
    .locals 3

    .line 129
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 130
    iget p1, v0, Landroid/graphics/RectF;->left:F

    iget v1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableWidth:I

    int-to-float v1, v1

    mul-float/2addr p1, v1

    iput p1, v0, Landroid/graphics/RectF;->left:F

    .line 131
    iget p1, v0, Landroid/graphics/RectF;->right:F

    iget v1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableWidth:I

    int-to-float v1, v1

    mul-float/2addr p1, v1

    iput p1, v0, Landroid/graphics/RectF;->right:F

    .line 133
    iget p1, v0, Landroid/graphics/RectF;->top:F

    iget v1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableHeight:I

    int-to-float v1, v1

    mul-float/2addr p1, v1

    iput p1, v0, Landroid/graphics/RectF;->top:F

    .line 134
    iget p1, v0, Landroid/graphics/RectF;->bottom:F

    iget v1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableHeight:I

    int-to-float v1, v1

    mul-float/2addr p1, v1

    iput p1, v0, Landroid/graphics/RectF;->bottom:F

    const/4 p1, 0x1

    const/high16 v1, 0x40000000    # 2.0f

    if-ne p2, p1, :cond_0

    .line 137
    iget p1, v0, Landroid/graphics/RectF;->left:F

    div-float/2addr p1, v1

    iput p1, v0, Landroid/graphics/RectF;->left:F

    .line 138
    iget p1, v0, Landroid/graphics/RectF;->right:F

    div-float/2addr p1, v1

    iput p1, v0, Landroid/graphics/RectF;->right:F

    return-object v0

    :cond_0
    const/4 p1, 0x2

    if-ne p2, p1, :cond_1

    .line 140
    iget p2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableWidth:I

    div-int/2addr p2, p1

    int-to-float p2, p2

    iget v2, v0, Landroid/graphics/RectF;->left:F

    div-float/2addr v2, v1

    add-float/2addr p2, v2

    iput p2, v0, Landroid/graphics/RectF;->left:F

    .line 141
    iget p2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView;->drawableWidth:I

    div-int/2addr p2, p1

    int-to-float p1, p2

    iget p2, v0, Landroid/graphics/RectF;->right:F

    div-float/2addr p2, v1

    add-float/2addr p1, p2

    iput p1, v0, Landroid/graphics/RectF;->right:F

    :cond_1
    return-object v0
.end method
