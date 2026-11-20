.class public Lorg/ebookdroid/core/crop/PageCropper2;
.super Ljava/lang/Object;
.source "PageCropper2.java"


# static fields
.field private static BITMAP:Landroid/graphics/Bitmap; = null

.field public static final BMP_SIZE:I = 0x190

.field private static CENTER:Lorg/ebookdroid/common/bitmaps/RawBitmap; = null

.field private static HLINE:Lorg/ebookdroid/common/bitmaps/RawBitmap; = null

.field private static final H_LINE_SIZE:I = 0x5

.field private static final LINE_MARGIN:I = 0x14

.field private static final RECT:Landroid/graphics/Rect;

.field private static VLINE:Lorg/ebookdroid/common/bitmaps/RawBitmap; = null

.field private static final V_LINE_SIZE:I = 0x5

.field private static final WHITE_THRESHOLD:D = 0.005


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 25
    new-instance v0, Lorg/ebookdroid/common/bitmaps/RawBitmap;

    const/4 v1, 0x5

    const/16 v2, 0x168

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lorg/ebookdroid/common/bitmaps/RawBitmap;-><init>(IIZ)V

    sput-object v0, Lorg/ebookdroid/core/crop/PageCropper2;->VLINE:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    .line 26
    new-instance v0, Lorg/ebookdroid/common/bitmaps/RawBitmap;

    invoke-direct {v0, v2, v1, v3}, Lorg/ebookdroid/common/bitmaps/RawBitmap;-><init>(IIZ)V

    sput-object v0, Lorg/ebookdroid/core/crop/PageCropper2;->HLINE:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    .line 28
    new-instance v0, Lorg/ebookdroid/common/bitmaps/RawBitmap;

    const/16 v1, 0x50

    invoke-direct {v0, v1, v1, v3}, Lorg/ebookdroid/common/bitmaps/RawBitmap;-><init>(IIZ)V

    sput-object v0, Lorg/ebookdroid/core/crop/PageCropper2;->CENTER:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    .line 30
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0x190

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lorg/ebookdroid/core/crop/PageCropper2;->BITMAP:Landroid/graphics/Bitmap;

    .line 32
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, v3, v3, v1, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    sput-object v0, Lorg/ebookdroid/core/crop/PageCropper2;->RECT:Landroid/graphics/Rect;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static calculateAvgLum()F
    .locals 6

    .line 148
    sget-object v0, Lorg/ebookdroid/core/crop/PageCropper2;->CENTER:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    sget-object v1, Lorg/ebookdroid/core/crop/PageCropper2;->BITMAP:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->getWidth()I

    move-result v4

    sget-object v2, Lorg/ebookdroid/core/crop/PageCropper2;->CENTER:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    invoke-virtual {v2}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->getHeight()I

    move-result v5

    const/16 v2, 0xa0

    const/16 v3, 0xa0

    invoke-virtual/range {v0 .. v5}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->retrieve(Landroid/graphics/Bitmap;IIII)V

    .line 149
    sget-object v0, Lorg/ebookdroid/core/crop/PageCropper2;->CENTER:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    invoke-virtual {v0}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->getPixels()[I

    move-result-object v0

    .line 150
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget v4, v0, v3

    .line 151
    invoke-static {v4}, Lorg/ebookdroid/core/crop/PageCropper2;->getLum(I)F

    move-result v4

    add-float/2addr v2, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 154
    :cond_0
    array-length v0, v0

    int-to-float v0, v0

    div-float/2addr v2, v0

    return v2
.end method

.method private static getBottomBound(F)F
    .locals 10

    .line 94
    sget-object v0, Lorg/ebookdroid/core/crop/PageCropper2;->BITMAP:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x3

    .line 97
    sget-object v1, Lorg/ebookdroid/core/crop/PageCropper2;->RECT:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v1, v1, -0x5

    const/4 v2, 0x0

    move v6, v1

    move v1, v2

    :goto_0
    sget-object v9, Lorg/ebookdroid/core/crop/PageCropper2;->RECT:Landroid/graphics/Rect;

    iget v3, v9, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v3, v0

    if-le v6, v3, :cond_2

    .line 98
    sget-object v3, Lorg/ebookdroid/core/crop/PageCropper2;->HLINE:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    sget-object v4, Lorg/ebookdroid/core/crop/PageCropper2;->BITMAP:Landroid/graphics/Bitmap;

    iget v5, v9, Landroid/graphics/Rect;->left:I

    add-int/lit8 v5, v5, 0x14

    sget-object v7, Lorg/ebookdroid/core/crop/PageCropper2;->HLINE:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    invoke-virtual {v7}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->getWidth()I

    move-result v7

    const/4 v8, 0x5

    invoke-virtual/range {v3 .. v8}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->retrieve(Landroid/graphics/Bitmap;IIII)V

    .line 99
    sget-object v3, Lorg/ebookdroid/core/crop/PageCropper2;->HLINE:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    invoke-static {v3, p0}, Lorg/ebookdroid/core/crop/PageCropper2;->isRectWhite(Lorg/ebookdroid/common/bitmaps/RawBitmap;F)Z

    move-result v3

    if-eqz v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_0
    const/4 v3, 0x1

    if-lt v1, v3, :cond_1

    .line 104
    iget p0, v9, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v6, v6, 0xa

    invoke-static {p0, v6}, Ljava/lang/Math;->min(II)I

    move-result p0

    iget v0, v9, Landroid/graphics/Rect;->top:I

    sub-int/2addr p0, v0

    int-to-float p0, p0

    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v0

    :goto_1
    int-to-float v0, v0

    div-float/2addr p0, v0

    return p0

    :cond_1
    move v1, v2

    :goto_2
    add-int/lit8 v6, v6, -0x5

    goto :goto_0

    :cond_2
    if-lez v1, :cond_3

    .line 109
    iget p0, v9, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v6, v6, 0xa

    invoke-static {p0, v6}, Ljava/lang/Math;->min(II)I

    move-result p0

    iget v0, v9, Landroid/graphics/Rect;->top:I

    sub-int/2addr p0, v0

    int-to-float p0, p0

    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v0

    goto :goto_1

    :cond_3
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method

.method public static getCropBounds(Lorg/ebookdroid/common/bitmaps/BitmapRef;Landroid/graphics/Rect;Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 4

    .line 38
    new-instance v0, Landroid/graphics/Canvas;

    sget-object v1, Lorg/ebookdroid/core/crop/PageCropper2;->BITMAP:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 39
    invoke-virtual {p0}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    sget-object v1, Lorg/ebookdroid/core/crop/PageCropper2;->RECT:Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-virtual {v0, p0, p1, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 41
    invoke-static {}, Lorg/ebookdroid/core/crop/PageCropper2;->calculateAvgLum()F

    move-result p0

    .line 43
    invoke-static {p0}, Lorg/ebookdroid/core/crop/PageCropper2;->getLeftBound(F)F

    move-result p1

    .line 44
    invoke-static {p0}, Lorg/ebookdroid/core/crop/PageCropper2;->getRightBound(F)F

    move-result v0

    .line 45
    invoke-static {p0}, Lorg/ebookdroid/core/crop/PageCropper2;->getTopBound(F)F

    move-result v1

    .line 46
    invoke-static {p0}, Lorg/ebookdroid/core/crop/PageCropper2;->getBottomBound(F)F

    move-result p0

    .line 48
    new-instance v2, Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float/2addr p1, v3

    iget v3, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr p1, v3

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float/2addr v1, v3

    iget v3, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, v3

    .line 49
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float/2addr v0, v3

    iget v3, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, v3

    .line 50
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float/2addr p0, v3

    iget p2, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr p0, p2

    invoke-direct {v2, p1, v1, v0, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v2
.end method

.method private static getLeftBound(F)F
    .locals 10

    .line 54
    sget-object v0, Lorg/ebookdroid/core/crop/PageCropper2;->BITMAP:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x3

    .line 58
    sget-object v1, Lorg/ebookdroid/core/crop/PageCropper2;->RECT:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    const/4 v2, 0x0

    move v5, v1

    move v1, v2

    :goto_0
    sget-object v9, Lorg/ebookdroid/core/crop/PageCropper2;->RECT:Landroid/graphics/Rect;

    iget v3, v9, Landroid/graphics/Rect;->left:I

    add-int/2addr v3, v0

    if-ge v5, v3, :cond_2

    .line 59
    sget-object v3, Lorg/ebookdroid/core/crop/PageCropper2;->VLINE:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    sget-object v4, Lorg/ebookdroid/core/crop/PageCropper2;->BITMAP:Landroid/graphics/Bitmap;

    iget v6, v9, Landroid/graphics/Rect;->top:I

    add-int/lit8 v6, v6, 0x14

    sget-object v7, Lorg/ebookdroid/core/crop/PageCropper2;->VLINE:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    invoke-virtual {v7}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->getHeight()I

    move-result v8

    const/4 v7, 0x5

    invoke-virtual/range {v3 .. v8}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->retrieve(Landroid/graphics/Bitmap;IIII)V

    .line 60
    sget-object v3, Lorg/ebookdroid/core/crop/PageCropper2;->VLINE:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    invoke-static {v3, p0}, Lorg/ebookdroid/core/crop/PageCropper2;->isRectWhite(Lorg/ebookdroid/common/bitmaps/RawBitmap;F)Z

    move-result v3

    if-eqz v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_0
    const/4 v3, 0x1

    if-lt v1, v3, :cond_1

    .line 65
    iget p0, v9, Landroid/graphics/Rect;->left:I

    add-int/lit8 v5, v5, -0x5

    invoke-static {p0, v5}, Ljava/lang/Math;->max(II)I

    move-result p0

    iget v0, v9, Landroid/graphics/Rect;->left:I

    sub-int/2addr p0, v0

    int-to-float p0, p0

    invoke-virtual {v9}, Landroid/graphics/Rect;->width()I

    move-result v0

    :goto_1
    int-to-float v0, v0

    div-float/2addr p0, v0

    return p0

    :cond_1
    move v1, v2

    :goto_2
    add-int/lit8 v5, v5, 0x5

    goto :goto_0

    :cond_2
    if-lez v1, :cond_3

    .line 70
    iget p0, v9, Landroid/graphics/Rect;->left:I

    add-int/lit8 v5, v5, -0x5

    invoke-static {p0, v5}, Ljava/lang/Math;->max(II)I

    move-result p0

    iget v0, v9, Landroid/graphics/Rect;->left:I

    sub-int/2addr p0, v0

    int-to-float p0, p0

    invoke-virtual {v9}, Landroid/graphics/Rect;->width()I

    move-result v0

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method private static getLum(I)F
    .locals 3

    const/high16 v0, 0xff0000

    and-int/2addr v0, p0

    shr-int/lit8 v0, v0, 0x10

    const v1, 0xff00

    and-int/2addr v1, p0

    shr-int/lit8 v1, v1, 0x8

    and-int/lit16 p0, p0, 0xff

    .line 162
    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 163
    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    add-int/2addr v2, p0

    .line 164
    div-int/lit8 v2, v2, 0x2

    int-to-float p0, v2

    return p0
.end method

.method private static getRightBound(F)F
    .locals 10

    .line 113
    sget-object v0, Lorg/ebookdroid/core/crop/PageCropper2;->BITMAP:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x3

    .line 117
    sget-object v1, Lorg/ebookdroid/core/crop/PageCropper2;->RECT:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    add-int/lit8 v1, v1, -0x5

    const/4 v2, 0x0

    move v5, v1

    move v1, v2

    :goto_0
    sget-object v9, Lorg/ebookdroid/core/crop/PageCropper2;->RECT:Landroid/graphics/Rect;

    iget v3, v9, Landroid/graphics/Rect;->right:I

    sub-int/2addr v3, v0

    if-le v5, v3, :cond_2

    .line 118
    sget-object v3, Lorg/ebookdroid/core/crop/PageCropper2;->VLINE:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    sget-object v4, Lorg/ebookdroid/core/crop/PageCropper2;->BITMAP:Landroid/graphics/Bitmap;

    iget v6, v9, Landroid/graphics/Rect;->top:I

    add-int/lit8 v6, v6, 0x14

    sget-object v7, Lorg/ebookdroid/core/crop/PageCropper2;->VLINE:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    invoke-virtual {v7}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->getHeight()I

    move-result v8

    const/4 v7, 0x5

    invoke-virtual/range {v3 .. v8}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->retrieve(Landroid/graphics/Bitmap;IIII)V

    .line 119
    sget-object v3, Lorg/ebookdroid/core/crop/PageCropper2;->VLINE:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    invoke-static {v3, p0}, Lorg/ebookdroid/core/crop/PageCropper2;->isRectWhite(Lorg/ebookdroid/common/bitmaps/RawBitmap;F)Z

    move-result v3

    if-eqz v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_0
    const/4 v3, 0x1

    if-lt v1, v3, :cond_1

    .line 124
    iget p0, v9, Landroid/graphics/Rect;->right:I

    add-int/lit8 v5, v5, 0xa

    invoke-static {p0, v5}, Ljava/lang/Math;->min(II)I

    move-result p0

    iget v0, v9, Landroid/graphics/Rect;->left:I

    sub-int/2addr p0, v0

    int-to-float p0, p0

    invoke-virtual {v9}, Landroid/graphics/Rect;->width()I

    move-result v0

    :goto_1
    int-to-float v0, v0

    div-float/2addr p0, v0

    return p0

    :cond_1
    move v1, v2

    :goto_2
    add-int/lit8 v5, v5, -0x5

    goto :goto_0

    :cond_2
    if-lez v1, :cond_3

    .line 129
    iget p0, v9, Landroid/graphics/Rect;->right:I

    add-int/lit8 v5, v5, 0xa

    invoke-static {p0, v5}, Ljava/lang/Math;->min(II)I

    move-result p0

    iget v0, v9, Landroid/graphics/Rect;->left:I

    sub-int/2addr p0, v0

    int-to-float p0, p0

    invoke-virtual {v9}, Landroid/graphics/Rect;->width()I

    move-result v0

    goto :goto_1

    :cond_3
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method

.method private static getTopBound(F)F
    .locals 10

    .line 74
    sget-object v0, Lorg/ebookdroid/core/crop/PageCropper2;->BITMAP:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x3

    .line 78
    sget-object v1, Lorg/ebookdroid/core/crop/PageCropper2;->RECT:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    const/4 v2, 0x0

    move v6, v1

    move v1, v2

    :goto_0
    sget-object v9, Lorg/ebookdroid/core/crop/PageCropper2;->RECT:Landroid/graphics/Rect;

    iget v3, v9, Landroid/graphics/Rect;->top:I

    add-int/2addr v3, v0

    if-ge v6, v3, :cond_2

    .line 79
    sget-object v3, Lorg/ebookdroid/core/crop/PageCropper2;->HLINE:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    sget-object v4, Lorg/ebookdroid/core/crop/PageCropper2;->BITMAP:Landroid/graphics/Bitmap;

    iget v5, v9, Landroid/graphics/Rect;->left:I

    add-int/lit8 v5, v5, 0x14

    sget-object v7, Lorg/ebookdroid/core/crop/PageCropper2;->HLINE:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    invoke-virtual {v7}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->getWidth()I

    move-result v7

    const/4 v8, 0x5

    invoke-virtual/range {v3 .. v8}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->retrieve(Landroid/graphics/Bitmap;IIII)V

    .line 80
    sget-object v3, Lorg/ebookdroid/core/crop/PageCropper2;->HLINE:Lorg/ebookdroid/common/bitmaps/RawBitmap;

    invoke-static {v3, p0}, Lorg/ebookdroid/core/crop/PageCropper2;->isRectWhite(Lorg/ebookdroid/common/bitmaps/RawBitmap;F)Z

    move-result v3

    if-eqz v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_0
    const/4 v3, 0x1

    if-lt v1, v3, :cond_1

    .line 85
    iget p0, v9, Landroid/graphics/Rect;->top:I

    add-int/lit8 v6, v6, -0x5

    invoke-static {p0, v6}, Ljava/lang/Math;->max(II)I

    move-result p0

    iget v0, v9, Landroid/graphics/Rect;->top:I

    sub-int/2addr p0, v0

    int-to-float p0, p0

    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v0

    :goto_1
    int-to-float v0, v0

    div-float/2addr p0, v0

    return p0

    :cond_1
    move v1, v2

    :goto_2
    add-int/lit8 v6, v6, 0x5

    goto :goto_0

    :cond_2
    if-lez v1, :cond_3

    .line 90
    iget p0, v9, Landroid/graphics/Rect;->top:I

    add-int/lit8 v6, v6, -0x5

    invoke-static {p0, v6}, Ljava/lang/Math;->max(II)I

    move-result p0

    iget v0, v9, Landroid/graphics/Rect;->top:I

    sub-int/2addr p0, v0

    int-to-float p0, p0

    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v0

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method private static isRectWhite(Lorg/ebookdroid/common/bitmaps/RawBitmap;F)Z
    .locals 6

    .line 135
    invoke-virtual {p0}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->getPixels()[I

    move-result-object p0

    .line 136
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_1

    aget v4, p0, v2

    .line 137
    invoke-static {v4}, Lorg/ebookdroid/core/crop/PageCropper2;->getLum(I)F

    move-result v4

    cmpg-float v5, v4, p1

    if-gez v5, :cond_0

    sub-float v4, p1, v4

    const/high16 v5, 0x41200000    # 10.0f

    mul-float/2addr v4, v5

    cmpl-float v4, v4, p1

    if-lez v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    int-to-float p1, v3

    .line 142
    array-length p0, p0

    int-to-float p0, p0

    div-float/2addr p1, p0

    float-to-double p0, p1

    const-wide v2, 0x3f747ae147ae147bL    # 0.005

    cmpg-double p0, p0, v2

    if-gez p0, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method
