.class public Lat/stefl/commons/math/matrix/Matrix2d;
.super Ljava/lang/Object;
.source "Matrix2d.java"


# static fields
.field public static final IDENTITY:Lat/stefl/commons/math/matrix/Matrix2d;


# instance fields
.field private m00:D

.field private m01:D

.field private m10:D

.field private m11:D


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 8
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>(D)V

    sput-object v0, Lat/stefl/commons/math/matrix/Matrix2d;->IDENTITY:Lat/stefl/commons/math/matrix/Matrix2d;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 14
    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 15
    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 16
    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 17
    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-void
.end method

.method public constructor <init>(D)V
    .locals 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    const-wide/16 v0, 0x0

    .line 22
    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 23
    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 24
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-void
.end method

.method public constructor <init>(DD)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    const-wide/16 p1, 0x0

    .line 29
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 30
    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 31
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-void
.end method

.method public constructor <init>(DDD)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 36
    iput-wide p5, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 37
    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    const-wide/16 p1, 0x0

    .line 38
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-void
.end method

.method public constructor <init>(DDDD)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 43
    iput-wide p5, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 44
    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 45
    iput-wide p7, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-void
.end method

.method public constructor <init>(DDLat/stefl/commons/math/vector/Vector2d;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 92
    invoke-virtual {p5}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 93
    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 94
    invoke-virtual {p5}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/matrix/Matrix3d;)V
    .locals 2

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix3d;->getM00()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 106
    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix3d;->getM01()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 107
    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix3d;->getM10()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 108
    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix3d;->getM11()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector2d;DD)V
    .locals 2

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 85
    iput-wide p2, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 86
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 87
    iput-wide p4, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)V
    .locals 2

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 99
    invoke-virtual {p2}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 100
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 101
    invoke-virtual {p2}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-void
.end method

.method public varargs constructor <init>([D)V
    .locals 8

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    array-length v0, p1

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v0, v4, :cond_2

    const/4 v5, 0x2

    if-eq v0, v5, :cond_1

    const/4 v6, 0x3

    if-eq v0, v6, :cond_0

    .line 75
    aget-wide v0, p1, v3

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 76
    aget-wide v0, p1, v5

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 77
    aget-wide v0, p1, v4

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 78
    aget-wide v0, p1, v6

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-void

    .line 69
    :cond_0
    aget-wide v6, p1, v3

    iput-wide v6, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 70
    aget-wide v5, p1, v5

    iput-wide v5, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 71
    aget-wide v3, p1, v4

    iput-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 72
    iput-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-void

    .line 63
    :cond_1
    aget-wide v5, p1, v3

    iput-wide v5, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 64
    iput-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 65
    aget-wide v3, p1, v4

    iput-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 66
    iput-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-void

    .line 57
    :cond_2
    aget-wide v3, p1, v3

    iput-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 58
    iput-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 59
    iput-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 60
    iput-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-void

    .line 51
    :cond_3
    iput-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 52
    iput-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 53
    iput-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 54
    iput-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-void
.end method

.method public static rotation(D)Lat/stefl/commons/math/matrix/Matrix2d;
    .locals 9

    .line 282
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    neg-double v5, v5

    .line 283
    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    invoke-direct/range {v0 .. v8}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>(DDDD)V

    return-object v0
.end method


# virtual methods
.method public add(D)Lat/stefl/commons/math/matrix/Matrix2d;
    .locals 3

    .line 198
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    invoke-direct {v0}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>()V

    .line 200
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 201
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 202
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 203
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-object v0
.end method

.method public add(Lat/stefl/commons/math/matrix/Matrix2d;)Lat/stefl/commons/math/matrix/Matrix2d;
    .locals 5

    .line 209
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    invoke-direct {v0}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>()V

    .line 211
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 212
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 213
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 214
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-object v0
.end method

.method public determinant()D
    .locals 6

    .line 186
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    mul-double/2addr v0, v2

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    iget-wide v4, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    mul-double/2addr v2, v4

    sub-double/2addr v0, v2

    return-wide v0
.end method

.method public div(D)Lat/stefl/commons/math/matrix/Matrix2d;
    .locals 3

    .line 271
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    invoke-direct {v0}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>()V

    .line 273
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 274
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 275
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 276
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 121
    :cond_1
    instance-of v2, p1, Lat/stefl/commons/math/matrix/Matrix2d;

    if-nez v2, :cond_2

    return v0

    .line 122
    :cond_2
    check-cast p1, Lat/stefl/commons/math/matrix/Matrix2d;

    .line 124
    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    iget-wide v4, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    cmpl-double v2, v2, v4

    if-nez v2, :cond_3

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    iget-wide v4, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    cmpl-double v2, v2, v4

    if-nez v2, :cond_3

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    iget-wide v4, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    cmpl-double v2, v2, v4

    if-nez v2, :cond_3

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    iget-wide v4, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    cmpl-double p1, v2, v4

    if-nez p1, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public getColumn0()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 154
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    iget-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public getColumn1()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 158
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    iget-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public getM00()D
    .locals 2

    .line 138
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    return-wide v0
.end method

.method public getM01()D
    .locals 2

    .line 146
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    return-wide v0
.end method

.method public getM10()D
    .locals 2

    .line 142
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    return-wide v0
.end method

.method public getM11()D
    .locals 2

    .line 150
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-wide v0
.end method

.method public hashCode()I
    .locals 6

    .line 130
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    .line 131
    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    const-wide/16 v4, 0x25

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 132
    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    const-wide/16 v4, 0x29

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 133
    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    const-wide/16 v4, 0x2b

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    long-to-int v2, v0

    const/16 v3, 0x20

    shr-long/2addr v0, v3

    long-to-int v0, v0

    xor-int/2addr v0, v2

    return v0
.end method

.method public mul(D)Lat/stefl/commons/math/matrix/Matrix2d;
    .locals 3

    .line 242
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    invoke-direct {v0}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>()V

    .line 244
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 245
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 246
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 247
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-object v0
.end method

.method public mul(Lat/stefl/commons/math/matrix/Matrix2d;)Lat/stefl/commons/math/matrix/Matrix2d;
    .locals 9

    .line 260
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    invoke-direct {v0}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>()V

    .line 262
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    mul-double/2addr v1, v3

    iget-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    iget-wide v5, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    mul-double v7, v3, v5

    add-double/2addr v1, v7

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 263
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    iget-wide v7, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    mul-double/2addr v1, v7

    iget-wide v7, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    mul-double/2addr v5, v7

    add-double/2addr v1, v5

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 264
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    iget-wide v5, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    mul-double/2addr v1, v5

    iget-wide v5, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 265
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    mul-double/2addr v1, v3

    mul-double/2addr v7, v5

    add-double/2addr v1, v7

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-object v0
.end method

.method public mul(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;
    .locals 8

    .line 253
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v2

    mul-double/2addr v0, v2

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v4

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    .line 254
    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v4

    mul-double/2addr v2, v4

    iget-wide v4, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v6

    mul-double/2addr v4, v6

    add-double/2addr v2, v4

    .line 256
    new-instance p1, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {p1, v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object p1
.end method

.method public negate()Lat/stefl/commons/math/matrix/Matrix2d;
    .locals 9

    .line 190
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    neg-double v1, v1

    iget-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    neg-double v3, v3

    iget-wide v5, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    neg-double v5, v5

    iget-wide v7, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    neg-double v7, v7

    invoke-direct/range {v0 .. v8}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>(DDDD)V

    return-object v0
.end method

.method public setColumn0(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/matrix/Matrix2d;
    .locals 6

    .line 178
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    iget-wide v4, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>(Lat/stefl/commons/math/vector/Vector2d;DD)V

    return-object v0
.end method

.method public setColumn1(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/matrix/Matrix2d;
    .locals 6

    .line 182
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    iget-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>(DDLat/stefl/commons/math/vector/Vector2d;)V

    return-object v0
.end method

.method public setM00(D)Lat/stefl/commons/math/matrix/Matrix2d;
    .locals 9

    .line 162
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    iget-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    iget-wide v5, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    iget-wide v7, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    move-wide v1, p1

    invoke-direct/range {v0 .. v8}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>(DDDD)V

    return-object v0
.end method

.method public setM01(D)Lat/stefl/commons/math/matrix/Matrix2d;
    .locals 9

    .line 170
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    iget-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    iget-wide v7, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    move-wide v5, p1

    invoke-direct/range {v0 .. v8}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>(DDDD)V

    return-object v0
.end method

.method public setM10(D)Lat/stefl/commons/math/matrix/Matrix2d;
    .locals 9

    .line 166
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    iget-wide v5, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    iget-wide v7, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    move-wide v3, p1

    invoke-direct/range {v0 .. v8}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>(DDDD)V

    return-object v0
.end method

.method public setM11(D)Lat/stefl/commons/math/matrix/Matrix2d;
    .locals 9

    .line 174
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    iget-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    iget-wide v5, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    move-wide v7, p1

    invoke-direct/range {v0 .. v8}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>(DDDD)V

    return-object v0
.end method

.method public sub(D)Lat/stefl/commons/math/matrix/Matrix2d;
    .locals 3

    .line 220
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    invoke-direct {v0}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>()V

    .line 222
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 223
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 224
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 225
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-object v0
.end method

.method public sub(Lat/stefl/commons/math/matrix/Matrix2d;)Lat/stefl/commons/math/matrix/Matrix2d;
    .locals 5

    .line 231
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    invoke-direct {v0}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>()V

    .line 233
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    .line 234
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    .line 235
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    .line 236
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "]"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v4, Lat/stefl/commons/util/string/StringUtil;->NEW_LINE:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v4, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public transpose()Lat/stefl/commons/math/matrix/Matrix2d;
    .locals 9

    .line 194
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m00:D

    iget-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m01:D

    iget-wide v5, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m10:D

    iget-wide v7, p0, Lat/stefl/commons/math/matrix/Matrix2d;->m11:D

    invoke-direct/range {v0 .. v8}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>(DDDD)V

    return-object v0
.end method
