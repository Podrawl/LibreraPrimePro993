.class public Lcom/artifex/mupdf/fitz/Rect;
.super Ljava/lang/Object;
.source "Rect.java"


# static fields
.field private static final FZ_MAX_INF_RECT:I = 0x7fffff80

.field private static final FZ_MIN_INF_RECT:I = -0x80000000


# instance fields
.field public x0:F

.field public x1:F

.field public y0:F

.field public y1:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 28
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x4effffff    # 2.1474835E9f

    .line 45
    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    const/high16 v0, -0x31000000

    .line 46
    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    return-void
.end method

.method public constructor <init>(FFFF)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput p1, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    .line 52
    iput p2, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    .line 53
    iput p3, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    .line 54
    iput p4, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    return-void
.end method

.method public constructor <init>(Lcom/artifex/mupdf/fitz/Quad;)V
    .locals 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iget v0, p1, Lcom/artifex/mupdf/fitz/Quad;->ll_x:F

    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    .line 60
    iget v0, p1, Lcom/artifex/mupdf/fitz/Quad;->ll_y:F

    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    .line 61
    iget v0, p1, Lcom/artifex/mupdf/fitz/Quad;->ur_x:F

    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    .line 62
    iget p1, p1, Lcom/artifex/mupdf/fitz/Quad;->ur_y:F

    iput p1, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    return-void
.end method

.method public constructor <init>(Lcom/artifex/mupdf/fitz/Rect;)V
    .locals 3

    .line 67
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    iget v1, p1, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    iget p1, p1, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/artifex/mupdf/fitz/Rect;-><init>(FFFF)V

    return-void
.end method

.method public constructor <init>(Lcom/artifex/mupdf/fitz/RectI;)V
    .locals 3

    .line 72
    iget v0, p1, Lcom/artifex/mupdf/fitz/RectI;->x0:I

    int-to-float v0, v0

    iget v1, p1, Lcom/artifex/mupdf/fitz/RectI;->y0:I

    int-to-float v1, v1

    iget v2, p1, Lcom/artifex/mupdf/fitz/RectI;->x1:I

    int-to-float v2, v2

    iget p1, p1, Lcom/artifex/mupdf/fitz/RectI;->y1:I

    int-to-float p1, p1

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/artifex/mupdf/fitz/Rect;-><init>(FFFF)V

    return-void
.end method


# virtual methods
.method public native adjustForStroke(Lcom/artifex/mupdf/fitz/StrokeState;Lcom/artifex/mupdf/fitz/Matrix;)V
.end method

.method public contains(FF)Z
    .locals 2

    .line 151
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 154
    :cond_0
    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_1

    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    cmpg-float p1, p1, v0

    if-gez p1, :cond_1

    iget p1, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    cmpl-float p1, p2, p1

    if-ltz p1, :cond_1

    iget p1, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    cmpg-float p1, p2, p1

    if-gez p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v1
.end method

.method public contains(Lcom/artifex/mupdf/fitz/Point;)Z
    .locals 1

    .line 159
    iget v0, p1, Lcom/artifex/mupdf/fitz/Point;->x:F

    iget p1, p1, Lcom/artifex/mupdf/fitz/Point;->y:F

    invoke-virtual {p0, v0, p1}, Lcom/artifex/mupdf/fitz/Rect;->contains(FF)Z

    move-result p1

    return p1
.end method

.method public contains(Lcom/artifex/mupdf/fitz/Rect;)Z
    .locals 3

    .line 164
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/artifex/mupdf/fitz/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 167
    :cond_0
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    iget v2, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_1

    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    iget v2, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_1

    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    iget v2, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_1

    iget p1, p1, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v1
.end method

.method public inset(FF)V
    .locals 1

    .line 204
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isValid()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isInfinite()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 206
    :cond_0
    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    add-float/2addr v0, p1

    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    .line 207
    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    add-float/2addr v0, p2

    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    .line 208
    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    .line 209
    iget p1, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    sub-float/2addr p1, p2

    iput p1, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    :cond_1
    :goto_0
    return-void
.end method

.method public inset(FFFF)V
    .locals 1

    .line 213
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isValid()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isInfinite()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 215
    :cond_0
    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    add-float/2addr v0, p1

    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    .line 216
    iget p1, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    add-float/2addr p1, p2

    iput p1, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    .line 217
    iget p1, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    sub-float/2addr p1, p3

    iput p1, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    .line 218
    iget p1, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    sub-float/2addr p1, p4

    iput p1, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    :cond_1
    :goto_0
    return-void
.end method

.method public isEmpty()Z
    .locals 2

    .line 172
    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    iget v1, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    cmpl-float v0, v0, v1

    if-gez v0, :cond_1

    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    iget v1, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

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

    .line 84
    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    const/high16 v1, -0x31000000

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    const v1, 0x4effffff    # 2.1474835E9f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isValid()Z
    .locals 2

    .line 177
    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    iget v1, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    iget v1, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public offset(FF)V
    .locals 1

    .line 222
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isValid()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isInfinite()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 224
    :cond_0
    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    add-float/2addr v0, p1

    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    .line 225
    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    add-float/2addr v0, p2

    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    .line 226
    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    add-float/2addr v0, p1

    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    .line 227
    iget p1, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    add-float/2addr p1, p2

    iput p1, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    :cond_1
    :goto_0
    return-void
.end method

.method public offsetTo(FF)V
    .locals 2

    .line 231
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isValid()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isInfinite()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 233
    :cond_0
    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    iget v1, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    sub-float v1, p1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    .line 234
    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    iget v1, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    sub-float v1, p2, v1

    add-float/2addr v0, v1

    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    .line 235
    iput p1, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    .line 236
    iput p2, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    :cond_1
    :goto_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public transform(Lcom/artifex/mupdf/fitz/Matrix;)Lcom/artifex/mupdf/fitz/Rect;
    .locals 8

    .line 92
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isInfinite()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 94
    :cond_0
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isValid()Z

    move-result v0

    if-nez v0, :cond_1

    :goto_0
    return-object p0

    .line 97
    :cond_1
    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->a:F

    mul-float/2addr v0, v1

    .line 98
    iget v1, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Matrix;->a:F

    mul-float/2addr v1, v2

    cmpl-float v2, v0, v1

    if-lez v2, :cond_2

    move v7, v1

    move v1, v0

    move v0, v7

    .line 107
    :cond_2
    iget v2, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    iget v3, p1, Lcom/artifex/mupdf/fitz/Matrix;->c:F

    mul-float/2addr v2, v3

    .line 108
    iget v3, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    iget v4, p1, Lcom/artifex/mupdf/fitz/Matrix;->c:F

    mul-float/2addr v3, v4

    cmpl-float v4, v2, v3

    if-lez v4, :cond_3

    move v7, v3

    move v3, v2

    move v2, v7

    .line 116
    :cond_3
    iget v4, p1, Lcom/artifex/mupdf/fitz/Matrix;->e:F

    add-float/2addr v2, v4

    add-float/2addr v0, v2

    .line 117
    iget v2, p1, Lcom/artifex/mupdf/fitz/Matrix;->e:F

    add-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 119
    iget v2, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    iget v3, p1, Lcom/artifex/mupdf/fitz/Matrix;->b:F

    mul-float/2addr v2, v3

    .line 120
    iget v3, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    iget v4, p1, Lcom/artifex/mupdf/fitz/Matrix;->b:F

    mul-float/2addr v3, v4

    cmpl-float v4, v2, v3

    if-lez v4, :cond_4

    move v7, v3

    move v3, v2

    move v2, v7

    .line 129
    :cond_4
    iget v4, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    iget v5, p1, Lcom/artifex/mupdf/fitz/Matrix;->d:F

    mul-float/2addr v4, v5

    .line 130
    iget v5, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    iget v6, p1, Lcom/artifex/mupdf/fitz/Matrix;->d:F

    mul-float/2addr v5, v6

    cmpl-float v6, v4, v5

    if-lez v6, :cond_5

    move v7, v5

    move v5, v4

    move v4, v7

    .line 138
    :cond_5
    iget v6, p1, Lcom/artifex/mupdf/fitz/Matrix;->f:F

    add-float/2addr v4, v6

    add-float/2addr v2, v4

    .line 139
    iget p1, p1, Lcom/artifex/mupdf/fitz/Matrix;->f:F

    add-float/2addr v5, p1

    add-float/2addr v3, v5

    .line 141
    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    .line 142
    iput v1, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    .line 143
    iput v2, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    .line 144
    iput v3, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    return-object p0
.end method

.method public union(Lcom/artifex/mupdf/fitz/Rect;)V
    .locals 2

    .line 182
    invoke-virtual {p1}, Lcom/artifex/mupdf/fitz/Rect;->isValid()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isInfinite()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 184
    :cond_0
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Rect;->isValid()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Lcom/artifex/mupdf/fitz/Rect;->isInfinite()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 193
    :cond_1
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    iget v1, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    cmpg-float v1, v0, v1

    if-gez v1, :cond_2

    .line 194
    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    .line 195
    :cond_2
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    iget v1, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    cmpg-float v1, v0, v1

    if-gez v1, :cond_3

    .line 196
    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    .line 197
    :cond_3
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    iget v1, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    cmpl-float v1, v0, v1

    if-lez v1, :cond_4

    .line 198
    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    .line 199
    :cond_4
    iget p1, p1, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    iget v0, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    cmpl-float v0, p1, v0

    if-lez v0, :cond_6

    .line 200
    iput p1, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    return-void

    .line 186
    :cond_5
    :goto_0
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    .line 187
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    .line 188
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    iput v0, p0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    .line 189
    iget p1, p1, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    iput p1, p0, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    :cond_6
    :goto_1
    return-void
.end method
