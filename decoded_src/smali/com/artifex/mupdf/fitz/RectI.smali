.class public Lcom/artifex/mupdf/fitz/RectI;
.super Ljava/lang/Object;
.source "RectI.java"


# static fields
.field private static final FZ_MAX_INF_RECT:I = 0x7fffff80

.field private static final FZ_MIN_INF_RECT:I = -0x80000000


# instance fields
.field public x0:I

.field public x1:I

.field public y0:I

.field public y1:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7fffff80

    .line 41
    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    const/high16 v0, -0x80000000

    .line 42
    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput p1, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    .line 47
    iput p2, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    .line 48
    iput p3, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    .line 49
    iput p4, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    return-void
.end method

.method public constructor <init>(Lcom/artifex/mupdf/fitz/Rect;)V
    .locals 2

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    .line 58
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    .line 59
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    .line 60
    iget p1, p1, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p1, v0

    iput p1, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    return-void
.end method

.method public constructor <init>(Lcom/artifex/mupdf/fitz/RectI;)V
    .locals 3

    .line 53
    iget v0, p1, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    iget v1, p1, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    iget v2, p1, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    iget p1, p1, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/artifex/mupdf/fitz/RectI;-><init>(IIII)V

    return-void
.end method


# virtual methods
.method public contains(II)Z
    .locals 2

    .line 132
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 135
    :cond_0
    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    if-lt p1, v0, :cond_1

    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    if-ge p1, v0, :cond_1

    iget p1, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    if-lt p2, p1, :cond_1

    iget p1, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    if-ge p2, p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v1
.end method

.method public contains(Lcom/artifex/mupdf/fitz/Rect;)Z
    .locals 3

    .line 140
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/artifex/mupdf/fitz/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 143
    :cond_0
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    iget v2, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_1

    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    iget v2, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    int-to-float v2, v2

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_1

    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    iget v2, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_1

    iget p1, p1, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v1
.end method

.method public inset(II)V
    .locals 1

    .line 180
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isValid()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isInfinite()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 182
    :cond_0
    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    .line 183
    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    add-int/2addr v0, p2

    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    .line 184
    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    .line 185
    iget p1, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    sub-int/2addr p1, p2

    iput p1, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    :cond_1
    :goto_0
    return-void
.end method

.method public inset(IIII)V
    .locals 1

    .line 189
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isValid()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isInfinite()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 191
    :cond_0
    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    .line 192
    iget p1, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    add-int/2addr p1, p2

    iput p1, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    .line 193
    iget p1, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    sub-int/2addr p1, p3

    iput p1, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    .line 194
    iget p1, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    sub-int/2addr p1, p4

    iput p1, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    :cond_1
    :goto_0
    return-void
.end method

.method public isEmpty()Z
    .locals 2

    .line 148
    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    iget v1, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    if-ge v0, v1, :cond_1

    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    iget v1, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    if-lt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public isInfinite()Z
    .locals 2

    .line 69
    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    const/high16 v1, -0x80000000

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    const v1, 0x7fffff80

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isValid()Z
    .locals 2

    .line 153
    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    iget v1, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    if-le v0, v1, :cond_1

    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    iget v1, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    if-gt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public offset(II)V
    .locals 1

    .line 198
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isValid()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isInfinite()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 200
    :cond_0
    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    .line 201
    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    add-int/2addr v0, p2

    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    .line 202
    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    .line 203
    iget p1, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    add-int/2addr p1, p2

    iput p1, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    :cond_1
    :goto_0
    return-void
.end method

.method public offsetTo(II)V
    .locals 2

    .line 207
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isValid()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isInfinite()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 209
    :cond_0
    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    iget v1, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    sub-int v1, p1, v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    .line 210
    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    iget v1, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    sub-int v1, p2, v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    .line 211
    iput p1, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    .line 212
    iput p2, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    :cond_1
    :goto_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public transform(Lcom/artifex/mupdf/fitz/Matrix;)Lcom/artifex/mupdf/fitz/RectI;
    .locals 8

    .line 77
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isInfinite()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 79
    :cond_0
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isValid()Z

    move-result v0

    if-nez v0, :cond_1

    :goto_0
    return-object p0

    .line 82
    :cond_1
    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    int-to-float v0, v0

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->a:F

    mul-float/2addr v0, v1

    .line 83
    iget v1, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    int-to-float v1, v1

    iget v2, p1, Lcom/artifex/mupdf/fitz/Matrix;->a:F

    mul-float/2addr v1, v2

    cmpl-float v2, v0, v1

    if-lez v2, :cond_2

    move v7, v1

    move v1, v0

    move v0, v7

    .line 91
    :cond_2
    iget v2, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    int-to-float v2, v2

    iget v3, p1, Lcom/artifex/mupdf/fitz/Matrix;->c:F

    mul-float/2addr v2, v3

    .line 92
    iget v3, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    int-to-float v3, v3

    iget v4, p1, Lcom/artifex/mupdf/fitz/Matrix;->c:F

    mul-float/2addr v3, v4

    cmpl-float v4, v2, v3

    if-lez v4, :cond_3

    move v7, v3

    move v3, v2

    move v2, v7

    .line 99
    :cond_3
    iget v4, p1, Lcom/artifex/mupdf/fitz/Matrix;->e:F

    add-float/2addr v2, v4

    add-float/2addr v0, v2

    .line 100
    iget v2, p1, Lcom/artifex/mupdf/fitz/Matrix;->e:F

    add-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 102
    iget v2, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    int-to-float v2, v2

    iget v3, p1, Lcom/artifex/mupdf/fitz/Matrix;->b:F

    mul-float/2addr v2, v3

    .line 103
    iget v3, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    int-to-float v3, v3

    iget v4, p1, Lcom/artifex/mupdf/fitz/Matrix;->b:F

    mul-float/2addr v3, v4

    cmpl-float v4, v2, v3

    if-lez v4, :cond_4

    move v7, v3

    move v3, v2

    move v2, v7

    .line 111
    :cond_4
    iget v4, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    int-to-float v4, v4

    iget v5, p1, Lcom/artifex/mupdf/fitz/Matrix;->d:F

    mul-float/2addr v4, v5

    .line 112
    iget v5, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    int-to-float v5, v5

    iget v6, p1, Lcom/artifex/mupdf/fitz/Matrix;->d:F

    mul-float/2addr v5, v6

    cmpl-float v6, v4, v5

    if-lez v6, :cond_5

    move v7, v5

    move v5, v4

    move v4, v7

    .line 119
    :cond_5
    iget v6, p1, Lcom/artifex/mupdf/fitz/Matrix;->f:F

    add-float/2addr v4, v6

    add-float/2addr v2, v4

    .line 120
    iget p1, p1, Lcom/artifex/mupdf/fitz/Matrix;->f:F

    add-float/2addr v5, p1

    add-float/2addr v3, v5

    float-to-double v4, v0

    .line 122
    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int p1, v4

    iput p1, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    float-to-double v0, v1

    .line 123
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p1, v0

    iput p1, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    float-to-double v0, v2

    .line 124
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int p1, v0

    iput p1, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    float-to-double v0, v3

    .line 125
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p1, v0

    iput p1, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    return-object p0
.end method

.method public union(Lcom/artifex/mupdf/fitz/RectI;)V
    .locals 2

    .line 158
    invoke-virtual {p1}, Lcom/artifex/mupdf/fitz/RectI;->isValid()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isInfinite()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 160
    :cond_0
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/RectI;->isValid()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Lcom/artifex/mupdf/fitz/RectI;->isInfinite()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 169
    :cond_1
    iget v0, p1, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    iget v1, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    if-ge v0, v1, :cond_2

    .line 170
    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    .line 171
    :cond_2
    iget v0, p1, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    iget v1, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    if-ge v0, v1, :cond_3

    .line 172
    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    .line 173
    :cond_3
    iget v0, p1, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    iget v1, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    if-le v0, v1, :cond_4

    .line 174
    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    .line 175
    :cond_4
    iget p1, p1, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    iget v0, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    if-le p1, v0, :cond_6

    .line 176
    iput p1, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    return-void

    .line 162
    :cond_5
    :goto_0
    iget v0, p1, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    .line 163
    iget v0, p1, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    .line 164
    iget v0, p1, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    iput v0, p0, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    .line 165
    iget p1, p1, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    iput p1, p0, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    :cond_6
    :goto_1
    return-void
.end method
