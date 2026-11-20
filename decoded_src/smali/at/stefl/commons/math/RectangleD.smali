.class public Lat/stefl/commons/math/RectangleD;
.super Ljava/lang/Object;
.source "RectangleD.java"


# instance fields
.field private final bottom:D

.field private final left:D

.field private final right:D

.field private final top:D


# direct methods
.method public constructor <init>(DDDD)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-wide p1, p0, Lat/stefl/commons/math/RectangleD;->left:D

    .line 14
    iput-wide p3, p0, Lat/stefl/commons/math/RectangleD;->top:D

    .line 15
    iput-wide p5, p0, Lat/stefl/commons/math/RectangleD;->right:D

    .line 16
    iput-wide p7, p0, Lat/stefl/commons/math/RectangleD;->bottom:D

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/RectangleI;)V
    .locals 10

    .line 20
    invoke-virtual {p1}, Lat/stefl/commons/math/RectangleI;->getLeft()I

    move-result v0

    int-to-double v2, v0

    invoke-virtual {p1}, Lat/stefl/commons/math/RectangleI;->getTop()I

    move-result v0

    int-to-double v4, v0

    invoke-virtual {p1}, Lat/stefl/commons/math/RectangleI;->getRight()I

    move-result v0

    int-to-double v6, v0

    invoke-virtual {p1}, Lat/stefl/commons/math/RectangleI;->getBottom()I

    move-result p1

    int-to-double v8, p1

    move-object v1, p0

    invoke-direct/range {v1 .. v9}, Lat/stefl/commons/math/RectangleD;-><init>(DDDD)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 46
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 47
    :cond_2
    check-cast p1, Lat/stefl/commons/math/RectangleD;

    .line 49
    iget-wide v2, p0, Lat/stefl/commons/math/RectangleD;->bottom:D

    iget-wide v4, p1, Lat/stefl/commons/math/RectangleD;->bottom:D

    cmpl-double v2, v2, v4

    if-eqz v2, :cond_3

    return v1

    .line 50
    :cond_3
    iget-wide v2, p0, Lat/stefl/commons/math/RectangleD;->left:D

    iget-wide v4, p1, Lat/stefl/commons/math/RectangleD;->left:D

    cmpl-double v2, v2, v4

    if-eqz v2, :cond_4

    return v1

    .line 51
    :cond_4
    iget-wide v2, p0, Lat/stefl/commons/math/RectangleD;->right:D

    iget-wide v4, p1, Lat/stefl/commons/math/RectangleD;->right:D

    cmpl-double v2, v2, v4

    if-eqz v2, :cond_5

    return v1

    .line 52
    :cond_5
    iget-wide v2, p0, Lat/stefl/commons/math/RectangleD;->top:D

    iget-wide v4, p1, Lat/stefl/commons/math/RectangleD;->top:D

    cmpl-double p1, v2, v4

    if-eqz p1, :cond_6

    return v1

    :cond_6
    return v0
.end method

.method public getAsRectangleI()Lat/stefl/commons/math/RectangleI;
    .locals 1

    .line 123
    new-instance v0, Lat/stefl/commons/math/RectangleI;

    invoke-direct {v0, p0}, Lat/stefl/commons/math/RectangleI;-><init>(Lat/stefl/commons/math/RectangleD;)V

    return-object v0
.end method

.method public getBottom()D
    .locals 2

    .line 87
    iget-wide v0, p0, Lat/stefl/commons/math/RectangleD;->bottom:D

    return-wide v0
.end method

.method public getCenter()Lat/stefl/commons/math/vector/Vector2d;
    .locals 9

    .line 91
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/RectangleD;->left:D

    iget-wide v3, p0, Lat/stefl/commons/math/RectangleD;->right:D

    add-double/2addr v1, v3

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    div-double/2addr v1, v3

    iget-wide v5, p0, Lat/stefl/commons/math/RectangleD;->top:D

    iget-wide v7, p0, Lat/stefl/commons/math/RectangleD;->bottom:D

    add-double/2addr v5, v7

    div-double/2addr v5, v3

    invoke-direct {v0, v1, v2, v5, v6}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public getHeight()D
    .locals 4

    .line 115
    iget-wide v0, p0, Lat/stefl/commons/math/RectangleD;->bottom:D

    iget-wide v2, p0, Lat/stefl/commons/math/RectangleD;->top:D

    sub-double/2addr v0, v2

    return-wide v0
.end method

.method public getLeft()D
    .locals 2

    .line 75
    iget-wide v0, p0, Lat/stefl/commons/math/RectangleD;->left:D

    return-wide v0
.end method

.method public getLeftBottom()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 107
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/RectangleD;->left:D

    iget-wide v3, p0, Lat/stefl/commons/math/RectangleD;->bottom:D

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public getLeftTop()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 95
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/RectangleD;->left:D

    iget-wide v3, p0, Lat/stefl/commons/math/RectangleD;->top:D

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public getRight()D
    .locals 2

    .line 83
    iget-wide v0, p0, Lat/stefl/commons/math/RectangleD;->right:D

    return-wide v0
.end method

.method public getRightBottom()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 103
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/RectangleD;->right:D

    iget-wide v3, p0, Lat/stefl/commons/math/RectangleD;->bottom:D

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public getRightTop()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 99
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/RectangleD;->right:D

    iget-wide v3, p0, Lat/stefl/commons/math/RectangleD;->top:D

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public getSize()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 119
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {p0}, Lat/stefl/commons/math/RectangleD;->getWidth()D

    move-result-wide v1

    invoke-virtual {p0}, Lat/stefl/commons/math/RectangleD;->getHeight()D

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public getTop()D
    .locals 2

    .line 79
    iget-wide v0, p0, Lat/stefl/commons/math/RectangleD;->top:D

    return-wide v0
.end method

.method public getWidth()D
    .locals 4

    .line 111
    iget-wide v0, p0, Lat/stefl/commons/math/RectangleD;->right:D

    iget-wide v2, p0, Lat/stefl/commons/math/RectangleD;->left:D

    sub-double/2addr v0, v2

    return-wide v0
.end method

.method public hashCode()I
    .locals 7

    .line 29
    iget-wide v0, p0, Lat/stefl/commons/math/RectangleD;->bottom:D

    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    const/16 v2, 0x20

    ushr-long v3, v0, v2

    xor-long/2addr v0, v3

    long-to-int v0, v0

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    .line 31
    iget-wide v3, p0, Lat/stefl/commons/math/RectangleD;->left:D

    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v3

    mul-int/2addr v0, v1

    ushr-long v5, v3, v2

    xor-long/2addr v3, v5

    long-to-int v3, v3

    add-int/2addr v0, v3

    .line 33
    iget-wide v3, p0, Lat/stefl/commons/math/RectangleD;->right:D

    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v3

    mul-int/2addr v0, v1

    ushr-long v5, v3, v2

    xor-long/2addr v3, v5

    long-to-int v3, v3

    add-int/2addr v0, v3

    .line 35
    iget-wide v3, p0, Lat/stefl/commons/math/RectangleD;->top:D

    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v3

    mul-int/2addr v0, v1

    ushr-long v1, v3, v2

    xor-long/2addr v1, v3

    long-to-int v1, v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RectangeD [left="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 62
    iget-wide v1, p0, Lat/stefl/commons/math/RectangleD;->left:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 63
    const-string v1, ", top="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    iget-wide v1, p0, Lat/stefl/commons/math/RectangleD;->top:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 65
    const-string v1, ", right="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    iget-wide v1, p0, Lat/stefl/commons/math/RectangleD;->right:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 67
    const-string v1, ", bottom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    iget-wide v1, p0, Lat/stefl/commons/math/RectangleD;->bottom:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 69
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
