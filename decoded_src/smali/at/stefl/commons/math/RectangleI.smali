.class public Lat/stefl/commons/math/RectangleI;
.super Ljava/lang/Object;
.source "RectangleI.java"


# instance fields
.field private final bottom:I

.field private final left:I

.field private final right:I

.field private final top:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput p1, p0, Lat/stefl/commons/math/RectangleI;->left:I

    .line 15
    iput p2, p0, Lat/stefl/commons/math/RectangleI;->top:I

    .line 16
    iput p3, p0, Lat/stefl/commons/math/RectangleI;->right:I

    .line 17
    iput p4, p0, Lat/stefl/commons/math/RectangleI;->bottom:I

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/RectangleD;)V
    .locals 5

    .line 21
    invoke-virtual {p1}, Lat/stefl/commons/math/RectangleD;->getLeft()D

    move-result-wide v0

    double-to-int v0, v0

    invoke-virtual {p1}, Lat/stefl/commons/math/RectangleD;->getTop()D

    move-result-wide v1

    double-to-int v1, v1

    invoke-virtual {p1}, Lat/stefl/commons/math/RectangleD;->getRight()D

    move-result-wide v2

    double-to-int v2, v2

    .line 22
    invoke-virtual {p1}, Lat/stefl/commons/math/RectangleD;->getBottom()D

    move-result-wide v3

    double-to-int p1, v3

    .line 21
    invoke-direct {p0, v0, v1, v2, p1}, Lat/stefl/commons/math/RectangleI;-><init>(IIII)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 43
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 44
    :cond_2
    check-cast p1, Lat/stefl/commons/math/RectangleI;

    .line 46
    iget v2, p0, Lat/stefl/commons/math/RectangleI;->bottom:I

    iget v3, p1, Lat/stefl/commons/math/RectangleI;->bottom:I

    if-eq v2, v3, :cond_3

    return v1

    .line 47
    :cond_3
    iget v2, p0, Lat/stefl/commons/math/RectangleI;->left:I

    iget v3, p1, Lat/stefl/commons/math/RectangleI;->left:I

    if-eq v2, v3, :cond_4

    return v1

    .line 48
    :cond_4
    iget v2, p0, Lat/stefl/commons/math/RectangleI;->right:I

    iget v3, p1, Lat/stefl/commons/math/RectangleI;->right:I

    if-eq v2, v3, :cond_5

    return v1

    .line 49
    :cond_5
    iget v2, p0, Lat/stefl/commons/math/RectangleI;->top:I

    iget p1, p1, Lat/stefl/commons/math/RectangleI;->top:I

    if-eq v2, p1, :cond_6

    return v1

    :cond_6
    return v0
.end method

.method public getAsRectangleD()Lat/stefl/commons/math/RectangleD;
    .locals 1

    .line 124
    new-instance v0, Lat/stefl/commons/math/RectangleD;

    invoke-direct {v0, p0}, Lat/stefl/commons/math/RectangleD;-><init>(Lat/stefl/commons/math/RectangleI;)V

    return-object v0
.end method

.method public getBottom()I
    .locals 1

    .line 84
    iget v0, p0, Lat/stefl/commons/math/RectangleI;->bottom:I

    return v0
.end method

.method public getCenter()Lat/stefl/commons/math/vector/Vector2i;
    .locals 4

    .line 88
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/RectangleI;->left:I

    iget v2, p0, Lat/stefl/commons/math/RectangleI;->right:I

    add-int/2addr v1, v2

    shr-int/lit8 v1, v1, 0x1

    iget v2, p0, Lat/stefl/commons/math/RectangleI;->top:I

    iget v3, p0, Lat/stefl/commons/math/RectangleI;->bottom:I

    add-int/2addr v2, v3

    shr-int/lit8 v2, v2, 0x1

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public getCenterD()Lat/stefl/commons/math/vector/Vector2d;
    .locals 7

    .line 92
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget v1, p0, Lat/stefl/commons/math/RectangleI;->left:I

    iget v2, p0, Lat/stefl/commons/math/RectangleI;->right:I

    add-int/2addr v1, v2

    int-to-double v1, v1

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    div-double/2addr v1, v3

    iget v5, p0, Lat/stefl/commons/math/RectangleI;->top:I

    iget v6, p0, Lat/stefl/commons/math/RectangleI;->bottom:I

    add-int/2addr v5, v6

    int-to-double v5, v5

    div-double/2addr v5, v3

    invoke-direct {v0, v1, v2, v5, v6}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public getHeight()I
    .locals 2

    .line 116
    iget v0, p0, Lat/stefl/commons/math/RectangleI;->bottom:I

    iget v1, p0, Lat/stefl/commons/math/RectangleI;->top:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public getLeft()I
    .locals 1

    .line 72
    iget v0, p0, Lat/stefl/commons/math/RectangleI;->left:I

    return v0
.end method

.method public getLeftBottom()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 108
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/RectangleI;->left:I

    iget v2, p0, Lat/stefl/commons/math/RectangleI;->bottom:I

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public getLeftTop()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 96
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/RectangleI;->left:I

    iget v2, p0, Lat/stefl/commons/math/RectangleI;->top:I

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public getRight()I
    .locals 1

    .line 80
    iget v0, p0, Lat/stefl/commons/math/RectangleI;->right:I

    return v0
.end method

.method public getRightBottom()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 104
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/RectangleI;->right:I

    iget v2, p0, Lat/stefl/commons/math/RectangleI;->bottom:I

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public getRightTop()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 100
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/RectangleI;->right:I

    iget v2, p0, Lat/stefl/commons/math/RectangleI;->top:I

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public getSize()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 120
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {p0}, Lat/stefl/commons/math/RectangleI;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lat/stefl/commons/math/RectangleI;->getHeight()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public getTop()I
    .locals 1

    .line 76
    iget v0, p0, Lat/stefl/commons/math/RectangleI;->top:I

    return v0
.end method

.method public getWidth()I
    .locals 2

    .line 112
    iget v0, p0, Lat/stefl/commons/math/RectangleI;->right:I

    iget v1, p0, Lat/stefl/commons/math/RectangleI;->left:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public hashCode()I
    .locals 3

    .line 30
    iget v0, p0, Lat/stefl/commons/math/RectangleI;->bottom:I

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 31
    iget v2, p0, Lat/stefl/commons/math/RectangleI;->left:I

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 32
    iget v2, p0, Lat/stefl/commons/math/RectangleI;->right:I

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 33
    iget v1, p0, Lat/stefl/commons/math/RectangleI;->top:I

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RectangeI [left="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 59
    iget v1, p0, Lat/stefl/commons/math/RectangleI;->left:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 60
    const-string v1, ", top="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    iget v1, p0, Lat/stefl/commons/math/RectangleI;->top:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 62
    const-string v1, ", right="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    iget v1, p0, Lat/stefl/commons/math/RectangleI;->right:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 64
    const-string v1, ", bottom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    iget v1, p0, Lat/stefl/commons/math/RectangleI;->bottom:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 66
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
