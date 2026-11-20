.class public Lcom/artifex/mupdf/fitz/Point;
.super Ljava/lang/Object;
.source "Point.java"


# instance fields
.field public x:F

.field public y:F


# direct methods
.method public constructor <init>(FF)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput p1, p0, Lcom/artifex/mupdf/fitz/Point;->x:F

    .line 34
    iput p2, p0, Lcom/artifex/mupdf/fitz/Point;->y:F

    return-void
.end method

.method public constructor <init>(Lcom/artifex/mupdf/fitz/Point;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iget v0, p1, Lcom/artifex/mupdf/fitz/Point;->x:F

    iput v0, p0, Lcom/artifex/mupdf/fitz/Point;->x:F

    .line 39
    iget p1, p1, Lcom/artifex/mupdf/fitz/Point;->y:F

    iput p1, p0, Lcom/artifex/mupdf/fitz/Point;->y:F

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 57
    instance-of v0, p1, Lcom/artifex/mupdf/fitz/Point;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 59
    :cond_0
    check-cast p1, Lcom/artifex/mupdf/fitz/Point;

    .line 60
    iget v0, p0, Lcom/artifex/mupdf/fitz/Point;->x:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Point;->x:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_1

    iget v0, p0, Lcom/artifex/mupdf/fitz/Point;->y:F

    iget p1, p1, Lcom/artifex/mupdf/fitz/Point;->y:F

    cmpl-float p1, v0, p1

    if-nez p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 65
    iget v0, p0, Lcom/artifex/mupdf/fitz/Point;->x:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget v1, p0, Lcom/artifex/mupdf/fitz/Point;->y:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/artifex/mupdf/fitz/Point;->x:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/artifex/mupdf/fitz/Point;->y:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public transform(Lcom/artifex/mupdf/fitz/Matrix;)Lcom/artifex/mupdf/fitz/Point;
    .locals 4

    .line 47
    iget v0, p0, Lcom/artifex/mupdf/fitz/Point;->x:F

    .line 49
    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->a:F

    mul-float/2addr v1, v0

    iget v2, p0, Lcom/artifex/mupdf/fitz/Point;->y:F

    iget v3, p1, Lcom/artifex/mupdf/fitz/Matrix;->c:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p1, Lcom/artifex/mupdf/fitz/Matrix;->e:F

    add-float/2addr v1, v2

    iput v1, p0, Lcom/artifex/mupdf/fitz/Point;->x:F

    .line 50
    iget v1, p1, Lcom/artifex/mupdf/fitz/Matrix;->b:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/artifex/mupdf/fitz/Point;->y:F

    iget v2, p1, Lcom/artifex/mupdf/fitz/Matrix;->d:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget p1, p1, Lcom/artifex/mupdf/fitz/Matrix;->f:F

    add-float/2addr v0, p1

    iput v0, p0, Lcom/artifex/mupdf/fitz/Point;->y:F

    return-object p0
.end method
