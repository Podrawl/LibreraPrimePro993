.class public Lcom/foobnix/ui2/fast/FastScroller;
.super Landroid/widget/LinearLayout;
.source "FastScroller.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/ui2/fast/FastScroller$SectionIndexer;
    }
.end annotation


# static fields
.field private static final sBubbleAnimDuration:I = 0x64

.field private static final sScrollbarAnimDuration:I = 0x12c

.field private static final sScrollbarHideDelay:I = 0x1f4

.field private static final sTrackSnapRange:I = 0x5


# instance fields
.field private mBubbleAnimator:Landroid/view/ViewPropertyAnimator;

.field private mBubbleColor:I

.field private mBubbleImage:Landroid/graphics/drawable/Drawable;

.field private mBubbleView:Landroid/widget/TextView;

.field private mFastScrollStateChangeListener:Lcom/foobnix/ui2/fast/FastScrollStateChangeListener;

.field private mHandleColor:I

.field private mHandleImage:Landroid/graphics/drawable/Drawable;

.field private mHandleView:Landroid/widget/ImageView;

.field private mHeight:I

.field private mHideScrollbar:Z

.field private mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private mScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

.field private mScrollbar:Landroid/view/View;

.field private mScrollbarAnimator:Landroid/view/ViewPropertyAnimator;

.field private mScrollbarHider:Ljava/lang/Runnable;

.field private mSectionIndexer:Lcom/foobnix/ui2/fast/FastScroller$SectionIndexer;

.field private mTrackImage:Landroid/graphics/drawable/Drawable;

.field private mTrackView:Landroid/widget/ImageView;


# direct methods
.method static bridge synthetic -$$Nest$fgetmBubbleView(Lcom/foobnix/ui2/fast/FastScroller;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleView:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandleView(Lcom/foobnix/ui2/fast/FastScroller;)Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHideScrollbar(Lcom/foobnix/ui2/fast/FastScroller;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHideScrollbar:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmScrollbar(Lcom/foobnix/ui2/fast/FastScroller;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbar:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmScrollbarAnimator(Lcom/foobnix/ui2/fast/FastScroller;)Landroid/view/ViewPropertyAnimator;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbarAnimator:Landroid/view/ViewPropertyAnimator;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmScrollbarHider(Lcom/foobnix/ui2/fast/FastScroller;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbarHider:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmBubbleAnimator(Lcom/foobnix/ui2/fast/FastScroller;Landroid/view/ViewPropertyAnimator;)V
    .locals 0

    iput-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleAnimator:Landroid/view/ViewPropertyAnimator;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmScrollbarAnimator(Lcom/foobnix/ui2/fast/FastScroller;Landroid/view/ViewPropertyAnimator;)V
    .locals 0

    iput-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbarAnimator:Landroid/view/ViewPropertyAnimator;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcancelAnimation(Lcom/foobnix/ui2/fast/FastScroller;Landroid/view/ViewPropertyAnimator;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->cancelAnimation(Landroid/view/ViewPropertyAnimator;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetScrollProportion(Lcom/foobnix/ui2/fast/FastScroller;Landroidx/recyclerview/widget/RecyclerView;)F
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->getScrollProportion(Landroidx/recyclerview/widget/RecyclerView;)F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhideScrollbar(Lcom/foobnix/ui2/fast/FastScroller;)V
    .locals 0

    invoke-direct {p0}, Lcom/foobnix/ui2/fast/FastScroller;->hideScrollbar()V

    return-void
.end method

.method static bridge synthetic -$$Nest$misViewVisible(Lcom/foobnix/ui2/fast/FastScroller;Landroid/view/View;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->isViewVisible(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msetViewPositions(Lcom/foobnix/ui2/fast/FastScroller;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->setViewPositions(F)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowScrollbar(Lcom/foobnix/ui2/fast/FastScroller;)V
    .locals 0

    invoke-direct {p0}, Lcom/foobnix/ui2/fast/FastScroller;->showScrollbar()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 124
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 79
    new-instance v0, Lcom/foobnix/ui2/fast/FastScroller$1;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fast/FastScroller$1;-><init>(Lcom/foobnix/ui2/fast/FastScroller;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbarHider:Ljava/lang/Runnable;

    .line 87
    new-instance v0, Lcom/foobnix/ui2/fast/FastScroller$2;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fast/FastScroller$2;-><init>(Lcom/foobnix/ui2/fast/FastScroller;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    const/4 v0, 0x0

    .line 125
    invoke-direct {p0, p1, v0}, Lcom/foobnix/ui2/fast/FastScroller;->layout(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 126
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    const/4 v1, -0x1

    invoke-direct {p1, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 130
    invoke-direct {p0, p1, p2, v0}, Lcom/foobnix/ui2/fast/FastScroller;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 134
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 79
    new-instance p3, Lcom/foobnix/ui2/fast/FastScroller$1;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fast/FastScroller$1;-><init>(Lcom/foobnix/ui2/fast/FastScroller;)V

    iput-object p3, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbarHider:Ljava/lang/Runnable;

    .line 87
    new-instance p3, Lcom/foobnix/ui2/fast/FastScroller$2;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fast/FastScroller$2;-><init>(Lcom/foobnix/ui2/fast/FastScroller;)V

    iput-object p3, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    .line 135
    invoke-direct {p0, p1, p2}, Lcom/foobnix/ui2/fast/FastScroller;->layout(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 136
    invoke-virtual {p0, p2}, Lcom/foobnix/ui2/fast/FastScroller;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private cancelAnimation(Landroid/view/ViewPropertyAnimator;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 390
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    :cond_0
    return-void
.end method

.method private getScrollProportion(Landroidx/recyclerview/widget/RecyclerView;)F
    .locals 3

    .line 365
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollOffset()I

    move-result v0

    .line 366
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollRange()I

    move-result p1

    int-to-float v0, v0

    int-to-float p1, p1

    .line 367
    iget v1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHeight:I

    int-to-float v2, v1

    sub-float/2addr p1, v2

    div-float/2addr v0, p1

    int-to-float p1, v1

    mul-float/2addr p1, v0

    return p1
.end method

.method private getValueInRange(III)I
    .locals 0

    .line 372
    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 373
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method private hideBubble()V
    .locals 3

    .line 404
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x64

    .line 405
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/foobnix/ui2/fast/FastScroller$4;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fast/FastScroller$4;-><init>(Lcom/foobnix/ui2/fast/FastScroller;)V

    .line 406
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleAnimator:Landroid/view/ViewPropertyAnimator;

    return-void
.end method

.method private hideScrollbar()V
    .locals 3

    .line 439
    invoke-virtual {p0}, Lcom/foobnix/ui2/fast/FastScroller;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$dimen;->fastscroll_scrollbar_padding:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    .line 441
    iget-object v1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbar:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x12c

    .line 442
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/foobnix/ui2/fast/FastScroller$6;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fast/FastScroller$6;-><init>(Lcom/foobnix/ui2/fast/FastScroller;)V

    .line 443
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbarAnimator:Landroid/view/ViewPropertyAnimator;

    return-void
.end method

.method private isViewVisible(Landroid/view/View;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 385
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private layout(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    .line 467
    sget v0, Lcom/foobnix/pdf/info/R$layout;->fastscroller:I

    invoke-static {p1, v0, p0}, Lcom/foobnix/ui2/fast/FastScroller;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const/4 v0, 0x0

    .line 469
    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fast/FastScroller;->setClipChildren(Z)V

    .line 470
    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fast/FastScroller;->setOrientation(I)V

    .line 472
    sget v1, Lcom/foobnix/pdf/info/R$id;->fastscroll_bubble:I

    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fast/FastScroller;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleView:Landroid/widget/TextView;

    .line 473
    sget v1, Lcom/foobnix/pdf/info/R$id;->fastscroll_handle:I

    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fast/FastScroller;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleView:Landroid/widget/ImageView;

    .line 474
    sget v1, Lcom/foobnix/pdf/info/R$id;->fastscroll_track:I

    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fast/FastScroller;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mTrackView:Landroid/widget/ImageView;

    .line 475
    sget v1, Lcom/foobnix/pdf/info/R$id;->fastscroll_scrollbar:I

    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fast/FastScroller;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbar:Landroid/view/View;

    const v1, -0x777778

    const v2, -0xbbbbbc

    const v3, -0x333334

    const/4 v4, -0x1

    const/4 v5, 0x1

    if-eqz p2, :cond_0

    .line 486
    sget-object v6, Lcom/foobnix/pdf/info/R$styleable;->FastScrollRecyclerView:[I

    invoke-virtual {p1, p2, v6, v0, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 490
    :try_start_0
    sget p2, Lcom/foobnix/pdf/info/R$styleable;->FastScrollRecyclerView_bubbleColor:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    .line 491
    sget p2, Lcom/foobnix/pdf/info/R$styleable;->FastScrollRecyclerView_handleColor:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    .line 492
    sget p2, Lcom/foobnix/pdf/info/R$styleable;->FastScrollRecyclerView_trackColor:I

    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v3

    .line 493
    sget p2, Lcom/foobnix/pdf/info/R$styleable;->FastScrollRecyclerView_bubbleTextColor:I

    invoke-virtual {p1, p2, v4}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v4

    .line 494
    sget p2, Lcom/foobnix/pdf/info/R$styleable;->FastScrollRecyclerView_showTrack:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    .line 495
    sget p2, Lcom/foobnix/pdf/info/R$styleable;->FastScrollRecyclerView_hideScrollbar:I

    invoke-virtual {p1, p2, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 497
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_0

    :catchall_0
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 498
    throw p2

    .line 502
    :cond_0
    :goto_0
    invoke-virtual {p0, v3}, Lcom/foobnix/ui2/fast/FastScroller;->setTrackColor(I)V

    .line 503
    invoke-virtual {p0, v2}, Lcom/foobnix/ui2/fast/FastScroller;->setHandleColor(I)V

    .line 504
    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fast/FastScroller;->setBubbleColor(I)V

    .line 505
    invoke-virtual {p0, v4}, Lcom/foobnix/ui2/fast/FastScroller;->setBubbleTextColor(I)V

    .line 506
    invoke-virtual {p0, v5}, Lcom/foobnix/ui2/fast/FastScroller;->setHideScrollbar(Z)V

    .line 507
    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fast/FastScroller;->setTrackVisible(Z)V

    return-void
.end method

.method private setHandleSelected(Z)V
    .locals 1

    .line 462
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 463
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleImage:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleColor:I

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleColor:I

    :goto_0
    invoke-static {v0, p1}, Landroidx/core/graphics/drawable/DrawableCompat;->setTint(Landroid/graphics/drawable/Drawable;I)V

    return-void
.end method

.method private setRecyclerViewPosition(F)V
    .locals 4

    .line 343
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 344
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v0

    .line 347
    iget-object v1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleView:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getY()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-nez v1, :cond_0

    goto :goto_0

    .line 349
    :cond_0
    iget-object v1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleView:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getY()F

    move-result v1

    iget-object v2, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleView:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    iget v2, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHeight:I

    add-int/lit8 v3, v2, -0x5

    int-to-float v3, v3

    cmpl-float v1, v1, v3

    if-ltz v1, :cond_1

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_1
    int-to-float v1, v2

    div-float v2, p1, v1

    :goto_0
    add-int/lit8 p1, v0, -0x1

    int-to-float v0, v0

    mul-float/2addr v2, v0

    float-to-int v0, v2

    const/4 v1, 0x0

    .line 355
    invoke-direct {p0, v1, p1, v0}, Lcom/foobnix/ui2/fast/FastScroller;->getValueInRange(III)I

    move-result p1

    .line 356
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->scrollToPosition(I)V

    .line 358
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mSectionIndexer:Lcom/foobnix/ui2/fast/FastScroller$SectionIndexer;

    if-eqz v0, :cond_2

    .line 359
    iget-object v1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleView:Landroid/widget/TextView;

    invoke-interface {v0, p1}, Lcom/foobnix/ui2/fast/FastScroller$SectionIndexer;->getSectionText(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method

.method private setViewPositions(F)V
    .locals 6

    .line 377
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getHeight()I

    move-result v0

    .line 378
    iget-object v1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleView:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getHeight()I

    move-result v1

    .line 380
    iget-object v2, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleView:Landroid/widget/TextView;

    iget v3, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHeight:I

    sub-int/2addr v3, v0

    div-int/lit8 v4, v1, 0x2

    sub-int/2addr v3, v4

    int-to-float v0, v0

    sub-float v0, p1, v0

    float-to-int v0, v0

    const/4 v5, 0x0

    invoke-direct {p0, v5, v3, v0}, Lcom/foobnix/ui2/fast/FastScroller;->getValueInRange(III)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setY(F)V

    .line 381
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleView:Landroid/widget/ImageView;

    iget v2, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHeight:I

    sub-int/2addr v2, v1

    int-to-float v1, v4

    sub-float/2addr p1, v1

    float-to-int p1, p1

    invoke-direct {p0, v5, v2, p1}, Lcom/foobnix/ui2/fast/FastScroller;->getValueInRange(III)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setY(F)V

    return-void
.end method

.method private showBubble()V
    .locals 3

    .line 395
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleView:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 396
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x64

    .line 397
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/foobnix/ui2/fast/FastScroller$3;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fast/FastScroller$3;-><init>(Lcom/foobnix/ui2/fast/FastScroller;)V

    .line 398
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleAnimator:Landroid/view/ViewPropertyAnimator;

    return-void
.end method

.method private showScrollbar()V
    .locals 3

    .line 425
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollRange()I

    move-result v0

    iget v1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHeight:I

    sub-int/2addr v0, v1

    if-lez v0, :cond_0

    .line 426
    invoke-virtual {p0}, Lcom/foobnix/ui2/fast/FastScroller;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$dimen;->fastscroll_scrollbar_padding:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    .line 428
    iget-object v1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbar:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 429
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbar:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 430
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbar:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x12c

    .line 431
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/foobnix/ui2/fast/FastScroller$5;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fast/FastScroller$5;-><init>(Lcom/foobnix/ui2/fast/FastScroller;)V

    .line 432
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbarAnimator:Landroid/view/ViewPropertyAnimator;

    :cond_0
    return-void
.end method


# virtual methods
.method public attachRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    .line 170
    iput-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_0

    .line 173
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    :cond_0
    return-void
.end method

.method public detachRecyclerView()V
    .locals 2

    .line 178
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_0

    .line 179
    iget-object v1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->removeOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    const/4 v0, 0x0

    .line 180
    iput-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    :cond_0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 338
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;->onSizeChanged(IIII)V

    .line 339
    iput p2, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHeight:I

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 286
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    if-eq v0, v2, :cond_0

    const/4 v3, 0x2

    if-eq v0, v3, :cond_8

    const/4 v3, 0x3

    if-eq v0, v3, :cond_0

    .line 333
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 316
    :cond_0
    invoke-direct {p0, v1}, Lcom/foobnix/ui2/fast/FastScroller;->setHandleSelected(Z)V

    .line 318
    iget-boolean p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHideScrollbar:Z

    if-eqz p1, :cond_1

    .line 319
    invoke-virtual {p0}, Lcom/foobnix/ui2/fast/FastScroller;->getHandler()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbarHider:Ljava/lang/Runnable;

    const-wide/16 v3, 0x1f4

    invoke-virtual {p1, v0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 322
    :cond_1
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleView:Landroid/widget/TextView;

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->isViewVisible(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 323
    invoke-direct {p0}, Lcom/foobnix/ui2/fast/FastScroller;->hideBubble()V

    .line 326
    :cond_2
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mFastScrollStateChangeListener:Lcom/foobnix/ui2/fast/FastScrollStateChangeListener;

    if-eqz p1, :cond_3

    .line 327
    invoke-interface {p1}, Lcom/foobnix/ui2/fast/FastScrollStateChangeListener;->onFastScrollStop()V

    :cond_3
    return v2

    .line 288
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v3, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleView:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getX()F

    move-result v3

    iget-object v4, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleView:Landroid/widget/ImageView;

    invoke-static {v4}, Landroidx/core/view/ViewCompat;->getPaddingStart(Landroid/view/View;)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v3, v4

    cmpg-float v0, v0, v3

    if-gez v0, :cond_5

    return v1

    .line 292
    :cond_5
    invoke-direct {p0, v2}, Lcom/foobnix/ui2/fast/FastScroller;->setHandleSelected(Z)V

    .line 294
    invoke-virtual {p0}, Lcom/foobnix/ui2/fast/FastScroller;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbarHider:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 295
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbarAnimator:Landroid/view/ViewPropertyAnimator;

    invoke-direct {p0, v0}, Lcom/foobnix/ui2/fast/FastScroller;->cancelAnimation(Landroid/view/ViewPropertyAnimator;)V

    .line 296
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleAnimator:Landroid/view/ViewPropertyAnimator;

    invoke-direct {p0, v0}, Lcom/foobnix/ui2/fast/FastScroller;->cancelAnimation(Landroid/view/ViewPropertyAnimator;)V

    .line 298
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbar:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/foobnix/ui2/fast/FastScroller;->isViewVisible(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 299
    invoke-direct {p0}, Lcom/foobnix/ui2/fast/FastScroller;->showScrollbar()V

    .line 302
    :cond_6
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mSectionIndexer:Lcom/foobnix/ui2/fast/FastScroller$SectionIndexer;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleView:Landroid/widget/TextView;

    invoke-direct {p0, v0}, Lcom/foobnix/ui2/fast/FastScroller;->isViewVisible(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 303
    invoke-direct {p0}, Lcom/foobnix/ui2/fast/FastScroller;->showBubble()V

    .line 306
    :cond_7
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mFastScrollStateChangeListener:Lcom/foobnix/ui2/fast/FastScrollStateChangeListener;

    if-eqz v0, :cond_8

    .line 307
    invoke-interface {v0}, Lcom/foobnix/ui2/fast/FastScrollStateChangeListener;->onFastScrollStart()V

    .line 310
    :cond_8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 311
    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->setViewPositions(F)V

    .line 312
    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->setRecyclerViewPosition(F)V

    return v2
.end method

.method public setBubbleColor(I)V
    .locals 1

    .line 243
    iput p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleColor:I

    .line 245
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleImage:Landroid/graphics/drawable/Drawable;

    if-nez p1, :cond_0

    .line 246
    invoke-virtual {p0}, Lcom/foobnix/ui2/fast/FastScroller;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->fastscroll_bubble:I

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {p1}, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleImage:Landroid/graphics/drawable/Drawable;

    .line 247
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 250
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleImage:Landroid/graphics/drawable/Drawable;

    iget v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleColor:I

    invoke-static {p1, v0}, Landroidx/core/graphics/drawable/DrawableCompat;->setTint(Landroid/graphics/drawable/Drawable;I)V

    .line 253
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleImage:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setBubbleTextColor(I)V
    .locals 1

    .line 266
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mBubbleView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method public setEnabled(Z)V
    .locals 0

    .line 280
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 281
    :goto_0
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->setVisibility(I)V

    return-void
.end method

.method public setFastScrollStateChangeListener(Lcom/foobnix/ui2/fast/FastScrollStateChangeListener;)V
    .locals 0

    .line 275
    iput-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mFastScrollStateChangeListener:Lcom/foobnix/ui2/fast/FastScrollStateChangeListener;

    return-void
.end method

.method public setHandleColor(I)V
    .locals 1

    .line 226
    iput p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleColor:I

    .line 228
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleImage:Landroid/graphics/drawable/Drawable;

    if-nez p1, :cond_0

    .line 229
    invoke-virtual {p0}, Lcom/foobnix/ui2/fast/FastScroller;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->fastscroll_handle:I

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {p1}, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleImage:Landroid/graphics/drawable/Drawable;

    .line 230
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 233
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleImage:Landroid/graphics/drawable/Drawable;

    iget v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleColor:I

    invoke-static {p1, v0}, Landroidx/core/graphics/drawable/DrawableCompat;->setTint(Landroid/graphics/drawable/Drawable;I)V

    .line 234
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleView:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHandleImage:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setHideScrollbar(Z)V
    .locals 1

    .line 190
    iput-boolean p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mHideScrollbar:Z

    .line 191
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mScrollbar:Landroid/view/View;

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 1

    const/4 v0, -0x2

    .line 141
    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 142
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setLayoutParams(Landroid/view/ViewGroup;)V
    .locals 1

    .line 146
    instance-of v0, p1, Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 147
    invoke-virtual {p0}, Lcom/foobnix/ui2/fast/FastScroller;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    const v0, 0x800005

    .line 149
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 150
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 151
    :cond_0
    instance-of p1, p1, Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_1

    .line 152
    invoke-virtual {p0}, Lcom/foobnix/ui2/fast/FastScroller;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v0, 0x15

    .line 155
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 159
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 161
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parent ViewGroup must be a CoordinatorLayout, FrameLayout, or RelativeLayout"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setSectionIndexer(Lcom/foobnix/ui2/fast/FastScroller$SectionIndexer;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mSectionIndexer:Lcom/foobnix/ui2/fast/FastScroller$SectionIndexer;

    return-void
.end method

.method public setTrackColor(I)V
    .locals 2

    .line 211
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mTrackImage:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_0

    .line 212
    invoke-virtual {p0}, Lcom/foobnix/ui2/fast/FastScroller;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->fastscroll_track:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0}, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mTrackImage:Landroid/graphics/drawable/Drawable;

    .line 213
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 216
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mTrackImage:Landroid/graphics/drawable/Drawable;

    invoke-static {v0, p1}, Landroidx/core/graphics/drawable/DrawableCompat;->setTint(Landroid/graphics/drawable/Drawable;I)V

    .line 217
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller;->mTrackView:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mTrackImage:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setTrackVisible(Z)V
    .locals 1

    .line 200
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller;->mTrackView:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
