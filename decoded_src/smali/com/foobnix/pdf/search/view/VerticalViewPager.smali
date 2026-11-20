.class public Lcom/foobnix/pdf/search/view/VerticalViewPager;
.super Lcom/foobnix/pdf/search/view/CustomViewPager;
.source "VerticalViewPager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/pdf/search/view/VerticalViewPager$VerticalPageTransformer;,
        Lcom/foobnix/pdf/search/view/VerticalViewPager$MyScroller;
    }
.end annotation


# instance fields
.field private value:Lcom/foobnix/pdf/search/view/VerticalViewPager$MyScroller;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Lcom/foobnix/pdf/search/view/CustomViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 25
    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->init()V

    .line 26
    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->setMyScroller()V

    return-void
.end method

.method private init()V
    .locals 2

    .line 30
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->rotateViewPager:I

    const/16 v1, 0x5a

    if-ne v0, v1, :cond_0

    .line 31
    new-instance v0, Lcom/foobnix/pdf/search/view/VerticalViewPager$VerticalPageTransformer;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/foobnix/pdf/search/view/VerticalViewPager$VerticalPageTransformer;-><init>(Lcom/foobnix/pdf/search/view/VerticalViewPager;Lcom/foobnix/pdf/search/view/VerticalViewPager-IA;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->setPageTransformer(ZLandroidx/viewpager/widget/ViewPager$PageTransformer;)V

    :cond_0
    return-void
.end method

.method private setMyScroller()V
    .locals 6

    const/4 v0, 0x0

    .line 37
    :try_start_0
    const-class v1, Landroidx/viewpager/widget/ViewPager;

    .line 38
    const-string v2, "mScroller"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    .line 39
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 40
    new-instance v4, Lcom/foobnix/pdf/search/view/VerticalViewPager$MyScroller;

    invoke-virtual {p0}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, p0, v5}, Lcom/foobnix/pdf/search/view/VerticalViewPager$MyScroller;-><init>(Lcom/foobnix/pdf/search/view/VerticalViewPager;Landroid/content/Context;)V

    iput-object v4, p0, Lcom/foobnix/pdf/search/view/VerticalViewPager;->value:Lcom/foobnix/pdf/search/view/VerticalViewPager$MyScroller;

    .line 41
    invoke-virtual {v2, p0, v4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 43
    const-string v2, "mFlingDistance"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 44
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 45
    sget v4, Lcom/foobnix/android/utils/Dips;->DP_10:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, p0, v4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 47
    const-string v2, "mMinimumVelocity"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 48
    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 49
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    .line 52
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method private swapXY(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;
    .locals 4

    .line 89
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->rotateViewPager:I

    const/16 v1, 0x5a

    if-ne v0, v1, :cond_0

    .line 90
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 91
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 93
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    div-float/2addr v2, v1

    mul-float/2addr v2, v0

    .line 94
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    div-float/2addr v3, v0

    mul-float/2addr v3, v1

    .line 96
    invoke-virtual {p1, v2, v3}, Landroid/view/MotionEvent;->setLocation(FF)V

    :cond_0
    return-object p1
.end method


# virtual methods
.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 104
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isEnableHorizontalSwipe:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 107
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isSelectTexByTouch:Z

    if-eqz v0, :cond_1

    return v1

    .line 111
    :cond_1
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/VerticalViewPager;->value:Lcom/foobnix/pdf/search/view/VerticalViewPager$MyScroller;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/view/VerticalViewPager$MyScroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    .line 115
    :cond_2
    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->swapXY(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    invoke-super {p0, v0}, Lcom/foobnix/pdf/search/view/CustomViewPager;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 116
    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->swapXY(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 122
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isEnableHorizontalSwipe:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 125
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isSelectTexByTouch:Z

    if-eqz v0, :cond_1

    return v1

    .line 129
    :cond_1
    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->swapXY(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/foobnix/pdf/search/view/CustomViewPager;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V
    .locals 1

    .line 135
    :try_start_0
    invoke-super {p0, p1}, Lcom/foobnix/pdf/search/view/CustomViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 137
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method
