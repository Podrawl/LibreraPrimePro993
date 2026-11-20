.class public Lorg/ebookdroid/core/PageTree;
.super Ljava/lang/Object;
.source "PageTree.java"


# static fields
.field static splitMasks:[Landroid/graphics/RectF;


# instance fields
.field private volatile maxNodeId:I

.field final owner:Lorg/ebookdroid/core/Page;

.field final root:Lorg/ebookdroid/core/PageTreeNode;

.field private treeNodes:[Lorg/ebookdroid/core/PageTreeNode;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v0, 0x4

    .line 13
    new-array v0, v0, [Landroid/graphics/RectF;

    new-instance v1, Landroid/graphics/RectF;

    const/4 v2, 0x0

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-direct {v1, v2, v2, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v4, 0x0

    aput-object v1, v0, v4

    new-instance v1, Landroid/graphics/RectF;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v3, v2, v4, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v5, 0x1

    aput-object v1, v0, v5

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v2, v3, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v3, v3, v4, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sput-object v0, Lorg/ebookdroid/core/PageTree;->splitMasks:[Landroid/graphics/RectF;

    return-void
.end method

.method public constructor <init>(Lorg/ebookdroid/core/Page;)V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lorg/ebookdroid/core/PageTree;->owner:Lorg/ebookdroid/core/Page;

    .line 33
    new-instance v0, Lorg/ebookdroid/core/PageTreeNode;

    invoke-direct {v0, p1}, Lorg/ebookdroid/core/PageTreeNode;-><init>(Lorg/ebookdroid/core/Page;)V

    iput-object v0, p0, Lorg/ebookdroid/core/PageTree;->root:Lorg/ebookdroid/core/PageTreeNode;

    const/4 p1, 0x1

    .line 34
    iput p1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    return-void
.end method

.method static getFirstChildId(J)I
    .locals 2

    .line 197
    sget-object v0, Lorg/ebookdroid/core/PageTree;->splitMasks:[Landroid/graphics/RectF;

    array-length v0, v0

    int-to-long v0, v0

    mul-long/2addr p0, v0

    const-wide/16 v0, 0x1

    add-long/2addr p0, v0

    long-to-int p0, p0

    return p0
.end method

.method private declared-synchronized getNodes()[Lorg/ebookdroid/core/PageTreeNode;
    .locals 3

    monitor-enter p0

    .line 38
    :try_start_0
    iget-object v0, p0, Lorg/ebookdroid/core/PageTree;->treeNodes:[Lorg/ebookdroid/core/PageTreeNode;

    if-nez v0, :cond_0

    .line 39
    sget v0, Lorg/ebookdroid/core/PageTreeLevel;->NODES:I

    new-array v0, v0, [Lorg/ebookdroid/core/PageTreeNode;

    iput-object v0, p0, Lorg/ebookdroid/core/PageTree;->treeNodes:[Lorg/ebookdroid/core/PageTreeNode;

    .line 40
    iget-object v1, p0, Lorg/ebookdroid/core/PageTree;->root:Lorg/ebookdroid/core/PageTreeNode;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 42
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/PageTree;->treeNodes:[Lorg/ebookdroid/core/PageTreeNode;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method


# virtual methods
.method public createChildren(Lorg/ebookdroid/core/PageTreeNode;)Z
    .locals 6

    .line 75
    invoke-direct {p0}, Lorg/ebookdroid/core/PageTree;->getNodes()[Lorg/ebookdroid/core/PageTreeNode;

    move-result-object v0

    .line 76
    iget v1, p1, Lorg/ebookdroid/core/PageTreeNode;->id:I

    int-to-long v1, v1

    invoke-static {v1, v2}, Lorg/ebookdroid/core/PageTree;->getFirstChildId(J)I

    move-result v1

    const/4 v2, 0x0

    .line 77
    :goto_0
    sget-object v3, Lorg/ebookdroid/core/PageTree;->splitMasks:[Landroid/graphics/RectF;

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 78
    aget-object v3, v0, v1

    if-nez v3, :cond_0

    .line 79
    new-instance v3, Lorg/ebookdroid/core/PageTreeNode;

    iget-object v4, p0, Lorg/ebookdroid/core/PageTree;->owner:Lorg/ebookdroid/core/Page;

    sget-object v5, Lorg/ebookdroid/core/PageTree;->splitMasks:[Landroid/graphics/RectF;

    aget-object v5, v5, v2

    invoke-direct {v3, v4, p1, v1, v5}, Lorg/ebookdroid/core/PageTreeNode;-><init>(Lorg/ebookdroid/core/Page;Lorg/ebookdroid/core/PageTreeNode;ILandroid/graphics/RectF;)V

    aput-object v3, v0, v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 82
    :cond_1
    iget p1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    const/4 p1, 0x1

    return p1
.end method

.method public getParent(IZ)Lorg/ebookdroid/core/PageTreeNode;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 90
    :cond_0
    iget v1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    if-lt p1, v1, :cond_1

    if-nez p2, :cond_1

    return-object v0

    .line 93
    :cond_1
    invoke-direct {p0}, Lorg/ebookdroid/core/PageTree;->getNodes()[Lorg/ebookdroid/core/PageTreeNode;

    move-result-object v0

    const/4 v1, 0x1

    sub-int/2addr p1, v1

    .line 94
    div-int/lit8 p1, p1, 0x4

    .line 95
    aget-object v2, v0, p1

    if-nez v2, :cond_2

    if-eqz p2, :cond_2

    .line 96
    invoke-virtual {p0, p1, v1}, Lorg/ebookdroid/core/PageTree;->getParent(IZ)Lorg/ebookdroid/core/PageTreeNode;

    move-result-object p2

    invoke-virtual {p0, p2}, Lorg/ebookdroid/core/PageTree;->createChildren(Lorg/ebookdroid/core/PageTreeNode;)Z

    .line 98
    :cond_2
    aget-object p1, v0, p1

    return-object p1
.end method

.method public isHiddenByChildren(Lorg/ebookdroid/core/PageTreeNode;Lorg/ebookdroid/core/ViewState;Landroid/graphics/RectF;)Z
    .locals 5

    .line 179
    iget p1, p1, Lorg/ebookdroid/core/PageTreeNode;->id:I

    int-to-long v0, p1

    invoke-static {v0, v1}, Lorg/ebookdroid/core/PageTree;->getFirstChildId(J)I

    move-result p1

    .line 180
    iget v0, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    const/4 v1, 0x0

    if-lt p1, v0, :cond_0

    return v1

    .line 183
    :cond_0
    invoke-direct {p0}, Lorg/ebookdroid/core/PageTree;->getNodes()[Lorg/ebookdroid/core/PageTreeNode;

    move-result-object v0

    .line 184
    array-length v2, v0

    sget-object v3, Lorg/ebookdroid/core/PageTree;->splitMasks:[Landroid/graphics/RectF;

    array-length v3, v3

    add-int/2addr v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    :goto_0
    if-ge p1, v2, :cond_3

    .line 185
    aget-object v3, v0, p1

    if-nez v3, :cond_1

    return v1

    .line 189
    :cond_1
    invoke-virtual {p2, v3, p3}, Lorg/ebookdroid/core/ViewState;->isNodeKeptInMemory(Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object v3, v3, Lorg/ebookdroid/core/PageTreeNode;->holder:Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

    invoke-virtual {v3}, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->hasBitmaps()Z

    move-result v3

    if-nez v3, :cond_2

    return v1

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x1

    return p1
.end method

.method public paintChildren(Lorg/ebookdroid/core/EventDraw;Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z
    .locals 5

    .line 61
    iget v0, p2, Lorg/ebookdroid/core/PageTreeNode;->id:I

    int-to-long v0, v0

    invoke-static {v0, v1}, Lorg/ebookdroid/core/PageTree;->getFirstChildId(J)I

    move-result v0

    .line 62
    iget v1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    const/4 v2, 0x1

    if-ge v0, v1, :cond_1

    .line 63
    invoke-direct {p0}, Lorg/ebookdroid/core/PageTree;->getNodes()[Lorg/ebookdroid/core/PageTreeNode;

    move-result-object v1

    .line 64
    array-length v3, v1

    sget-object v4, Lorg/ebookdroid/core/PageTree;->splitMasks:[Landroid/graphics/RectF;

    array-length v4, v4

    add-int/2addr v4, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    :goto_0
    if-ge v0, v3, :cond_1

    .line 65
    aget-object v4, v1, v0

    if-eqz v4, :cond_0

    .line 67
    invoke-virtual {p1, p2, v4, p3}, Lorg/ebookdroid/core/EventDraw;->paintChild(Lorg/ebookdroid/core/PageTreeNode;Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z

    move-result v4

    and-int/2addr v2, v4

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public process(Lorg/ebookdroid/core/IEvent;Lorg/ebookdroid/core/PageTreeLevel;Z)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p3, :cond_1

    .line 47
    iget p3, p2, Lorg/ebookdroid/core/PageTreeLevel;->start:I

    iget v1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    if-ge p3, v1, :cond_0

    goto :goto_0

    :cond_0
    return v0

    .line 48
    :cond_1
    :goto_0
    invoke-direct {p0}, Lorg/ebookdroid/core/PageTree;->getNodes()[Lorg/ebookdroid/core/PageTreeNode;

    move-result-object p3

    .line 49
    iget v1, p2, Lorg/ebookdroid/core/PageTreeLevel;->start:I

    :goto_1
    iget v2, p2, Lorg/ebookdroid/core/PageTreeLevel;->end:I

    if-ge v1, v2, :cond_3

    .line 50
    aget-object v2, p3, v1

    if-nez v2, :cond_2

    const/4 v2, 0x1

    .line 51
    invoke-virtual {p0, v1, v2}, Lorg/ebookdroid/core/PageTree;->getParent(IZ)Lorg/ebookdroid/core/PageTreeNode;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/ebookdroid/core/PageTree;->createChildren(Lorg/ebookdroid/core/PageTreeNode;)Z

    .line 53
    :cond_2
    aget-object v2, p3, v1

    invoke-interface {p1, v2}, Lorg/ebookdroid/core/IEvent;->process(Lorg/ebookdroid/core/PageTreeNode;)Z

    move-result v2

    or-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    return v0
.end method

.method public recycleAll(Ljava/util/List;Z)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/ebookdroid/common/bitmaps/Bitmaps;",
            ">;Z)Z"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 104
    iget-object p2, p0, Lorg/ebookdroid/core/PageTree;->root:Lorg/ebookdroid/core/PageTreeNode;

    invoke-virtual {p2, p1}, Lorg/ebookdroid/core/PageTreeNode;->recycle(Ljava/util/List;)Z

    move-result p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 106
    :goto_0
    iget v0, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_2

    .line 107
    invoke-direct {p0}, Lorg/ebookdroid/core/PageTree;->getNodes()[Lorg/ebookdroid/core/PageTreeNode;

    move-result-object v0

    move v2, v1

    .line 108
    :goto_1
    iget v3, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    if-ge v2, v3, :cond_2

    .line 109
    aget-object v3, v0, v2

    if-eqz v3, :cond_1

    .line 110
    invoke-virtual {v3, p1}, Lorg/ebookdroid/core/PageTreeNode;->recycle(Ljava/util/List;)Z

    move-result v3

    or-int/2addr p2, v3

    const/4 v3, 0x0

    .line 111
    aput-object v3, v0, v2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 115
    :cond_2
    iput v1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    return p2
.end method

.method public recycleChildren(Lorg/ebookdroid/core/PageTreeNode;Ljava/util/List;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ebookdroid/core/PageTreeNode;",
            "Ljava/util/List<",
            "Lorg/ebookdroid/common/bitmaps/Bitmaps;",
            ">;)Z"
        }
    .end annotation

    .line 137
    iget p1, p1, Lorg/ebookdroid/core/PageTreeNode;->id:I

    int-to-long v0, p1

    invoke-static {v0, v1}, Lorg/ebookdroid/core/PageTree;->getFirstChildId(J)I

    move-result p1

    .line 138
    iget v0, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    const/4 v1, 0x0

    if-lt p1, v0, :cond_0

    return v1

    .line 141
    :cond_0
    invoke-direct {p0}, Lorg/ebookdroid/core/PageTree;->getNodes()[Lorg/ebookdroid/core/PageTreeNode;

    move-result-object v0

    .line 142
    array-length v2, v0

    sget-object v3, Lorg/ebookdroid/core/PageTree;->splitMasks:[Landroid/graphics/RectF;

    array-length v3, v3

    add-int/2addr v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    :goto_0
    if-ge p1, v2, :cond_2

    .line 143
    aget-object v3, v0, p1

    if-eqz v3, :cond_1

    .line 144
    invoke-virtual {v3, p2}, Lorg/ebookdroid/core/PageTreeNode;->recycle(Ljava/util/List;)Z

    move-result v3

    or-int/2addr v1, v3

    const/4 v3, 0x0

    .line 145
    aput-object v3, v0, p1

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 148
    :cond_2
    iget p2, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    if-lt p1, p2, :cond_5

    .line 149
    array-length p2, v0

    if-lt p1, p2, :cond_3

    .line 150
    array-length p1, v0

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    .line 152
    :cond_3
    :goto_1
    iget p1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    if-lez p1, :cond_4

    iget p1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    aget-object p1, v0, p1

    if-nez p1, :cond_4

    .line 153
    iget p1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    goto :goto_1

    .line 155
    :cond_4
    iget p1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    :cond_5
    return v1
.end method

.method public recycleNodes(Lorg/ebookdroid/core/PageTreeLevel;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ebookdroid/core/PageTreeLevel;",
            "Ljava/util/List<",
            "Lorg/ebookdroid/common/bitmaps/Bitmaps;",
            ">;)V"
        }
    .end annotation

    .line 161
    iget v0, p1, Lorg/ebookdroid/core/PageTreeLevel;->start:I

    iget v1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    if-lt v0, v1, :cond_0

    return-void

    .line 164
    :cond_0
    invoke-direct {p0}, Lorg/ebookdroid/core/PageTree;->getNodes()[Lorg/ebookdroid/core/PageTreeNode;

    move-result-object v0

    .line 165
    iget v1, p1, Lorg/ebookdroid/core/PageTreeLevel;->start:I

    :goto_0
    iget v2, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    if-ge v1, v2, :cond_2

    .line 166
    aget-object v2, v0, v1

    if-eqz v2, :cond_1

    .line 167
    invoke-virtual {v2, p2}, Lorg/ebookdroid/core/PageTreeNode;->recycle(Ljava/util/List;)Z

    const/4 v2, 0x0

    .line 168
    aput-object v2, v0, v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 171
    :cond_2
    iget p1, p1, Lorg/ebookdroid/core/PageTreeLevel;->start:I

    iput p1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    .line 172
    :goto_1
    iget p1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    if-lez p1, :cond_3

    iget p1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    aget-object p1, v0, p1

    if-nez p1, :cond_3

    .line 173
    iget p1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    goto :goto_1

    .line 175
    :cond_3
    iget p1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/ebookdroid/core/PageTree;->maxNodeId:I

    return-void
.end method

.method public recycleParents(Lorg/ebookdroid/core/PageTreeNode;Ljava/util/List;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ebookdroid/core/PageTreeNode;",
            "Ljava/util/List<",
            "Lorg/ebookdroid/common/bitmaps/Bitmaps;",
            ">;)Z"
        }
    .end annotation

    .line 120
    iget v0, p1, Lorg/ebookdroid/core/PageTreeNode;->id:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 124
    :cond_0
    iget v0, p1, Lorg/ebookdroid/core/PageTreeNode;->id:I

    .line 125
    invoke-virtual {p0, v0, v1}, Lorg/ebookdroid/core/PageTree;->getParent(IZ)Lorg/ebookdroid/core/PageTreeNode;

    move-result-object v0

    move v2, v1

    :goto_0
    if-eqz v0, :cond_2

    .line 126
    invoke-virtual {v0, p2}, Lorg/ebookdroid/core/PageTreeNode;->recycle(Ljava/util/List;)Z

    move-result v3

    or-int/2addr v2, v3

    .line 127
    iget v0, v0, Lorg/ebookdroid/core/PageTreeNode;->id:I

    .line 128
    iget v3, p1, Lorg/ebookdroid/core/PageTreeNode;->id:I

    if-nez v3, :cond_1

    return v2

    .line 125
    :cond_1
    invoke-virtual {p0, v0, v1}, Lorg/ebookdroid/core/PageTree;->getParent(IZ)Lorg/ebookdroid/core/PageTreeNode;

    move-result-object v0

    goto :goto_0

    :cond_2
    return v2
.end method
