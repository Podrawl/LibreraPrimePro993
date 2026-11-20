.class Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;
.super Ljava/lang/Object;
.source "RtlViewPager.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/search/view/RtlViewPager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReverseOnPageChangeListener"
.end annotation


# instance fields
.field private final original:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

.field private pagerPosition:I

.field final synthetic this$0:Lcom/foobnix/pdf/search/view/RtlViewPager;


# direct methods
.method private constructor <init>(Lcom/foobnix/pdf/search/view/RtlViewPager;Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 247
    iput-object p1, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;->this$0:Lcom/foobnix/pdf/search/view/RtlViewPager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    .line 243
    iput p1, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;->pagerPosition:I

    .line 248
    iput-object p2, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;->original:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    return-void
.end method

.method synthetic constructor <init>(Lcom/foobnix/pdf/search/view/RtlViewPager;Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;Lcom/foobnix/pdf/search/view/RtlViewPager-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;-><init>(Lcom/foobnix/pdf/search/view/RtlViewPager;Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method private reverse(I)I
    .locals 1

    .line 280
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;->this$0:Lcom/foobnix/pdf/search/view/RtlViewPager;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/view/RtlViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    if-nez v0, :cond_0

    return p1

    .line 281
    :cond_0
    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    sub-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x1

    return v0
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 1

    .line 274
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;->this$0:Lcom/foobnix/pdf/search/view/RtlViewPager;

    invoke-static {v0}, Lcom/foobnix/pdf/search/view/RtlViewPager;->-$$Nest$fgetsuppressOnPageChangeListeners(Lcom/foobnix/pdf/search/view/RtlViewPager;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 275
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;->original:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-interface {v0, p1}, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;->onPageScrollStateChanged(I)V

    :cond_0
    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 2

    .line 253
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;->this$0:Lcom/foobnix/pdf/search/view/RtlViewPager;

    invoke-static {v0}, Lcom/foobnix/pdf/search/view/RtlViewPager;->-$$Nest$fgetsuppressOnPageChangeListeners(Lcom/foobnix/pdf/search/view/RtlViewPager;)Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-nez v0, :cond_0

    if-nez p3, :cond_0

    .line 256
    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;->reverse(I)I

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;->pagerPosition:I

    goto :goto_0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    .line 258
    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;->reverse(I)I

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;->pagerPosition:I

    .line 261
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;->original:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    iget v1, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;->pagerPosition:I

    if-lez v0, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p2, v0, p2

    :cond_1
    invoke-interface {p1, v1, p2, p3}, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;->onPageScrolled(IFI)V

    :cond_2
    return-void
.end method

.method public onPageSelected(I)V
    .locals 1

    .line 267
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;->this$0:Lcom/foobnix/pdf/search/view/RtlViewPager;

    invoke-static {v0}, Lcom/foobnix/pdf/search/view/RtlViewPager;->-$$Nest$fgetsuppressOnPageChangeListeners(Lcom/foobnix/pdf/search/view/RtlViewPager;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 268
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;->original:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;->reverse(I)I

    move-result p1

    invoke-interface {v0, p1}, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;->onPageSelected(I)V

    :cond_0
    return-void
.end method
