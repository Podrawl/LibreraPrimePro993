.class public Lorg/ebookdroid/core/PageTreeNodeComparator;
.super Ljava/lang/Object;
.source "PageTreeNodeComparator.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/ebookdroid/core/PageTreeNode;",
        ">;"
    }
.end annotation


# instance fields
.field final viewState:Lorg/ebookdroid/core/ViewState;


# direct methods
.method public constructor <init>(Lorg/ebookdroid/core/ViewState;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lorg/ebookdroid/core/PageTreeNodeComparator;->viewState:Lorg/ebookdroid/core/ViewState;

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 7
    check-cast p1, Lorg/ebookdroid/core/PageTreeNode;

    check-cast p2, Lorg/ebookdroid/core/PageTreeNode;

    invoke-virtual {p0, p1, p2}, Lorg/ebookdroid/core/PageTreeNodeComparator;->compare(Lorg/ebookdroid/core/PageTreeNode;Lorg/ebookdroid/core/PageTreeNode;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/ebookdroid/core/PageTreeNode;Lorg/ebookdroid/core/PageTreeNode;)I
    .locals 2

    .line 54
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNodeComparator;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v1, p1, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/ViewState;->getBounds(Lorg/ebookdroid/core/Page;)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/ebookdroid/core/ViewState;->isNodeVisible(Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z

    move-result p1

    .line 55
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNodeComparator;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v1, p2, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/ViewState;->getBounds(Lorg/ebookdroid/core/Page;)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Lorg/ebookdroid/core/ViewState;->isNodeVisible(Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z

    move-result p2

    if-eqz p1, :cond_0

    if-nez p2, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    if-nez p1, :cond_1

    if-eqz p2, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public compare1(Lorg/ebookdroid/core/PageTreeNode;Lorg/ebookdroid/core/PageTreeNode;)I
    .locals 7

    .line 16
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNodeComparator;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v0, v0, Lorg/ebookdroid/core/ViewState;->pages:Lorg/ebookdroid/core/ViewState$Pages;

    iget v0, v0, Lorg/ebookdroid/core/ViewState$Pages;->currentIndex:I

    .line 17
    iget-object v1, p1, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object v1, v1, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v1, v1, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    .line 18
    iget-object v2, p2, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object v2, v2, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v2, v2, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    .line 20
    iget-object v3, p0, Lorg/ebookdroid/core/PageTreeNodeComparator;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v4, p1, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    invoke-virtual {v3, v4}, Lorg/ebookdroid/core/ViewState;->getBounds(Lorg/ebookdroid/core/Page;)Landroid/graphics/RectF;

    move-result-object v4

    invoke-virtual {v3, p1, v4}, Lorg/ebookdroid/core/ViewState;->isNodeVisible(Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z

    move-result v3

    .line 21
    iget-object v4, p0, Lorg/ebookdroid/core/PageTreeNodeComparator;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v5, p2, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    invoke-virtual {v4, v5}, Lorg/ebookdroid/core/ViewState;->getBounds(Lorg/ebookdroid/core/Page;)Landroid/graphics/RectF;

    move-result-object v5

    invoke-virtual {v4, p2, v5}, Lorg/ebookdroid/core/ViewState;->isNodeVisible(Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z

    move-result v4

    .line 23
    iget-object v5, p1, Lorg/ebookdroid/core/PageTreeNode;->pageSliceBounds:Landroid/graphics/RectF;

    .line 24
    iget-object v6, p2, Lorg/ebookdroid/core/PageTreeNode;->pageSliceBounds:Landroid/graphics/RectF;

    if-ne v1, v0, :cond_1

    if-ne v2, v0, :cond_1

    .line 29
    iget p1, v5, Landroid/graphics/RectF;->top:F

    iget p2, v6, Landroid/graphics/RectF;->top:F

    invoke-static {p1, p2}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    if-nez p1, :cond_0

    .line 31
    iget p1, v5, Landroid/graphics/RectF;->left:F

    iget p2, v6, Landroid/graphics/RectF;->left:F

    invoke-static {p1, p2}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    :cond_0
    return p1

    :cond_1
    if-eqz v3, :cond_2

    if-nez v4, :cond_2

    const/4 p1, -0x1

    return p1

    :cond_2
    if-nez v3, :cond_3

    if-eqz v4, :cond_3

    const/4 p1, 0x1

    return p1

    :cond_3
    int-to-float v1, v1

    .line 38
    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    add-float/2addr v3, v1

    int-to-float v0, v0

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v0, v4

    sub-float/2addr v3, v0

    int-to-float v2, v2

    .line 39
    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    add-float/2addr v4, v2

    sub-float/2addr v4, v0

    .line 40
    iget-object p1, p1, Lorg/ebookdroid/core/PageTreeNode;->level:Lorg/ebookdroid/core/PageTreeLevel;

    iget p1, p1, Lorg/ebookdroid/core/PageTreeLevel;->zoom:F

    mul-float/2addr v3, p1

    float-to-int p1, v3

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    .line 41
    iget-object p2, p2, Lorg/ebookdroid/core/PageTreeNode;->level:Lorg/ebookdroid/core/PageTreeLevel;

    iget p2, p2, Lorg/ebookdroid/core/PageTreeLevel;->zoom:F

    mul-float/2addr v4, p2

    float-to-int p2, v4

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    .line 42
    invoke-static {p1, p2}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    if-nez p1, :cond_4

    .line 44
    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    neg-int p1, p1

    :cond_4
    return p1
.end method
