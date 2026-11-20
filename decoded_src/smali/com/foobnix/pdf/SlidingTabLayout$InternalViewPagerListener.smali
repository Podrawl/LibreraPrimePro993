.class Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;
.super Ljava/lang/Object;
.source "SlidingTabLayout.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/SlidingTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InternalViewPagerListener"
.end annotation


# instance fields
.field private mScrollState:I

.field final synthetic this$0:Lcom/foobnix/pdf/SlidingTabLayout;


# direct methods
.method private constructor <init>(Lcom/foobnix/pdf/SlidingTabLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 410
    iput-object p1, p0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/foobnix/pdf/SlidingTabLayout;Lcom/foobnix/pdf/SlidingTabLayout-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;-><init>(Lcom/foobnix/pdf/SlidingTabLayout;)V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 1

    .line 439
    iput p1, p0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;->mScrollState:I

    .line 441
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-static {v0}, Lcom/foobnix/pdf/SlidingTabLayout;->-$$Nest$fgetmViewPagerPageChangeListener(Lcom/foobnix/pdf/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 442
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-static {v0}, Lcom/foobnix/pdf/SlidingTabLayout;->-$$Nest$fgetmViewPagerPageChangeListener(Lcom/foobnix/pdf/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;->onPageScrollStateChanged(I)V

    :cond_0
    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 4

    .line 415
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-virtual {v0}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/SlidingTabStrip;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_3

    if-ltz p1, :cond_3

    if-lt p1, v0, :cond_0

    goto :goto_2

    .line 420
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-virtual {v0}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/foobnix/pdf/SlidingTabStrip;->onViewPagerPageChanged(IF)V

    float-to-double v0, p2

    const-wide v2, 0x3fe3333333333333L    # 0.6

    cmpl-double v0, v0, v2

    if-lez v0, :cond_1

    .line 423
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/SlidingTabLayout;->updateIcons(I)V

    goto :goto_0

    .line 425
    :cond_1
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/SlidingTabLayout;->updateIcons(I)V

    .line 428
    :goto_0
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-virtual {v0}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/SlidingTabStrip;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 429
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p2

    float-to-int v0, v0

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    .line 430
    :goto_1
    iget-object v1, p0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-static {v1, p1, v0}, Lcom/foobnix/pdf/SlidingTabLayout;->-$$Nest$mscrollToTab(Lcom/foobnix/pdf/SlidingTabLayout;II)V

    .line 432
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-static {v0}, Lcom/foobnix/pdf/SlidingTabLayout;->-$$Nest$fgetmViewPagerPageChangeListener(Lcom/foobnix/pdf/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 433
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-static {v0}, Lcom/foobnix/pdf/SlidingTabLayout;->-$$Nest$fgetmViewPagerPageChangeListener(Lcom/foobnix/pdf/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;->onPageScrolled(IFI)V

    :cond_3
    :goto_2
    return-void
.end method

.method public onPageSelected(I)V
    .locals 2

    .line 448
    iget v0, p0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;->mScrollState:I

    if-nez v0, :cond_0

    .line 450
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-virtual {v0}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/foobnix/pdf/SlidingTabStrip;->onViewPagerPageChanged(IF)V

    .line 451
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/foobnix/pdf/SlidingTabLayout;->-$$Nest$mscrollToTab(Lcom/foobnix/pdf/SlidingTabLayout;II)V

    .line 454
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-static {v0}, Lcom/foobnix/pdf/SlidingTabLayout;->-$$Nest$fgetmViewPagerPageChangeListener(Lcom/foobnix/pdf/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 455
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-static {v0}, Lcom/foobnix/pdf/SlidingTabLayout;->-$$Nest$fgetmViewPagerPageChangeListener(Lcom/foobnix/pdf/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;->onPageSelected(I)V

    :cond_1
    return-void
.end method
