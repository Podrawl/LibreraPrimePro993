.class public Lat/stefl/commons/math/vector/Vector3b;
.super Ljava/lang/Object;
.source "Vector3b.java"


# instance fields
.field private x:Z

.field private y:Z

.field private z:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 10
    iput-boolean v0, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iput-boolean v0, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iput-boolean v0, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector3b;)V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iget-boolean v0, p1, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iput-boolean v0, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    .line 64
    iget-boolean v0, p1, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iput-boolean v0, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    .line 65
    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector3b;Z)V
    .locals 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iget-boolean v0, p1, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iput-boolean v0, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    .line 52
    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    .line 53
    iput-boolean p2, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    return-void
.end method

.method public constructor <init>(ZLat/stefl/commons/math/vector/Vector3b;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    .line 58
    iget-boolean p1, p2, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    .line 59
    iget-boolean p1, p2, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    return-void
.end method

.method public constructor <init>(ZZ)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    .line 19
    iput-boolean p2, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    const/4 p1, 0x0

    .line 20
    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    return-void
.end method

.method public constructor <init>(ZZZ)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    .line 25
    iput-boolean p2, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    .line 26
    iput-boolean p3, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    return-void
.end method

.method public varargs constructor <init>([Z)V
    .locals 4

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    array-length v0, p1

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    .line 43
    aget-boolean v0, p1, v1

    iput-boolean v0, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    .line 44
    aget-boolean v0, p1, v2

    iput-boolean v0, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    .line 45
    aget-boolean p1, p1, v3

    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    return-void

    .line 38
    :cond_0
    aget-boolean v0, p1, v1

    iput-boolean v0, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    .line 39
    aget-boolean p1, p1, v2

    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    .line 40
    iput-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    return-void

    .line 35
    :cond_1
    aget-boolean p1, p1, v1

    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    return-void

    .line 32
    :cond_2
    iput-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iput-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iput-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    return-void
.end method


# virtual methods
.method public all()Z
    .locals 2

    .line 228
    iget-boolean v0, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    and-int/2addr v0, v1

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    and-int/2addr v0, v1

    return v0
.end method

.method public and(Lat/stefl/commons/math/vector/Vector3b;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 3

    .line 246
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3b;-><init>()V

    .line 248
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    and-int/2addr v1, v2

    iput-boolean v1, v0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    .line 249
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    and-int/2addr v1, v2

    iput-boolean v1, v0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    .line 250
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    and-int/2addr p1, v1

    iput-boolean p1, v0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    return-object v0
.end method

.method public any()Z
    .locals 2

    .line 224
    iget-boolean v0, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    or-int/2addr v0, v1

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    or-int/2addr v0, v1

    return v0
.end method

.method public equal(Lat/stefl/commons/math/vector/Vector3b;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 5

    .line 204
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3b;-><init>()V

    .line 206
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iput-boolean v1, v0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    .line 207
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    if-ne v1, v2, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    move v1, v4

    :goto_1
    iput-boolean v1, v0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    .line 208
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    if-ne v1, p1, :cond_2

    goto :goto_2

    :cond_2
    move v3, v4

    :goto_2
    iput-boolean v3, v0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 77
    :cond_1
    instance-of v2, p1, Lat/stefl/commons/math/vector/Vector3b;

    if-nez v2, :cond_2

    return v0

    .line 78
    :cond_2
    check-cast p1, Lat/stefl/commons/math/vector/Vector3b;

    .line 80
    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v3, p1, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    if-ne v2, v3, :cond_3

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean v3, p1, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    if-ne v2, v3, :cond_3

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    if-ne v2, p1, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public getX()Z
    .locals 1

    .line 84
    iget-boolean v0, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    return v0
.end method

.method public getXY()Lat/stefl/commons/math/vector/Vector2b;
    .locals 3

    .line 96
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public getXYZ()Lat/stefl/commons/math/vector/Vector3b;
    .locals 0

    return-object p0
.end method

.method public getXZ()Lat/stefl/commons/math/vector/Vector2b;
    .locals 3

    .line 100
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public getXZY()Lat/stefl/commons/math/vector/Vector3b;
    .locals 4

    .line 124
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iget-boolean v3, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public getY()Z
    .locals 1

    .line 88
    iget-boolean v0, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    return v0
.end method

.method public getYX()Lat/stefl/commons/math/vector/Vector2b;
    .locals 3

    .line 104
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public getYXZ()Lat/stefl/commons/math/vector/Vector3b;
    .locals 4

    .line 128
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v3, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public getYZ()Lat/stefl/commons/math/vector/Vector2b;
    .locals 3

    .line 108
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public getYZX()Lat/stefl/commons/math/vector/Vector3b;
    .locals 4

    .line 132
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iget-boolean v3, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public getZ()Z
    .locals 1

    .line 92
    iget-boolean v0, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    return v0
.end method

.method public getZX()Lat/stefl/commons/math/vector/Vector2b;
    .locals 3

    .line 112
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public getZXY()Lat/stefl/commons/math/vector/Vector3b;
    .locals 4

    .line 136
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v3, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public getZY()Lat/stefl/commons/math/vector/Vector2b;
    .locals 3

    .line 116
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public getZYX()Lat/stefl/commons/math/vector/Vector3b;
    .locals 4

    .line 140
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean v3, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public not()Lat/stefl/commons/math/vector/Vector3b;
    .locals 4

    .line 232
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    xor-int/lit8 v1, v1, 0x1

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    xor-int/lit8 v2, v2, 0x1

    iget-boolean v3, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    xor-int/lit8 v3, v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public notEqual(Lat/stefl/commons/math/vector/Vector3b;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 5

    .line 214
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3b;-><init>()V

    .line 216
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iput-boolean v1, v0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    .line 217
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    if-eq v1, v2, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    move v1, v4

    :goto_1
    iput-boolean v1, v0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    .line 218
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    if-eq v1, p1, :cond_2

    goto :goto_2

    :cond_2
    move v3, v4

    :goto_2
    iput-boolean v3, v0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    return-object v0
.end method

.method public or(Lat/stefl/commons/math/vector/Vector3b;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 3

    .line 236
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3b;-><init>()V

    .line 238
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    or-int/2addr v1, v2

    iput-boolean v1, v0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    .line 239
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    or-int/2addr v1, v2

    iput-boolean v1, v0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    .line 240
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    or-int/2addr p1, v1

    iput-boolean p1, v0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    return-object v0
.end method

.method public setX(Z)Lat/stefl/commons/math/vector/Vector3b;
    .locals 3

    .line 144
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    invoke-direct {v0, p1, v1, v2}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public setXY(Lat/stefl/commons/math/vector/Vector3b;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 2

    .line 156
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    invoke-direct {v0, p1, v1}, Lat/stefl/commons/math/vector/Vector3b;-><init>(Lat/stefl/commons/math/vector/Vector3b;Z)V

    return-object v0
.end method

.method public setXYZ(Lat/stefl/commons/math/vector/Vector3b;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 0

    return-object p1
.end method

.method public setXZ(Lat/stefl/commons/math/vector/Vector3b;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 3

    .line 160
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p1, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public setXZY(Lat/stefl/commons/math/vector/Vector3b;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 3

    .line 184
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p1, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public setY(Z)Lat/stefl/commons/math/vector/Vector3b;
    .locals 3

    .line 148
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    invoke-direct {v0, v1, p1, v2}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public setYX(Lat/stefl/commons/math/vector/Vector3b;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 3

    .line 164
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p1, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    invoke-direct {v0, v1, p1, v2}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public setYXZ(Lat/stefl/commons/math/vector/Vector3b;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 3

    .line 188
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p1, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public setYZ(Lat/stefl/commons/math/vector/Vector3b;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 2

    .line 168
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    invoke-direct {v0, v1, p1}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZLat/stefl/commons/math/vector/Vector3b;)V

    return-object v0
.end method

.method public setYZX(Lat/stefl/commons/math/vector/Vector3b;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 3

    .line 192
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p1, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public setZ(Z)Lat/stefl/commons/math/vector/Vector3b;
    .locals 3

    .line 152
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public setZX(Lat/stefl/commons/math/vector/Vector3b;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 3

    .line 172
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p1, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public setZXY(Lat/stefl/commons/math/vector/Vector3b;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 3

    .line 196
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p1, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public setZY(Lat/stefl/commons/math/vector/Vector3b;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 3

    .line 176
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public setZYX(Lat/stefl/commons/math/vector/Vector3b;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 3

    .line 200
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-boolean v1, p1, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->x:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector3b;->y:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector3b;->z:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
