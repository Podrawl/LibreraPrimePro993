.class public Lcom/artifex/mupdf/fitz/Quad;
.super Ljava/lang/Object;
.source "Quad.java"


# instance fields
.field public ll_x:F

.field public ll_y:F

.field public lr_x:F

.field public lr_y:F

.field public ul_x:F

.field public ul_y:F

.field public ur_x:F

.field public ur_y:F


# direct methods
.method public constructor <init>(FFFFFFFF)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput p1, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_x:F

    .line 36
    iput p2, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_y:F

    .line 37
    iput p3, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_x:F

    .line 38
    iput p4, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_y:F

    .line 39
    iput p5, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_x:F

    .line 40
    iput p6, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_y:F

    .line 41
    iput p7, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_x:F

    .line 42
    iput p8, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_y:F

    return-void
.end method

.method public constructor <init>(Lcom/artifex/mupdf/fitz/Rect;)V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    iput v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_x:F

    .line 47
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    iput v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_y:F

    .line 48
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    iput v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_x:F

    .line 49
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->y0:F

    iput v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_y:F

    .line 50
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    iput v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_x:F

    .line 51
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    iput v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_y:F

    .line 52
    iget v0, p1, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    iput v0, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_x:F

    .line 53
    iget p1, p1, Lcom/artifex/mupdf/fitz/Rect;->y1:F

    iput p1, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_y:F

    return-void
.end method


# virtual methods
.method public contains(FF)Z
    .locals 9

    .line 125
    iget v3, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_x:F

    iget v4, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_y:F

    iget v5, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_x:F

    iget v6, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_y:F

    iget v7, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_x:F

    iget v8, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_y:F

    move-object v0, p0

    move v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v8}, Lcom/artifex/mupdf/fitz/Quad;->triangleContainsPoint(FFFFFFFF)Z

    move-result p1

    if-nez p1, :cond_1

    iget v3, v0, Lcom/artifex/mupdf/fitz/Quad;->ul_x:F

    iget v4, v0, Lcom/artifex/mupdf/fitz/Quad;->ul_y:F

    iget v5, v0, Lcom/artifex/mupdf/fitz/Quad;->lr_x:F

    iget v6, v0, Lcom/artifex/mupdf/fitz/Quad;->lr_y:F

    iget v7, v0, Lcom/artifex/mupdf/fitz/Quad;->ll_x:F

    iget v8, v0, Lcom/artifex/mupdf/fitz/Quad;->ll_y:F

    .line 126
    invoke-virtual/range {v0 .. v8}, Lcom/artifex/mupdf/fitz/Quad;->triangleContainsPoint(FFFFFFFF)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public contains(Lcom/artifex/mupdf/fitz/Point;)Z
    .locals 1

    .line 131
    iget v0, p1, Lcom/artifex/mupdf/fitz/Point;->x:F

    iget p1, p1, Lcom/artifex/mupdf/fitz/Point;->y:F

    invoke-virtual {p0, v0, p1}, Lcom/artifex/mupdf/fitz/Quad;->contains(FF)Z

    move-result p1

    return p1
.end method

.method protected cross(FFFFFF)F
    .locals 0

    sub-float/2addr p3, p1

    sub-float/2addr p4, p2

    sub-float/2addr p5, p1

    sub-float/2addr p6, p2

    mul-float/2addr p3, p6

    mul-float/2addr p4, p5

    sub-float/2addr p3, p4

    return p3
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 145
    instance-of v0, p1, Lcom/artifex/mupdf/fitz/Quad;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 147
    :cond_0
    check-cast p1, Lcom/artifex/mupdf/fitz/Quad;

    .line 148
    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_x:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Quad;->ul_x:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_1

    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_y:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Quad;->ul_y:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_1

    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_x:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Quad;->ur_x:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_1

    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_y:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Quad;->ur_y:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_1

    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_x:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Quad;->ll_x:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_1

    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_y:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Quad;->ll_y:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_1

    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_x:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Quad;->lr_x:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_1

    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_y:F

    iget p1, p1, Lcom/artifex/mupdf/fitz/Quad;->lr_y:F

    cmpl-float p1, v0, p1

    if-nez p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 9

    .line 155
    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_x:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_y:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_x:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_y:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_x:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_y:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_x:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_y:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toRect()Lcom/artifex/mupdf/fitz/Rect;
    .locals 6

    .line 57
    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_x:F

    iget v1, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_x:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_x:F

    iget v2, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_x:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 58
    iget v1, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_y:F

    iget v2, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_y:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget v2, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_y:F

    iget v3, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_y:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 59
    iget v2, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_x:F

    iget v3, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_x:F

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget v3, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_x:F

    iget v4, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_x:F

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 60
    iget v3, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_y:F

    iget v4, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_y:F

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget v4, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_y:F

    iget v5, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_y:F

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 61
    new-instance v4, Lcom/artifex/mupdf/fitz/Rect;

    invoke-direct {v4, v0, v1, v2, v3}, Lcom/artifex/mupdf/fitz/Rect;-><init>(FFFF)V

    return-object v4
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_x:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_y:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_x:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_y:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_x:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_y:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_x:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_y:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public transform(Lcom/artifex/mupdf/fitz/Matrix;)Lcom/artifex/mupdf/fitz/Quad;
    .locals 10

    .line 82
    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_x:F

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->a:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_y:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Matrix;->c:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->e:F

    add-float/2addr v0, v1

    .line 83
    iget v1, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_x:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Matrix;->b:F

    mul-float/2addr v1, v2

    iget v2, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_y:F

    iget v3, p1, Lcom/artifex/mupdf/fitz/Matrix;->d:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p1, Lcom/artifex/mupdf/fitz/Matrix;->f:F

    add-float/2addr v1, v2

    .line 84
    iget v2, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_x:F

    iget v3, p1, Lcom/artifex/mupdf/fitz/Matrix;->a:F

    mul-float/2addr v2, v3

    iget v3, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_y:F

    iget v4, p1, Lcom/artifex/mupdf/fitz/Matrix;->c:F

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    iget v3, p1, Lcom/artifex/mupdf/fitz/Matrix;->e:F

    add-float/2addr v2, v3

    .line 85
    iget v3, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_x:F

    iget v4, p1, Lcom/artifex/mupdf/fitz/Matrix;->b:F

    mul-float/2addr v3, v4

    iget v4, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_y:F

    iget v5, p1, Lcom/artifex/mupdf/fitz/Matrix;->d:F

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    iget v4, p1, Lcom/artifex/mupdf/fitz/Matrix;->f:F

    add-float/2addr v3, v4

    .line 86
    iget v4, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_x:F

    iget v5, p1, Lcom/artifex/mupdf/fitz/Matrix;->a:F

    mul-float/2addr v4, v5

    iget v5, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_y:F

    iget v6, p1, Lcom/artifex/mupdf/fitz/Matrix;->c:F

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    iget v5, p1, Lcom/artifex/mupdf/fitz/Matrix;->e:F

    add-float/2addr v4, v5

    .line 87
    iget v5, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_x:F

    iget v6, p1, Lcom/artifex/mupdf/fitz/Matrix;->b:F

    mul-float/2addr v5, v6

    iget v6, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_y:F

    iget v7, p1, Lcom/artifex/mupdf/fitz/Matrix;->d:F

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    iget v6, p1, Lcom/artifex/mupdf/fitz/Matrix;->f:F

    add-float/2addr v5, v6

    .line 88
    iget v6, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_x:F

    iget v7, p1, Lcom/artifex/mupdf/fitz/Matrix;->a:F

    mul-float/2addr v6, v7

    iget v7, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_y:F

    iget v8, p1, Lcom/artifex/mupdf/fitz/Matrix;->c:F

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    iget v7, p1, Lcom/artifex/mupdf/fitz/Matrix;->e:F

    add-float/2addr v6, v7

    .line 89
    iget v7, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_x:F

    iget v8, p1, Lcom/artifex/mupdf/fitz/Matrix;->b:F

    mul-float/2addr v7, v8

    iget v8, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_y:F

    iget v9, p1, Lcom/artifex/mupdf/fitz/Matrix;->d:F

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    iget p1, p1, Lcom/artifex/mupdf/fitz/Matrix;->f:F

    add-float/2addr v7, p1

    .line 90
    iput v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_x:F

    .line 91
    iput v1, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_y:F

    .line 92
    iput v2, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_x:F

    .line 93
    iput v3, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_y:F

    .line 94
    iput v4, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_x:F

    .line 95
    iput v5, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_y:F

    .line 96
    iput v6, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_x:F

    .line 97
    iput v7, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_y:F

    return-object p0
.end method

.method public transformed(Lcom/artifex/mupdf/fitz/Matrix;)Lcom/artifex/mupdf/fitz/Quad;
    .locals 11

    .line 65
    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_x:F

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->a:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_y:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Matrix;->c:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->e:F

    add-float v3, v0, v1

    .line 66
    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_x:F

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->b:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/artifex/mupdf/fitz/Quad;->ul_y:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Matrix;->d:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->f:F

    add-float v4, v0, v1

    .line 67
    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_x:F

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->a:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_y:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Matrix;->c:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->e:F

    add-float v5, v0, v1

    .line 68
    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_x:F

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->b:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/artifex/mupdf/fitz/Quad;->ur_y:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Matrix;->d:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->f:F

    add-float v6, v0, v1

    .line 69
    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_x:F

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->a:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_y:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Matrix;->c:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->e:F

    add-float v7, v0, v1

    .line 70
    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_x:F

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->b:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/artifex/mupdf/fitz/Quad;->ll_y:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Matrix;->d:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->f:F

    add-float v8, v0, v1

    .line 71
    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_x:F

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->a:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_y:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Matrix;->c:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->e:F

    add-float v9, v0, v1

    .line 72
    iget v0, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_x:F

    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->b:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/artifex/mupdf/fitz/Quad;->lr_y:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Matrix;->d:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget p1, p1, Lcom/artifex/mupdf/fitz/Matrix;->f:F

    add-float v10, v0, p1

    .line 73
    new-instance v2, Lcom/artifex/mupdf/fitz/Quad;

    invoke-direct/range {v2 .. v10}, Lcom/artifex/mupdf/fitz/Quad;-><init>(FFFFFFFF)V

    return-object v2
.end method

.method protected triangleContainsPoint(FFFFFFFF)Z
    .locals 8

    move-object v0, p0

    move v5, p1

    move v6, p2

    move v1, p3

    move v2, p4

    move v3, p5

    move v4, p6

    .line 110
    invoke-virtual/range {v0 .. v6}, Lcom/artifex/mupdf/fitz/Quad;->cross(FFFFFF)F

    move-result v7

    move v1, v3

    move v2, v4

    move v3, p7

    move/from16 v4, p8

    .line 111
    invoke-virtual/range {v0 .. v6}, Lcom/artifex/mupdf/fitz/Quad;->cross(FFFFFF)F

    move-result p5

    move v1, v3

    move v2, v4

    move v3, p3

    move v4, p4

    .line 112
    invoke-virtual/range {v0 .. v6}, Lcom/artifex/mupdf/fitz/Quad;->cross(FFFFFF)F

    move-result p6

    const/4 v0, 0x0

    cmpl-float v1, v7, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_1

    cmpl-float v4, p5, v0

    if-nez v4, :cond_1

    cmpl-float v4, p6, v0

    if-nez v4, :cond_1

    cmpl-float p1, p3, p1

    if-nez p1, :cond_0

    cmpl-float p1, p4, p2

    if-nez p1, :cond_0

    return v3

    :cond_0
    return v2

    :cond_1
    if-ltz v1, :cond_2

    cmpl-float p1, p5, v0

    if-ltz p1, :cond_2

    cmpl-float p1, p6, v0

    if-ltz p1, :cond_2

    return v3

    :cond_2
    cmpg-float p1, v7, v0

    if-gtz p1, :cond_3

    cmpg-float p1, p5, v0

    if-gtz p1, :cond_3

    cmpg-float p1, p6, v0

    if-gtz p1, :cond_3

    return v3

    :cond_3
    return v2
.end method
