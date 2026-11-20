.class public Lcom/buzzingandroid/ui/HSVColorWheel;
.super Landroid/view/View;
.source "HSVColorWheel.java"


# static fields
.field private static final FADE_OUT_FRACTION:F = 0.03f

.field private static final POINTER_LENGTH_DP:I = 0xa

.field private static final POINTER_LINE_WIDTH_DP:I = 0x2

.field private static final SCALE:F = 2.0f


# instance fields
.field private bitmap:Landroid/graphics/Bitmap;

.field colorHsv:[F

.field private final context:Landroid/content/Context;

.field private fullCircleRadius:F

.field private innerCircleRadius:F

.field private innerPadding:I

.field private listener:Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;

.field private pixels:[I

.field private pointerLength:I

.field private pointerPaint:Landroid/graphics/Paint;

.field private rect:Landroid/graphics/Rect;

.field private scale:I

.field private scaledFadeOutSize:F

.field private scaledFullCircleRadius:F

.field private scaledHeight:I

.field private scaledInnerCircleRadius:F

.field private scaledPixels:[I

.field private scaledWidth:I

.field private selectedPoint:Landroid/graphics/Point;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 44
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 52
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->pointerPaint:Landroid/graphics/Paint;

    const/4 v0, 0x3

    .line 66
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->colorHsv:[F

    .line 102
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->selectedPoint:Landroid/graphics/Point;

    .line 45
    iput-object p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->context:Landroid/content/Context;

    .line 46
    invoke-direct {p0}, Lcom/buzzingandroid/ui/HSVColorWheel;->init()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 52
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->pointerPaint:Landroid/graphics/Paint;

    const/4 p2, 0x3

    .line 66
    new-array p2, p2, [F

    fill-array-data p2, :array_0

    iput-object p2, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->colorHsv:[F

    .line 102
    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->selectedPoint:Landroid/graphics/Point;

    .line 39
    iput-object p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->context:Landroid/content/Context;

    .line 40
    invoke-direct {p0}, Lcom/buzzingandroid/ui/HSVColorWheel;->init()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 52
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->pointerPaint:Landroid/graphics/Paint;

    const/4 p2, 0x3

    .line 66
    new-array p2, p2, [F

    fill-array-data p2, :array_0

    iput-object p2, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->colorHsv:[F

    .line 102
    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->selectedPoint:Landroid/graphics/Point;

    .line 33
    iput-object p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->context:Landroid/content/Context;

    .line 34
    invoke-direct {p0}, Lcom/buzzingandroid/ui/HSVColorWheel;->init()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private createBitmap()V
    .locals 15

    .line 130
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->rect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v4

    .line 131
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->rect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v8

    const/4 v0, 0x3

    .line 133
    new-array v0, v0, [F

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput v2, v0, v1

    const/4 v3, 0x1

    aput v2, v0, v3

    const/4 v2, 0x2

    const/high16 v5, 0x3f800000    # 1.0f

    aput v5, v0, v2

    .line 136
    iget v2, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledFullCircleRadius:F

    neg-float v5, v2

    float-to-int v5, v5

    neg-float v2, v2

    float-to-int v2, v2

    move v6, v1

    .line 137
    :goto_0
    iget-object v7, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledPixels:[I

    array-length v7, v7

    if-ge v6, v7, :cond_3

    .line 138
    iget v7, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledWidth:I

    rem-int v7, v6, v7

    if-nez v7, :cond_0

    .line 139
    iget v5, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledFullCircleRadius:F

    neg-float v5, v5

    float-to-int v5, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/2addr v5, v3

    :goto_1
    mul-int v7, v5, v5

    mul-int v9, v2, v2

    add-int/2addr v7, v9

    int-to-double v9, v7

    .line 145
    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    .line 146
    iget v7, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledFullCircleRadius:F

    float-to-double v11, v7

    cmpg-double v7, v9, v11

    if-gtz v7, :cond_2

    int-to-double v11, v2

    int-to-double v13, v5

    .line 147
    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v11

    const-wide v13, 0x400921fb54442d18L    # Math.PI

    div-double/2addr v11, v13

    const-wide v13, 0x4066800000000000L    # 180.0

    mul-double/2addr v11, v13

    double-to-float v7, v11

    const/high16 v11, 0x43340000    # 180.0f

    add-float/2addr v7, v11

    aput v7, v0, v1

    .line 148
    iget v7, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledInnerCircleRadius:F

    float-to-double v11, v7

    div-double v11, v9, v11

    double-to-float v11, v11

    aput v11, v0, v3

    float-to-double v11, v7

    cmpg-double v11, v9, v11

    const/16 v12, 0xff

    if-gtz v11, :cond_1

    goto :goto_2

    :cond_1
    float-to-double v13, v7

    sub-double/2addr v9, v13

    .line 152
    iget v7, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledFadeOutSize:F

    float-to-double v13, v7

    div-double/2addr v9, v13

    const-wide v13, 0x406fe00000000000L    # 255.0

    mul-double/2addr v9, v13

    double-to-int v7, v9

    sub-int/2addr v12, v7

    .line 154
    :goto_2
    iget-object v7, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledPixels:[I

    invoke-static {v12, v0}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v9

    aput v9, v7, v6

    goto :goto_3

    .line 156
    :cond_2
    iget-object v7, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledPixels:[I

    aput v1, v7, v6

    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_3
    move v0, v1

    :goto_4
    if-ge v0, v4, :cond_7

    .line 162
    iget v2, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scale:I

    div-int v2, v0, v2

    .line 163
    iget v3, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledWidth:I

    if-lt v2, v3, :cond_4

    add-int/lit8 v2, v3, -0x1

    :cond_4
    move v3, v1

    :goto_5
    if-ge v3, v8, :cond_6

    .line 166
    iget v5, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scale:I

    div-int v5, v3, v5

    .line 167
    iget v6, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledHeight:I

    if-lt v5, v6, :cond_5

    add-int/lit8 v5, v6, -0x1

    .line 169
    :cond_5
    iget-object v7, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->pixels:[I

    mul-int v9, v0, v8

    add-int/2addr v9, v3

    iget-object v10, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledPixels:[I

    mul-int/2addr v6, v2

    add-int/2addr v6, v5

    aget v5, v10, v6

    aput v5, v7, v9

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 173
    :cond_7
    iget-object v1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->bitmap:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->pixels:[I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move v7, v4

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 175
    invoke-virtual {p0}, Lcom/buzzingandroid/ui/HSVColorWheel;->invalidate()V

    return-void
.end method

.method private init()V
    .locals 3

    .line 55
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, v0

    float-to-int v1, v1

    .line 56
    iput v1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scale:I

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v0, v2

    float-to-int v0, v0

    .line 57
    iput v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->pointerLength:I

    .line 58
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->pointerPaint:Landroid/graphics/Paint;

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 59
    iget v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->pointerLength:I

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->innerPadding:I

    return-void
.end method


# virtual methods
.method public getColorForPoint(II[F)I
    .locals 4

    int-to-float p1, p1

    .line 194
    iget v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->fullCircleRadius:F

    sub-float/2addr p1, v0

    float-to-int p1, p1

    int-to-float p2, p2

    sub-float/2addr p2, v0

    float-to-int p2, p2

    mul-int v0, p1, p1

    mul-int v1, p2, p2

    add-int/2addr v0, v1

    int-to-double v0, v0

    .line 196
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    int-to-double v2, p2

    int-to-double p1, p1

    .line 197
    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p1

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    div-double/2addr p1, v2

    const-wide v2, 0x4066800000000000L    # 180.0

    mul-double/2addr p1, v2

    double-to-float p1, p1

    const/high16 p2, 0x43340000    # 180.0f

    add-float/2addr p1, p2

    const/4 p2, 0x0

    aput p1, p3, p2

    .line 198
    iget p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->innerCircleRadius:F

    float-to-double p1, p1

    div-double/2addr v0, p1

    double-to-float p1, v0

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/4 v1, 0x1

    aput p1, p3, v1

    const/4 p1, 0x2

    .line 200
    aget v1, p3, p1

    cmpl-float v0, v1, v0

    if-nez v0, :cond_0

    .line 201
    aput p2, p3, p1

    .line 204
    :cond_0
    invoke-static {p3}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p1

    return p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 75
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 76
    iget-object v1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->rect:Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 77
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->colorHsv:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    const/high16 v1, 0x43340000    # 180.0f

    div-float/2addr v0, v1

    const v1, 0x40490fdb    # (float)Math.PI

    mul-float/2addr v0, v1

    .line 79
    iget-object v1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->selectedPoint:Landroid/graphics/Point;

    iget-object v2, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->rect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    float-to-double v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    neg-double v5, v5

    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->colorHsv:[F

    const/4 v7, 0x1

    aget v0, v0, v7

    float-to-double v8, v0

    mul-double/2addr v5, v8

    iget v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->innerCircleRadius:F

    float-to-double v8, v0

    mul-double/2addr v5, v8

    iget v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->fullCircleRadius:F

    float-to-double v8, v0

    add-double/2addr v5, v8

    double-to-int v0, v5

    add-int/2addr v2, v0

    iput v2, v1, Landroid/graphics/Point;->x:I

    .line 80
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->selectedPoint:Landroid/graphics/Point;

    iget-object v1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->rect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    neg-double v2, v2

    iget-object v4, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->colorHsv:[F

    aget v4, v4, v7

    float-to-double v4, v4

    mul-double/2addr v2, v4

    iget v4, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->innerCircleRadius:F

    float-to-double v4, v4

    mul-double/2addr v2, v4

    iget v4, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->fullCircleRadius:F

    float-to-double v4, v4

    add-double/2addr v2, v4

    double-to-int v2, v2

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Point;->y:I

    .line 82
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->selectedPoint:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    iget v1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->pointerLength:I

    sub-int/2addr v0, v1

    int-to-float v2, v0

    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->selectedPoint:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    int-to-float v3, v0

    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->selectedPoint:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    iget v1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->pointerLength:I

    add-int/2addr v0, v1

    int-to-float v4, v0

    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->selectedPoint:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    int-to-float v5, v0

    iget-object v6, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->pointerPaint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 83
    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->selectedPoint:Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->x:I

    int-to-float v8, p1

    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->selectedPoint:Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->y:I

    iget v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->pointerLength:I

    sub-int/2addr p1, v0

    int-to-float v9, p1

    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->selectedPoint:Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->x:I

    int-to-float v10, p1

    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->selectedPoint:Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->y:I

    iget v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->pointerLength:I

    add-int/2addr p1, v0

    int-to-float v11, p1

    iget-object v12, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->pointerPaint:Landroid/graphics/Paint;

    move-object v7, v1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 180
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 181
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 188
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 190
    invoke-virtual {p0, p1, p1}, Lcom/buzzingandroid/ui/HSVColorWheel;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 2

    .line 106
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 109
    :try_start_0
    new-instance p3, Landroid/graphics/Rect;

    iget p4, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->innerPadding:I

    sub-int v0, p1, p4

    sub-int v1, p2, p4

    invoke-direct {p3, p4, p4, v0, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p3, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->rect:Landroid/graphics/Rect;

    .line 110
    iget p3, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->innerPadding:I

    mul-int/lit8 p4, p3, 0x2

    sub-int/2addr p1, p4

    mul-int/lit8 p3, p3, 0x2

    sub-int/2addr p2, p3

    sget-object p3, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, p3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->bitmap:Landroid/graphics/Bitmap;

    .line 112
    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->rect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    iget-object p2, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->rect:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    iput p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->fullCircleRadius:F

    const p2, 0x3f7851ec    # 0.97f

    mul-float/2addr p1, p2

    .line 113
    iput p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->innerCircleRadius:F

    .line 115
    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->rect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    iget p3, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scale:I

    div-int/2addr p1, p3

    iput p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledWidth:I

    .line 116
    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->rect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    iget p3, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scale:I

    div-int/2addr p1, p3

    iput p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledHeight:I

    .line 117
    iget p3, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledWidth:I

    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    iput p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledFullCircleRadius:F

    mul-float/2addr p2, p1

    .line 118
    iput p2, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledInnerCircleRadius:F

    sub-float/2addr p1, p2

    .line 119
    iput p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledFadeOutSize:F

    .line 120
    iget p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledWidth:I

    iget p2, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledHeight:I

    mul-int/2addr p1, p2

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->scaledPixels:[I

    .line 121
    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->rect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    iget-object p2, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->rect:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p2

    mul-int/2addr p1, p2

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->pixels:[I

    .line 123
    invoke-direct {p0}, Lcom/buzzingandroid/ui/HSVColorWheel;->createBitmap()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 p2, 0x0

    .line 125
    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 209
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 219
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 213
    :cond_0
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->listener:Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;

    if-eqz v0, :cond_1

    .line 214
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    iget-object v2, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->colorHsv:[F

    invoke-virtual {p0, v1, p1, v2}, Lcom/buzzingandroid/ui/HSVColorWheel;->getColorForPoint(II[F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;->colorSelected(Ljava/lang/Integer;)V

    .line 216
    :cond_1
    invoke-virtual {p0}, Lcom/buzzingandroid/ui/HSVColorWheel;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method

.method public setColor(I)V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->colorHsv:[F

    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 70
    invoke-virtual {p0}, Lcom/buzzingandroid/ui/HSVColorWheel;->invalidate()V

    return-void
.end method

.method public setListener(Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/buzzingandroid/ui/HSVColorWheel;->listener:Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;

    return-void
.end method
