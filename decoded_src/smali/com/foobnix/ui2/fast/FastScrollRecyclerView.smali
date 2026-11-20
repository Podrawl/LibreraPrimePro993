.class public Lcom/foobnix/ui2/fast/FastScrollRecyclerView;
.super Landroidx/recyclerview/widget/RecyclerView;
.source "FastScrollRecyclerView.java"


# instance fields
.field private mFastScroller:Lcom/foobnix/ui2/fast/FastScroller;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 35
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, p1, v0}, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->layout(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 37
    new-instance p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, v0, v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 42
    invoke-direct {p0, p1, p2, v0}, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 47
    invoke-direct {p0, p1, p2}, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->layout(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private layout(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 176
    new-instance v0, Lcom/foobnix/ui2/fast/FastScroller;

    invoke-direct {v0, p1, p2}, Lcom/foobnix/ui2/fast/FastScroller;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->mFastScroller:Lcom/foobnix/ui2/fast/FastScroller;

    return-void
.end method


# virtual methods
.method public myConfiguration()V
    .locals 1

    .line 63
    sget v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->setBubbleColor(I)V

    .line 64
    sget v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->setTrackColor(I)V

    .line 65
    sget v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->setHandleColor(I)V

    const/4 v0, -0x1

    .line 66
    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->setBubbleTextColor(I)V

    const/4 v0, 0x0

    .line 67
    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->setTrackVisible(Z)V

    const/4 v0, 0x1

    .line 68
    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->setHideScrollbar(Z)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 153
    invoke-super {p0}, Landroidx/recyclerview/widget/RecyclerView;->onAttachedToWindow()V

    .line 155
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->mFastScroller:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-virtual {v0, p0}, Lcom/foobnix/ui2/fast/FastScroller;->attachRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 157
    invoke-virtual {p0}, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 159
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    .line 160
    check-cast v0, Landroid/view/ViewGroup;

    .line 161
    iget-object v1, p0, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->mFastScroller:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 162
    iget-object v1, p0, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->mFastScroller:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-virtual {v1, v0}, Lcom/foobnix/ui2/fast/FastScroller;->setLayoutParams(Landroid/view/ViewGroup;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 165
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->mFastScroller:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fast/FastScroller;->detachRecyclerView()V

    .line 172
    invoke-super {p0}, Landroidx/recyclerview/widget/RecyclerView;->onDetachedFromWindow()V

    return-void
.end method

.method public setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    .locals 1

    .line 53
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 55
    instance-of v0, p1, Lcom/foobnix/ui2/fast/FastScroller$SectionIndexer;

    if-eqz v0, :cond_0

    .line 56
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->mFastScroller:Lcom/foobnix/ui2/fast/FastScroller;

    check-cast p1, Lcom/foobnix/ui2/fast/FastScroller$SectionIndexer;

    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->setSectionIndexer(Lcom/foobnix/ui2/fast/FastScroller$SectionIndexer;)V

    return-void

    .line 58
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->mFastScroller:Lcom/foobnix/ui2/fast/FastScroller;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/fast/FastScroller;->setSectionIndexer(Lcom/foobnix/ui2/fast/FastScroller$SectionIndexer;)V

    return-void
.end method

.method public setBubbleColor(I)V
    .locals 1

    .line 128
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->mFastScroller:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->setBubbleColor(I)V

    return-void
.end method

.method public setBubbleTextColor(I)V
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->mFastScroller:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->setBubbleTextColor(I)V

    return-void
.end method

.method public setFastScrollEnabled(Z)V
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->mFastScroller:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->setEnabled(Z)V

    return-void
.end method

.method public setFastScrollStateChangeListener(Lcom/foobnix/ui2/fast/FastScrollStateChangeListener;)V
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->mFastScroller:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->setFastScrollStateChangeListener(Lcom/foobnix/ui2/fast/FastScrollStateChangeListener;)V

    return-void
.end method

.method public setHandleColor(I)V
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->mFastScroller:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->setHandleColor(I)V

    return-void
.end method

.method public setHideScrollbar(Z)V
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->mFastScroller:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->setHideScrollbar(Z)V

    return-void
.end method

.method public setTrackColor(I)V
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->mFastScroller:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->setTrackColor(I)V

    return-void
.end method

.method public setTrackVisible(Z)V
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->mFastScroller:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/fast/FastScroller;->setTrackVisible(Z)V

    return-void
.end method
