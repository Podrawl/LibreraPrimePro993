.class public Lcom/foobnix/pdf/search/view/RtlViewPager;
.super Landroidx/viewpager/widget/ViewPager;
.source "RtlViewPager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;,
        Lcom/foobnix/pdf/search/view/RtlViewPager$RevalidateIndicesOnContentChange;,
        Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;
    }
.end annotation


# instance fields
.field private dataSetObserver:Landroid/database/DataSetObserver;

.field private final reverseOnPageChangeListeners:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;",
            "Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private suppressOnPageChangeListeners:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetsuppressOnPageChangeListeners(Lcom/foobnix/pdf/search/view/RtlViewPager;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/foobnix/pdf/search/view/RtlViewPager;->suppressOnPageChangeListeners:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$msetCurrentItemWithoutNotification(Lcom/foobnix/pdf/search/view/RtlViewPager;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/view/RtlViewPager;->setCurrentItemWithoutNotification(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 47
    invoke-direct {p0, p1}, Landroidx/viewpager/widget/ViewPager;-><init>(Landroid/content/Context;)V

    .line 48
    new-instance p1, Landroidx/collection/ArrayMap;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroidx/collection/ArrayMap;-><init>(I)V

    iput-object p1, p0, Lcom/foobnix/pdf/search/view/RtlViewPager;->reverseOnPageChangeListeners:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2}, Landroidx/viewpager/widget/ViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 53
    new-instance p1, Landroidx/collection/ArrayMap;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroidx/collection/ArrayMap;-><init>(I)V

    iput-object p1, p0, Lcom/foobnix/pdf/search/view/RtlViewPager;->reverseOnPageChangeListeners:Ljava/util/Map;

    return-void
.end method

.method private convert(I)I
    .locals 1

    if-ltz p1, :cond_1

    .line 108
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/view/RtlViewPager;->isRtl()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 109
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/view/RtlViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/view/RtlViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    sub-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x1

    return v0

    :cond_1
    return p1
.end method

.method private registerRtlDataSetObserver(Landroidx/viewpager/widget/PagerAdapter;)V
    .locals 3

    .line 69
    instance-of v0, p1, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/pdf/search/view/RtlViewPager;->dataSetObserver:Landroid/database/DataSetObserver;

    if-nez v0, :cond_0

    .line 70
    new-instance v0, Lcom/foobnix/pdf/search/view/RtlViewPager$RevalidateIndicesOnContentChange;

    move-object v1, p1

    check-cast v1, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/foobnix/pdf/search/view/RtlViewPager$RevalidateIndicesOnContentChange;-><init>(Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;Lcom/foobnix/pdf/search/view/RtlViewPager-IA;)V

    iput-object v0, p0, Lcom/foobnix/pdf/search/view/RtlViewPager;->dataSetObserver:Landroid/database/DataSetObserver;

    .line 71
    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/PagerAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 72
    invoke-static {v1}, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;->-$$Nest$mrevalidateIndices(Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;)V

    :cond_0
    return-void
.end method

.method private setCurrentItemWithoutNotification(I)V
    .locals 1

    const/4 v0, 0x1

    .line 142
    iput-boolean v0, p0, Lcom/foobnix/pdf/search/view/RtlViewPager;->suppressOnPageChangeListeners:Z

    const/4 v0, 0x0

    .line 143
    invoke-virtual {p0, p1, v0}, Lcom/foobnix/pdf/search/view/RtlViewPager;->setCurrentItem(IZ)V

    .line 144
    iput-boolean v0, p0, Lcom/foobnix/pdf/search/view/RtlViewPager;->suppressOnPageChangeListeners:Z

    return-void
.end method

.method private unregisterRtlDataSetObserver()V
    .locals 2

    .line 77
    invoke-super {p0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    .line 79
    instance-of v1, v0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/foobnix/pdf/search/view/RtlViewPager;->dataSetObserver:Landroid/database/DataSetObserver;

    if-eqz v1, :cond_0

    .line 80
    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/PagerAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    const/4 v0, 0x0

    .line 81
    iput-object v0, p0, Lcom/foobnix/pdf/search/view/RtlViewPager;->dataSetObserver:Landroid/database/DataSetObserver;

    :cond_0
    return-void
.end method


# virtual methods
.method public addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V
    .locals 2

    .line 153
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/view/RtlViewPager;->isRtl()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 154
    new-instance v0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseOnPageChangeListener;-><init>(Lcom/foobnix/pdf/search/view/RtlViewPager;Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;Lcom/foobnix/pdf/search/view/RtlViewPager-IA;)V

    .line 155
    iget-object v1, p0, Lcom/foobnix/pdf/search/view/RtlViewPager;->reverseOnPageChangeListeners:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, v0

    .line 158
    :cond_0
    invoke-super {p0, p1}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method public fakeDragBy(F)V
    .locals 1

    .line 123
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/view/RtlViewPager;->isRtl()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    neg-float p1, p1

    :goto_0
    invoke-super {p0, p1}, Landroidx/viewpager/widget/ViewPager;->fakeDragBy(F)V

    return-void
.end method

.method public getAdapter()Landroidx/viewpager/widget/PagerAdapter;
    .locals 2

    .line 117
    invoke-super {p0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    .line 118
    instance-of v1, v0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;->getInnerAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public getCurrentItem()I
    .locals 1

    .line 104
    invoke-super {p0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/foobnix/pdf/search/view/RtlViewPager;->convert(I)I

    move-result v0

    return v0
.end method

.method protected isRtl()Z
    .locals 2

    .line 148
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Landroidx/core/text/TextUtilsCompat;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 58
    invoke-super {p0}, Landroidx/viewpager/widget/ViewPager;->onAttachedToWindow()V

    .line 59
    invoke-super {p0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/foobnix/pdf/search/view/RtlViewPager;->registerRtlDataSetObserver(Landroidx/viewpager/widget/PagerAdapter;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/RtlViewPager;->unregisterRtlDataSetObserver()V

    .line 65
    invoke-super {p0}, Landroidx/viewpager/widget/ViewPager;->onDetachedFromWindow()V

    return-void
.end method

.method public removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V
    .locals 1

    .line 163
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/view/RtlViewPager;->isRtl()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 164
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/RtlViewPager;->reverseOnPageChangeListeners:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    .line 166
    :cond_0
    invoke-super {p0, p1}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method public setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V
    .locals 3

    .line 128
    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/RtlViewPager;->unregisterRtlDataSetObserver()V

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 130
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/view/RtlViewPager;->isRtl()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    if-eqz v1, :cond_1

    .line 132
    new-instance v2, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;

    invoke-direct {v2, p0, p1}, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;-><init>(Lcom/foobnix/pdf/search/view/RtlViewPager;Landroidx/viewpager/widget/PagerAdapter;)V

    .line 133
    invoke-direct {p0, v2}, Lcom/foobnix/pdf/search/view/RtlViewPager;->registerRtlDataSetObserver(Landroidx/viewpager/widget/PagerAdapter;)V

    move-object p1, v2

    .line 135
    :cond_1
    invoke-super {p0, p1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    if-eqz v1, :cond_2

    .line 137
    invoke-direct {p0, v0}, Lcom/foobnix/pdf/search/view/RtlViewPager;->setCurrentItemWithoutNotification(I)V

    :cond_2
    return-void
.end method

.method public setCurrentItem(I)V
    .locals 0

    if-gtz p1, :cond_0

    const/4 p1, 0x0

    .line 99
    :cond_0
    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/view/RtlViewPager;->convert(I)I

    move-result p1

    invoke-super {p0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method

.method public setCurrentItem(IZ)V
    .locals 0

    .line 88
    :try_start_0
    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/view/RtlViewPager;->convert(I)I

    move-result p1

    invoke-super {p0, p1, p2}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 p2, 0x0

    .line 90
    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method
