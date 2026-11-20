.class public Lcom/buzzingandroid/ui/HSVValueSlider;
.super Landroid/view/View;
.source "HSVValueSlider.java"


# instance fields
.field private bitmap:Landroid/graphics/Bitmap;

.field colorHsv:[F

.field private dstRect:Landroid/graphics/Rect;

.field private listener:Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;

.field private pixels:[I

.field private srcRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x3

    .line 37
    new-array p1, p1, [F

    fill-array-data p1, :array_0

    iput-object p1, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->colorHsv:[F

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x3

    .line 37
    new-array p1, p1, [F

    fill-array-data p1, :array_0

    iput-object p1, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->colorHsv:[F

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x3

    .line 37
    new-array p1, p1, [F

    fill-array-data p1, :array_0

    iput-object p1, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->colorHsv:[F

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private createBitmap()V
    .locals 9

    .line 81
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->bitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 84
    :cond_0
    invoke-virtual {p0}, Lcom/buzzingandroid/ui/HSVValueSlider;->getWidth()I

    move-result v4

    const/4 v0, 0x3

    .line 86
    new-array v0, v0, [F

    iget-object v1, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->colorHsv:[F

    const/4 v2, 0x0

    aget v3, v1, v2

    aput v3, v0, v2

    const/4 v3, 0x1

    aget v5, v1, v3

    aput v5, v0, v3

    const/4 v3, 0x2

    const/high16 v5, 0x3f800000    # 1.0f

    aput v5, v0, v3

    .line 88
    aget v1, v1, v3

    int-to-float v6, v4

    mul-float/2addr v1, v6

    float-to-int v1, v1

    div-float/2addr v5, v6

    const/4 v6, 0x0

    :goto_0
    if-ge v2, v4, :cond_2

    add-float/2addr v6, v5

    add-int/lit8 v7, v1, -0x1

    if-lt v2, v7, :cond_1

    add-int/lit8 v7, v1, 0x1

    if-gt v2, v7, :cond_1

    const/high16 v7, 0x437f0000    # 255.0f

    mul-float/2addr v7, v6

    float-to-int v7, v7

    rsub-int v7, v7, 0xff

    const v8, 0x10101

    mul-int/2addr v7, v8

    const/high16 v8, -0x1000000

    add-int/2addr v7, v8

    .line 97
    iget-object v8, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->pixels:[I

    aput v7, v8, v2

    goto :goto_1

    .line 99
    :cond_1
    aput v6, v0, v3

    .line 100
    iget-object v7, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->pixels:[I

    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v8

    aput v8, v7, v2

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 104
    :cond_2
    iget-object v1, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->bitmap:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->pixels:[I

    const/4 v6, 0x0

    const/4 v8, 0x1

    const/4 v3, 0x0

    const/4 v5, 0x0

    move v7, v4

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 106
    invoke-virtual {p0}, Lcom/buzzingandroid/ui/HSVValueSlider;->invalidate()V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 55
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 56
    iget-object v1, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->srcRect:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->dstRect:Landroid/graphics/Rect;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 1

    .line 67
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    if-gtz p1, :cond_0

    return-void

    .line 72
    :cond_0
    new-instance p3, Landroid/graphics/Rect;

    const/4 p4, 0x0

    const/4 v0, 0x1

    invoke-direct {p3, p4, p4, p1, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p3, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->srcRect:Landroid/graphics/Rect;

    .line 73
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3, p4, p4, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p3, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->dstRect:Landroid/graphics/Rect;

    .line 74
    sget-object p2, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, v0, p2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->bitmap:Landroid/graphics/Bitmap;

    .line 75
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->pixels:[I

    .line 77
    invoke-direct {p0}, Lcom/buzzingandroid/ui/HSVValueSlider;->createBitmap()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 111
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    if-eq v0, v1, :cond_0

    .line 127
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 115
    :cond_0
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    .line 116
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    .line 118
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->colorHsv:[F

    aput p1, v0, v1

    .line 119
    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->listener:Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;

    if-eqz p1, :cond_1

    .line 120
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;->colorSelected(Ljava/lang/Integer;)V

    .line 122
    :cond_1
    invoke-direct {p0}, Lcom/buzzingandroid/ui/HSVValueSlider;->createBitmap()V

    .line 123
    invoke-virtual {p0}, Lcom/buzzingandroid/ui/HSVValueSlider;->invalidate()V

    return v2
.end method

.method public setColor(IZ)V
    .locals 3

    .line 40
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->colorHsv:[F

    const/4 v1, 0x2

    aget v2, v0, v1

    .line 41
    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    if-eqz p2, :cond_0

    .line 43
    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->colorHsv:[F

    aput v2, p1, v1

    .line 45
    :cond_0
    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->listener:Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;

    if-eqz p1, :cond_1

    .line 46
    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->colorHsv:[F

    const/4 p2, 0x0

    aget p1, p1, p2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iget-object p2, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->colorHsv:[F

    const/4 v0, 0x1

    aget p2, p2, v0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->colorHsv:[F

    aget v0, v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {p1, p2, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "HSV"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 47
    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->listener:Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;

    iget-object p2, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->colorHsv:[F

    invoke-static {p2}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;->colorSelected(Ljava/lang/Integer;)V

    .line 50
    :cond_1
    invoke-direct {p0}, Lcom/buzzingandroid/ui/HSVValueSlider;->createBitmap()V

    return-void
.end method

.method public setListener(Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/buzzingandroid/ui/HSVValueSlider;->listener:Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;

    return-void
.end method
