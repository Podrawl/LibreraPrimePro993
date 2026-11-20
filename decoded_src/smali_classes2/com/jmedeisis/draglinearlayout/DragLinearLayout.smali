.class public Lcom/jmedeisis/draglinearlayout/DragLinearLayout;
.super Landroid/widget/LinearLayout;
.source "DragLinearLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmedeisis/draglinearlayout/DragLinearLayout$LongClickDragListener;,
        Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;,
        Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;,
        Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragHandleOnTouchListener;,
        Lcom/jmedeisis/draglinearlayout/DragLinearLayout$OnViewSwapListener;,
        Lcom/jmedeisis/draglinearlayout/DragLinearLayout$ILongClickToDragListener;
    }
.end annotation


# static fields
.field private static final INVALID_POINTER_ID:I = -0x1

.field private static final MAX_SWITCH_DURATION:J = 0x12cL

.field private static final MIN_SWITCH_DURATION:J = 0x96L

.field private static final NOMINAL_DISTANCE:F = 20.0f

.field private static final NOMINAL_SWITCH_DURATION:J = 0x96L

.field private static final TAG:Ljava/lang/String; = "DragLinearLayout"


# instance fields
.field private dragUpdater:Ljava/lang/Runnable;

.field private mActivePointerId:I

.field private mClickToDragListener:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$ILongClickToDragListener;

.field private mDownX:I

.field private mDownY:I

.field private final mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

.field private mDraggable:Z

.field private final mDraggableChildren:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;",
            ">;"
        }
    .end annotation
.end field

.field private mIsEnterLongClick:Z

.field private mIsLongClickDraggable:Z

.field private mLayoutTransition:Landroid/animation/LayoutTransition;

.field private mLongClickDragListener:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$LongClickDragListener;

.field private final mNominalDistanceScaled:F

.field private mOverScrollable:Z

.field private final mSlop:I

.field private mSwapListener:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$OnViewSwapListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmClickToDragListener(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Lcom/jmedeisis/draglinearlayout/DragLinearLayout$ILongClickToDragListener;
    .locals 0

    iget-object p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mClickToDragListener:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$ILongClickToDragListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDragItem(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;
    .locals 0

    iget-object p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDraggable(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggable:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDraggableChildren(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Landroid/util/SparseArray;
    .locals 0

    iget-object p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsLongClickDraggable(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mIsLongClickDraggable:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLayoutTransition(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Landroid/animation/LayoutTransition;
    .locals 0

    iget-object p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mLayoutTransition:Landroid/animation/LayoutTransition;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOverScrollable(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mOverScrollable:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSwapListener(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Lcom/jmedeisis/draglinearlayout/DragLinearLayout$OnViewSwapListener;
    .locals 0

    iget-object p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mSwapListener:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$OnViewSwapListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsEnterLongClick(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mIsEnterLongClick:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetDragDrawable(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/view/View;)Landroid/graphics/drawable/BitmapDrawable;
    .locals 0

    invoke-direct {p0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getDragDrawable(Landroid/view/View;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetTranslateAnimationDuration(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;F)J
    .locals 0

    invoke-direct {p0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getTranslateAnimationDuration(F)J

    move-result-wide p0

    return-wide p0
.end method

.method static bridge synthetic -$$Nest$monDragStop(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)V
    .locals 0

    invoke-direct {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->onDragStop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 223
    invoke-direct {p0, p1, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 227
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, -0x1

    .line 218
    iput p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDownY:I

    .line 219
    iput p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDownX:I

    .line 220
    iput p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mActivePointerId:I

    const/4 p2, 0x1

    .line 809
    iput-boolean p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggable:Z

    .line 810
    iput-boolean p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mOverScrollable:Z

    .line 811
    iput-boolean p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mIsLongClickDraggable:Z

    const/4 p2, 0x0

    .line 813
    iput-boolean p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mIsEnterLongClick:Z

    .line 841
    new-instance p2, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$LongClickDragListener;

    invoke-direct {p2, p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$LongClickDragListener;-><init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)V

    iput-object p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mLongClickDragListener:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$LongClickDragListener;

    .line 228
    new-instance p2, Landroid/util/SparseArray;

    invoke-direct {p2}, Landroid/util/SparseArray;-><init>()V

    iput-object p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    .line 229
    new-instance p2, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-direct {p2, p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;-><init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)V

    iput-object p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    .line 230
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 231
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mSlop:I

    .line 232
    invoke-virtual {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 233
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x41a00000    # 20.0f

    mul-float/2addr p1, p2

    const/high16 p2, 0x3f000000    # 0.5f

    add-float/2addr p1, p2

    float-to-int p1, p1

    int-to-float p1, p1

    iput p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mNominalDistanceScaled:F

    return-void
.end method

.method private static getBitmapFromView(Landroid/view/View;)Landroid/graphics/Bitmap;
    .locals 3

    .line 801
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    sget-object v2, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 802
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 803
    invoke-virtual {p0, v1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    return-object v0
.end method

.method private getDragDrawable(Landroid/view/View;)Landroid/graphics/drawable/BitmapDrawable;
    .locals 5

    .line 785
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v0

    .line 786
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v1

    .line 788
    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getBitmapFromView(Landroid/view/View;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 790
    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-direct {v3, v4, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 792
    new-instance v2, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    add-int/2addr v4, v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/2addr p1, v0

    invoke-direct {v2, v1, v0, v4, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v3, v2}, Landroid/graphics/drawable/BitmapDrawable;->setBounds(Landroid/graphics/Rect;)V

    return-object v3
.end method

.method private getTranslateAnimationDuration(F)J
    .locals 4

    const/high16 v0, 0x43160000    # 150.0f

    .line 330
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    mul-float/2addr p1, v0

    iget v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mNominalDistanceScaled:F

    div-float/2addr p1, v0

    float-to-long v0, p1

    const-wide/16 v2, 0x96

    .line 329
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x12c

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method private nextDraggablePosition(I)I
    .locals 2

    .line 602
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result p1

    const/4 v0, -0x1

    if-lt p1, v0, :cond_1

    .line 603
    iget-object v1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    if-le p1, v1, :cond_0

    goto :goto_0

    .line 604
    :cond_0
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    return v0
.end method

.method private onDrag(I)V
    .locals 13

    .line 416
    invoke-virtual {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getOrientation()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_8

    .line 417
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-virtual {v0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->setTotalOffset(I)V

    .line 418
    invoke-virtual {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->invalidate()V

    .line 420
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmStartTop(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result p1

    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmTotalDragOffset(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v0

    add-int/2addr p1, v0

    .line 422
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmPosition(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->nextDraggablePosition(I)I

    move-result v0

    .line 423
    iget-object v3, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v3}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmPosition(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v3

    invoke-direct {p0, v3}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->previousDraggablePosition(I)I

    move-result v3

    .line 425
    invoke-virtual {p0, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 426
    invoke-virtual {p0, v3}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    if-eqz v4, :cond_0

    .line 428
    iget-object v6, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v6}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmHeight(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v6

    add-int/2addr v6, p1

    .line 429
    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v7

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v8

    div-int/lit8 v8, v8, 0x2

    add-int/2addr v7, v8

    if-le v6, v7, :cond_0

    move v6, v2

    goto :goto_0

    :cond_0
    move v6, v1

    :goto_0
    if-eqz v5, :cond_1

    .line 431
    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v7

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v8

    div-int/lit8 v8, v8, 0x2

    add-int/2addr v7, v8

    if-ge p1, v7, :cond_1

    move v1, v2

    :cond_1
    if-nez v6, :cond_3

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    move-object v8, p0

    goto/16 :goto_6

    :cond_3
    :goto_1
    if-eqz v6, :cond_4

    move-object v10, v4

    goto :goto_2

    :cond_4
    move-object v10, v5

    .line 437
    :goto_2
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmPosition(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v12

    if-eqz v6, :cond_5

    goto :goto_3

    :cond_5
    move v0, v3

    .line 440
    :goto_3
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;

    .line 441
    invoke-virtual {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;->cancelExistingAnimation()V

    .line 442
    invoke-virtual {v10}, Landroid/view/View;->getY()F

    move-result v11

    .line 444
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mSwapListener:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$OnViewSwapListener;

    if-eqz p1, :cond_6

    .line 445
    iget-object v1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmView(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v2}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmPosition(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v2

    invoke-interface {p1, v1, v2, v10, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$OnViewSwapListener;->onSwap(Landroid/view/View;ILandroid/view/View;I)V

    :cond_6
    if-eqz v6, :cond_7

    .line 449
    invoke-virtual {p0, v12}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->removeViewAt(I)V

    add-int/lit8 p1, v0, -0x1

    .line 450
    invoke-virtual {p0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->removeViewAt(I)V

    .line 452
    invoke-virtual {p0, v4, v12}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;I)V

    .line 453
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmView(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;I)V

    goto :goto_4

    .line 455
    :cond_7
    invoke-virtual {p0, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->removeViewAt(I)V

    add-int/lit8 p1, v12, -0x1

    .line 456
    invoke-virtual {p0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->removeViewAt(I)V

    .line 458
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmView(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;I)V

    .line 459
    invoke-virtual {p0, v5, v12}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;I)V

    .line 461
    :goto_4
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {p1, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fputmPosition(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;I)V

    .line 463
    invoke-virtual {v10}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v9

    .line 464
    new-instance v7, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3;

    move-object v8, p0

    invoke-direct/range {v7 .. v12}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3;-><init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/view/ViewTreeObserver;Landroid/view/View;FI)V

    invoke-virtual {v9, v7}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 487
    iget-object p1, v8, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmView(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    .line 488
    new-instance v0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$4;

    invoke-direct {v0, p0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$4;-><init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/view/ViewTreeObserver;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    return-void

    :cond_8
    move-object v8, p0

    .line 508
    iget-object v0, v8, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-virtual {v0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->setTotalOffset(I)V

    .line 509
    invoke-virtual {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->invalidate()V

    .line 511
    iget-object p1, v8, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmStartLeft(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result p1

    iget-object v0, v8, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmTotalDragOffset(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v0

    add-int/2addr p1, v0

    .line 513
    iget-object v0, v8, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmPosition(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->nextDraggablePosition(I)I

    move-result v0

    .line 514
    iget-object v3, v8, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v3}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmPosition(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v3

    invoke-direct {p0, v3}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->previousDraggablePosition(I)I

    move-result v3

    .line 516
    invoke-virtual {p0, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 517
    invoke-virtual {p0, v3}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    if-eqz v4, :cond_9

    .line 519
    iget-object v6, v8, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v6}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmWidth(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v6

    add-int/2addr v6, p1

    .line 520
    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v7

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v9

    div-int/lit8 v9, v9, 0x2

    add-int/2addr v7, v9

    if-le v6, v7, :cond_9

    move v6, v2

    goto :goto_5

    :cond_9
    move v6, v1

    :goto_5
    if-eqz v5, :cond_a

    .line 521
    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v7

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v9

    div-int/lit8 v9, v9, 0x2

    add-int/2addr v7, v9

    if-ge p1, v7, :cond_a

    move v1, v2

    :cond_a
    if-nez v6, :cond_c

    if-eqz v1, :cond_b

    goto :goto_7

    :cond_b
    :goto_6
    return-void

    :cond_c
    :goto_7
    move p1, v3

    if-eqz v6, :cond_d

    move-object v3, v4

    goto :goto_8

    :cond_d
    move-object v3, v5

    .line 527
    :goto_8
    iget-object v1, v8, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmPosition(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v1

    if-eqz v6, :cond_e

    goto :goto_9

    :cond_e
    move v0, p1

    .line 530
    :goto_9
    iget-object p1, v8, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;

    .line 531
    invoke-virtual {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;->cancelExistingAnimation()V

    move-object p1, v4

    .line 532
    invoke-virtual {v3}, Landroid/view/View;->getX()F

    move-result v4

    .line 534
    iget-object v2, v8, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mSwapListener:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$OnViewSwapListener;

    if-eqz v2, :cond_f

    .line 535
    iget-object v7, v8, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v7}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmView(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Landroid/view/View;

    move-result-object v7

    iget-object v9, v8, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v9}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmPosition(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v9

    invoke-interface {v2, v7, v9, v3, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$OnViewSwapListener;->onSwap(Landroid/view/View;ILandroid/view/View;I)V

    :cond_f
    if-eqz v6, :cond_10

    .line 539
    invoke-virtual {p0, v1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->removeViewAt(I)V

    add-int/lit8 v2, v0, -0x1

    .line 540
    invoke-virtual {p0, v2}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->removeViewAt(I)V

    .line 542
    invoke-virtual {p0, p1, v1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;I)V

    .line 543
    iget-object p1, v8, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmView(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;I)V

    goto :goto_a

    .line 545
    :cond_10
    invoke-virtual {p0, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->removeViewAt(I)V

    add-int/lit8 p1, v1, -0x1

    .line 546
    invoke-virtual {p0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->removeViewAt(I)V

    .line 548
    iget-object p1, v8, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmView(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;I)V

    .line 549
    invoke-virtual {p0, v5, v1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;I)V

    .line 551
    :goto_a
    iget-object p1, v8, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {p1, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fputmPosition(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;I)V

    .line 553
    invoke-virtual {v3}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    .line 554
    new-instance v0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$5;

    move v5, v1

    move-object v1, v8

    invoke-direct/range {v0 .. v5}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$5;-><init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/view/ViewTreeObserver;Landroid/view/View;FI)V

    invoke-virtual {v2, v0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 577
    iget-object p1, v8, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmView(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    .line 578
    new-instance v0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$6;

    invoke-direct {v0, p0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$6;-><init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/view/ViewTreeObserver;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    return-void
.end method

.method private onDragStop()V
    .locals 7

    .line 365
    invoke-virtual {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getOrientation()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    .line 366
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmTotalDragOffset(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v5}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmTotalDragOffset(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v5

    iget-object v6, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v6}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmTargetTopOffset(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v6

    sub-int/2addr v5, v6

    int-to-float v5, v5

    new-array v2, v2, [F

    aput v4, v2, v1

    aput v5, v2, v3

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iget-object v2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v2}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmTargetTopOffset(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v2

    int-to-float v2, v2

    .line 368
    invoke-direct {p0, v2}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getTranslateAnimationDuration(F)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fputmSettleAnimation(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;Landroid/animation/ValueAnimator;)V

    goto :goto_0

    .line 371
    :cond_0
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmTotalDragOffset(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v5}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmTotalDragOffset(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v5

    iget-object v6, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v6}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmTargetLeftOffset(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v6

    sub-int/2addr v5, v6

    int-to-float v5, v5

    new-array v2, v2, [F

    aput v4, v2, v1

    aput v5, v2, v3

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iget-object v2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v2}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmTargetLeftOffset(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v2

    int-to-float v2, v2

    .line 373
    invoke-direct {p0, v2}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getTranslateAnimationDuration(F)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fputmSettleAnimation(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;Landroid/animation/ValueAnimator;)V

    .line 377
    :goto_0
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmSettleAnimation(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Landroid/animation/ValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$1;

    invoke-direct {v1, p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$1;-><init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 386
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmSettleAnimation(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Landroid/animation/ValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$2;

    invoke-direct {v1, p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$2;-><init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 408
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmSettleAnimation(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private onTouchEnd()V
    .locals 2

    const/4 v0, -0x1

    .line 763
    iput v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDownY:I

    .line 764
    iput v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDownX:I

    const/4 v1, 0x0

    .line 765
    iput-boolean v1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mIsEnterLongClick:Z

    .line 766
    iput v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mActivePointerId:I

    return-void
.end method

.method private previousDraggablePosition(I)I
    .locals 2

    .line 596
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result p1

    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    .line 597
    iget-object v1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le p1, v1, :cond_0

    goto :goto_0

    .line 598
    :cond_0
    iget-object v1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    sub-int/2addr p1, v0

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, -0x1

    return p1
.end method

.method private static smootherStep(FFF)F
    .locals 1

    sub-float/2addr p2, p0

    sub-float/2addr p1, p0

    div-float/2addr p2, p1

    const/high16 p0, 0x3f800000    # 1.0f

    .line 613
    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    mul-float p1, p0, p0

    mul-float/2addr p1, p0

    const/high16 p2, 0x40c00000    # 6.0f

    mul-float/2addr p2, p0

    const/high16 v0, 0x41700000    # 15.0f

    sub-float/2addr p2, v0

    mul-float/2addr p0, p2

    const/high16 p2, 0x41200000    # 10.0f

    add-float/2addr p0, p2

    mul-float/2addr p1, p0

    return p1
.end method

.method private startDrag()V
    .locals 1

    .line 352
    invoke-virtual {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object v0

    iput-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mLayoutTransition:Landroid/animation/LayoutTransition;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 354
    invoke-virtual {p0, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->setLayoutTransition(Landroid/animation/LayoutTransition;)V

    .line 357
    :cond_0
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-virtual {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->onDragStart()V

    const/4 v0, 0x1

    .line 358
    invoke-virtual {p0, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->requestDisallowInterceptTouchEvent(Z)V

    return-void
.end method


# virtual methods
.method public addDragView(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 240
    invoke-virtual {p0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;)V

    .line 241
    invoke-virtual {p0, p1, p2}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->setViewDraggable(Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

.method public addDragView(Landroid/view/View;Landroid/view/View;I)V
    .locals 4

    .line 250
    invoke-virtual {p0, p1, p3}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;I)V

    .line 253
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    .line 255
    iget-object v1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    if-lt v1, p3, :cond_0

    .line 257
    iget-object v2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;

    invoke-virtual {v2, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 261
    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->setViewDraggable(Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 618
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 620
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmDetecting(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmDragging(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-virtual {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->settling()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 621
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 622
    invoke-virtual {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getOrientation()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    .line 623
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmTotalDragOffset(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_0

    .line 625
    :cond_1
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmTotalDragOffset(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 627
    :goto_0
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmBitmapDrawable(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/BitmapDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 629
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_2
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 657
    iget-boolean v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggable:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mIsLongClickDraggable:Z

    if-nez v0, :cond_0

    .line 658
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 660
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_9

    if-eq v0, v1, :cond_8

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_8

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    goto/16 :goto_0

    .line 694
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 695
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    .line 697
    iget v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mActivePointerId:I

    if-eq p1, v0, :cond_8

    goto/16 :goto_0

    .line 670
    :cond_2
    iget-boolean v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggable:Z

    if-nez v0, :cond_3

    .line 671
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 673
    :cond_3
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmDetecting(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Z

    move-result v0

    if-nez v0, :cond_4

    return v2

    .line 674
    :cond_4
    iget v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mActivePointerId:I

    const/4 v3, -0x1

    if-ne v3, v0, :cond_5

    goto :goto_0

    .line 675
    :cond_5
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    .line 676
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    .line 677
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    .line 678
    iget v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDownY:I

    int-to-float v0, v0

    sub-float/2addr v3, v0

    .line 679
    iget v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDownX:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    .line 680
    invoke-virtual {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getOrientation()I

    move-result v0

    if-ne v0, v1, :cond_6

    .line 681
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mSlop:I

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_7

    .line 682
    invoke-direct {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->startDrag()V

    return v1

    .line 686
    :cond_6
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mSlop:I

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_7

    .line 687
    invoke-direct {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->startDrag()V

    return v1

    :cond_7
    return v2

    .line 701
    :cond_8
    invoke-virtual {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 702
    invoke-direct {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->onTouchEnd()V

    .line 704
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmDetecting(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-virtual {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->stopDetecting()V

    goto :goto_0

    .line 662
    :cond_9
    invoke-virtual {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 663
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmDetecting(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Z

    move-result v0

    if-eqz v0, :cond_a

    return v2

    .line 664
    :cond_a
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDownY:I

    .line 665
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDownX:I

    .line 666
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mActivePointerId:I

    :cond_b
    :goto_0
    return v2
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 713
    iget-boolean v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggable:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mIsLongClickDraggable:Z

    if-nez v0, :cond_0

    .line 714
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 716
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_a

    if-eq v0, v2, :cond_7

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    const/4 v3, 0x3

    if-eq v0, v3, :cond_7

    const/4 v3, 0x6

    if-eq v0, v3, :cond_1

    goto :goto_0

    .line 742
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 743
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    .line 745
    iget v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mActivePointerId:I

    if-eq p1, v0, :cond_7

    goto :goto_0

    .line 723
    :cond_2
    iget-boolean v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggable:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mIsEnterLongClick:Z

    if-nez v0, :cond_3

    .line 724
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 726
    :cond_3
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmDragging(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    .line 727
    :cond_4
    iget v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mActivePointerId:I

    const/4 v3, -0x1

    if-ne v3, v0, :cond_5

    :goto_0
    return v1

    .line 729
    :cond_5
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    .line 730
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    float-to-int v1, v1

    .line 731
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    float-to-int p1, p1

    .line 732
    invoke-virtual {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getOrientation()I

    move-result v0

    if-ne v0, v2, :cond_6

    .line 733
    iget p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDownY:I

    sub-int/2addr v1, p1

    .line 734
    invoke-direct {p0, v1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->onDrag(I)V

    goto :goto_1

    .line 736
    :cond_6
    iget v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDownX:I

    sub-int/2addr p1, v0

    .line 737
    invoke-direct {p0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->onDrag(I)V

    :goto_1
    return v2

    .line 749
    :cond_7
    invoke-direct {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->onTouchEnd()V

    .line 751
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmDragging(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 752
    invoke-direct {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->onDragStop()V

    goto :goto_2

    .line 753
    :cond_8
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmDetecting(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 754
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-virtual {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->stopDetecting()V

    :cond_9
    :goto_2
    return v2

    .line 718
    :cond_a
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmDetecting(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Z

    move-result p1

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-virtual {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->settling()Z

    move-result p1

    if-eqz p1, :cond_b

    goto :goto_3

    .line 719
    :cond_b
    invoke-direct {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->startDrag()V

    return v2

    :cond_c
    :goto_3
    return v1
.end method

.method public removeAllViews()V
    .locals 4

    .line 309
    invoke-virtual {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 311
    invoke-virtual {p0, v1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 312
    invoke-virtual {p0, v1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 314
    :cond_0
    invoke-super {p0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 315
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    return-void
.end method

.method public removeDragView(Landroid/view/View;)V
    .locals 5

    .line 287
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-ne p0, v0, :cond_2

    .line 288
    invoke-virtual {p0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 289
    invoke-virtual {p0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->removeView(Landroid/view/View;)V

    const/4 v1, 0x0

    .line 290
    invoke-virtual {p1, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 291
    invoke-virtual {p1, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 293
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_2

    .line 295
    iget-object v2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    if-lt v2, v0, :cond_1

    .line 297
    iget-object v3, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    add-int/lit8 v4, v2, 0x1

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;

    if-nez v3, :cond_0

    .line 299
    iget-object v3, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->delete(I)V

    goto :goto_1

    .line 301
    :cond_0
    iget-object v4, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    invoke-virtual {v4, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public setClickToDragListener(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$ILongClickToDragListener;)V
    .locals 0

    .line 816
    iput-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mClickToDragListener:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$ILongClickToDragListener;

    return-void
.end method

.method public setDraggable(Z)V
    .locals 1

    .line 820
    iget-boolean v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggable:Z

    if-eq v0, p1, :cond_0

    .line 821
    iput-boolean p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggable:Z

    :cond_0
    return-void
.end method

.method public setLongClickDrag(Z)V
    .locals 1

    .line 836
    iget-boolean v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mIsLongClickDraggable:Z

    if-eq v0, p1, :cond_0

    .line 837
    iput-boolean p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mIsLongClickDraggable:Z

    :cond_0
    return-void
.end method

.method public setOnViewSwapListener(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$OnViewSwapListener;)V
    .locals 0

    .line 322
    iput-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mSwapListener:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$OnViewSwapListener;

    return-void
.end method

.method public setOverScrollable(Z)V
    .locals 1

    .line 826
    iget-boolean v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mOverScrollable:Z

    if-eq v0, p1, :cond_0

    .line 827
    iput-boolean p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mOverScrollable:Z

    :cond_0
    return-void
.end method

.method public setViewDraggable(Landroid/view/View;Landroid/view/View;)V
    .locals 2

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 273
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-ne p0, v0, :cond_0

    .line 274
    new-instance v0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragHandleOnTouchListener;

    invoke-direct {v0, p0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragHandleOnTouchListener;-><init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/view/View;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 275
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mLongClickDragListener:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$LongClickDragListener;

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 276
    iget-object p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result p1

    new-instance v0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;-><init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Lcom/jmedeisis/draglinearlayout/DragLinearLayout-IA;)V

    invoke-virtual {p2, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void

    .line 278
    :cond_0
    sget-object p2, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " is not a child, cannot make draggable."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 270
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Draggable children and their drag handles must not be null."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public startDetectingDrag(Landroid/view/View;)V
    .locals 2

    .line 338
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmDetecting(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 340
    :cond_0
    invoke-virtual {p0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 343
    iget-object v1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDraggableChildren:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;

    .line 344
    invoke-virtual {v1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;->endExistingAnimation()V

    .line 346
    iget-object v1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->mDragItem:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    invoke-virtual {v1, p1, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->startDetectingOnPossibleDrag(Landroid/view/View;I)V

    return-void
.end method
