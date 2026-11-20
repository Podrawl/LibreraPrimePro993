.class public Lorg/ebookdroid/core/PageTreeLevel;
.super Ljava/lang/Object;
.source "PageTreeLevel.java"


# static fields
.field public static final LEVELS:[Lorg/ebookdroid/core/PageTreeLevel;

.field public static final NODES:I

.field public static final ROOT:Lorg/ebookdroid/core/PageTreeLevel;

.field public static final ZOOM_THRESHOLD:I = 0x3


# instance fields
.field public final end:I

.field public final level:I

.field public final next:Lorg/ebookdroid/core/PageTreeLevel;

.field public final prev:Lorg/ebookdroid/core/PageTreeLevel;

.field public final start:I

.field public final zoom:F


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const-wide/high16 v0, 0x4040000000000000L    # 32.0

    .line 14
    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 15
    new-instance v2, Lorg/ebookdroid/core/PageTreeLevel;

    invoke-direct {v2, v0}, Lorg/ebookdroid/core/PageTreeLevel;-><init>(I)V

    sput-object v2, Lorg/ebookdroid/core/PageTreeLevel;->ROOT:Lorg/ebookdroid/core/PageTreeLevel;

    .line 16
    new-array v0, v0, [Lorg/ebookdroid/core/PageTreeLevel;

    sput-object v0, Lorg/ebookdroid/core/PageTreeLevel;->LEVELS:[Lorg/ebookdroid/core/PageTreeLevel;

    const/4 v3, 0x0

    .line 17
    aput-object v2, v0, v3

    .line 18
    iget v0, v2, Lorg/ebookdroid/core/PageTreeLevel;->end:I

    .line 20
    iget-object v2, v2, Lorg/ebookdroid/core/PageTreeLevel;->next:Lorg/ebookdroid/core/PageTreeLevel;

    :goto_0
    if-eqz v2, :cond_0

    .line 21
    sget-object v0, Lorg/ebookdroid/core/PageTreeLevel;->LEVELS:[Lorg/ebookdroid/core/PageTreeLevel;

    add-int/lit8 v3, v1, 0x1

    aput-object v2, v0, v1

    .line 22
    iget v0, v2, Lorg/ebookdroid/core/PageTreeLevel;->end:I

    .line 20
    iget-object v2, v2, Lorg/ebookdroid/core/PageTreeLevel;->next:Lorg/ebookdroid/core/PageTreeLevel;

    move v1, v3

    goto :goto_0

    .line 24
    :cond_0
    sput v0, Lorg/ebookdroid/core/PageTreeLevel;->NODES:I

    return-void
.end method

.method private constructor <init>(I)V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput v0, p0, Lorg/ebookdroid/core/PageTreeLevel;->level:I

    const/high16 v1, 0x3f000000    # 0.5f

    .line 38
    iput v1, p0, Lorg/ebookdroid/core/PageTreeLevel;->zoom:F

    .line 39
    iput v0, p0, Lorg/ebookdroid/core/PageTreeLevel;->start:I

    const/4 v0, 0x1

    .line 40
    iput v0, p0, Lorg/ebookdroid/core/PageTreeLevel;->end:I

    const/4 v1, 0x0

    .line 42
    iput-object v1, p0, Lorg/ebookdroid/core/PageTreeLevel;->prev:Lorg/ebookdroid/core/PageTreeLevel;

    .line 43
    new-instance v1, Lorg/ebookdroid/core/PageTreeLevel;

    sub-int/2addr p1, v0

    invoke-direct {v1, p0, p1}, Lorg/ebookdroid/core/PageTreeLevel;-><init>(Lorg/ebookdroid/core/PageTreeLevel;I)V

    iput-object v1, p0, Lorg/ebookdroid/core/PageTreeLevel;->next:Lorg/ebookdroid/core/PageTreeLevel;

    return-void
.end method

.method private constructor <init>(Lorg/ebookdroid/core/PageTreeLevel;I)V
    .locals 7

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iget v0, p1, Lorg/ebookdroid/core/PageTreeLevel;->level:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/ebookdroid/core/PageTreeLevel;->level:I

    .line 48
    iget v2, p1, Lorg/ebookdroid/core/PageTreeLevel;->zoom:F

    const/high16 v3, 0x40400000    # 3.0f

    mul-float/2addr v2, v3

    iput v2, p0, Lorg/ebookdroid/core/PageTreeLevel;->zoom:F

    .line 49
    iget v2, p1, Lorg/ebookdroid/core/PageTreeLevel;->end:I

    iput v2, p0, Lorg/ebookdroid/core/PageTreeLevel;->start:I

    .line 50
    sget-object v3, Lorg/ebookdroid/core/PageTree;->splitMasks:[Landroid/graphics/RectF;

    array-length v3, v3

    int-to-double v3, v3

    int-to-double v5, v0

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    double-to-int v0, v3

    add-int/2addr v2, v0

    iput v2, p0, Lorg/ebookdroid/core/PageTreeLevel;->end:I

    .line 52
    iput-object p1, p0, Lorg/ebookdroid/core/PageTreeLevel;->prev:Lorg/ebookdroid/core/PageTreeLevel;

    if-le p2, v1, :cond_0

    .line 53
    new-instance p1, Lorg/ebookdroid/core/PageTreeLevel;

    sub-int/2addr p2, v1

    invoke-direct {p1, p0, p2}, Lorg/ebookdroid/core/PageTreeLevel;-><init>(Lorg/ebookdroid/core/PageTreeLevel;I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/ebookdroid/core/PageTreeLevel;->next:Lorg/ebookdroid/core/PageTreeLevel;

    return-void
.end method

.method public static getLevel(F)Lorg/ebookdroid/core/PageTreeLevel;
    .locals 6

    const/4 v0, 0x1

    move v1, v0

    .line 57
    :goto_0
    sget-object v2, Lorg/ebookdroid/core/PageTreeLevel;->LEVELS:[Lorg/ebookdroid/core/PageTreeLevel;

    array-length v3, v2

    if-ge v1, v3, :cond_2

    .line 58
    aget-object v3, v2, v1

    iget v4, v3, Lorg/ebookdroid/core/PageTreeLevel;->zoom:F

    cmpg-float v5, p0, v4

    if-gez v5, :cond_0

    sub-int/2addr v1, v0

    .line 59
    aget-object p0, v2, v1

    return-object p0

    :cond_0
    cmpl-float v2, p0, v4

    if-nez v2, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 64
    :cond_2
    array-length p0, v2

    sub-int/2addr p0, v0

    aget-object p0, v2, p0

    return-object p0
.end method
