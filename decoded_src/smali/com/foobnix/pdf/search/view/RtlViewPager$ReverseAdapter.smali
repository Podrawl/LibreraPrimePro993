.class Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;
.super Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;
.source "RtlViewPager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/search/view/RtlViewPager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReverseAdapter"
.end annotation


# instance fields
.field private lastCount:I

.field final synthetic this$0:Lcom/foobnix/pdf/search/view/RtlViewPager;


# direct methods
.method static bridge synthetic -$$Nest$mrevalidateIndices(Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;)V
    .locals 0

    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;->revalidateIndices()V

    return-void
.end method

.method public constructor <init>(Lcom/foobnix/pdf/search/view/RtlViewPager;Landroidx/viewpager/widget/PagerAdapter;)V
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

    .line 173
    iput-object p1, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;->this$0:Lcom/foobnix/pdf/search/view/RtlViewPager;

    .line 174
    invoke-direct {p0, p2}, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;-><init>(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 175
    invoke-virtual {p2}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;->lastCount:I

    return-void
.end method

.method private revalidateIndices()V
    .locals 4

    .line 218
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;->getCount()I

    move-result v0

    .line 219
    iget v1, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;->lastCount:I

    if-eq v0, v1, :cond_0

    .line 220
    iget-object v2, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;->this$0:Lcom/foobnix/pdf/search/view/RtlViewPager;

    add-int/lit8 v1, v1, -0x1

    const/4 v3, 0x0

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v2, v1}, Lcom/foobnix/pdf/search/view/RtlViewPager;->-$$Nest$msetCurrentItemWithoutNotification(Lcom/foobnix/pdf/search/view/RtlViewPager;I)V

    .line 221
    iput v0, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;->lastCount:I

    :cond_0
    return-void
.end method

.method private reverse(I)I
    .locals 1

    .line 214
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;->getCount()I

    move-result v0

    sub-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x1

    return v0
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 1

    .line 202
    :try_start_0
    invoke-direct {p0, p2}, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;->reverse(I)I

    move-result v0

    invoke-super {p0, p1, v0, p3}, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 204
    :catch_0
    invoke-super {p0, p1, p2, p3}, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    return-void
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 0

    .line 190
    invoke-super {p0, p1}, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->getItemPosition(Ljava/lang/Object;)I

    move-result p1

    if-gez p1, :cond_0

    return p1

    .line 191
    :cond_0
    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;->reverse(I)I

    move-result p1

    return p1
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .locals 0

    .line 180
    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;->reverse(I)I

    move-result p1

    invoke-super {p0, p1}, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->getPageTitle(I)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public getPageWidth(I)F
    .locals 0

    .line 185
    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;->reverse(I)I

    move-result p1

    invoke-super {p0, p1}, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->getPageWidth(I)F

    move-result p1

    return p1
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 0

    .line 196
    invoke-direct {p0, p2}, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;->reverse(I)I

    move-result p2

    invoke-super {p0, p1, p2}, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 1

    .line 210
    iget v0, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;->lastCount:I

    sub-int/2addr v0, p2

    add-int/lit8 v0, v0, -0x1

    invoke-super {p0, p1, v0, p3}, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    return-void
.end method
