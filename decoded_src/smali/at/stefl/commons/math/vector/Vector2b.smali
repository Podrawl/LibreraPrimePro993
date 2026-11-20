.class public Lat/stefl/commons/math/vector/Vector2b;
.super Ljava/lang/Object;
.source "Vector2b.java"


# instance fields
.field private x:Z

.field private y:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput-boolean v0, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    iput-boolean v0, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector2b;)V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iget-boolean v0, p1, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    iput-boolean v0, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    .line 38
    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector3b;)V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3b;->getX()Z

    move-result v0

    iput-boolean v0, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    .line 43
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3b;->getY()Z

    move-result p1

    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    return-void
.end method

.method public constructor <init>(ZZ)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    .line 18
    iput-boolean p2, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    return-void
.end method

.method public varargs constructor <init>([Z)V
    .locals 3

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    array-length v0, p1

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    .line 30
    aget-boolean v0, p1, v1

    iput-boolean v0, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    .line 31
    aget-boolean p1, p1, v2

    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    return-void

    .line 27
    :cond_0
    aget-boolean p1, p1, v1

    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    iput-boolean p1, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    return-void

    .line 24
    :cond_1
    iput-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    iput-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    return-void
.end method


# virtual methods
.method public all()Z
    .locals 2

    .line 116
    iget-boolean v0, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    and-int/2addr v0, v1

    return v0
.end method

.method public and(Lat/stefl/commons/math/vector/Vector2b;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 3

    .line 133
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2b;-><init>()V

    .line 135
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    and-int/2addr v1, v2

    iput-boolean v1, v0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    .line 136
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    and-int/2addr p1, v1

    iput-boolean p1, v0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    return-object v0
.end method

.method public any()Z
    .locals 2

    .line 112
    iget-boolean v0, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    or-int/2addr v0, v1

    return v0
.end method

.method public equal(Lat/stefl/commons/math/vector/Vector2b;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 5

    .line 94
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2b;-><init>()V

    .line 96
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iput-boolean v1, v0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    .line 97
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    if-ne v1, p1, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    iput-boolean v3, v0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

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

    .line 55
    :cond_1
    instance-of v2, p1, Lat/stefl/commons/math/vector/Vector2b;

    if-nez v2, :cond_2

    return v0

    .line 56
    :cond_2
    check-cast p1, Lat/stefl/commons/math/vector/Vector2b;

    .line 58
    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    iget-boolean v3, p1, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    if-ne v2, v3, :cond_3

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    if-ne v2, p1, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public getX()Z
    .locals 1

    .line 62
    iget-boolean v0, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    return v0
.end method

.method public getXY()Lat/stefl/commons/math/vector/Vector2b;
    .locals 0

    return-object p0
.end method

.method public getY()Z
    .locals 1

    .line 66
    iget-boolean v0, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    return v0
.end method

.method public getYX()Lat/stefl/commons/math/vector/Vector2b;
    .locals 3

    .line 74
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public not()Lat/stefl/commons/math/vector/Vector2b;
    .locals 3

    .line 120
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    xor-int/lit8 v1, v1, 0x1

    iget-boolean v2, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    xor-int/lit8 v2, v2, 0x1

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public notEqual(Lat/stefl/commons/math/vector/Vector2b;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 5

    .line 103
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2b;-><init>()V

    .line 105
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iput-boolean v1, v0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    .line 106
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    if-eq v1, p1, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    iput-boolean v3, v0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    return-object v0
.end method

.method public or(Lat/stefl/commons/math/vector/Vector2b;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 3

    .line 124
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2b;-><init>()V

    .line 126
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    iget-boolean v2, p1, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    or-int/2addr v1, v2

    iput-boolean v1, v0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    .line 127
    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    or-int/2addr p1, v1

    iput-boolean p1, v0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    return-object v0
.end method

.method public setX(Z)Lat/stefl/commons/math/vector/Vector2b;
    .locals 2

    .line 78
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    invoke-direct {v0, p1, v1}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public setXY(Lat/stefl/commons/math/vector/Vector2b;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 0

    return-object p1
.end method

.method public setY(Z)Lat/stefl/commons/math/vector/Vector2b;
    .locals 2

    .line 82
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    invoke-direct {v0, v1, p1}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public setYX(Lat/stefl/commons/math/vector/Vector2b;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 2

    .line 90
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget-boolean v1, p1, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    iget-boolean p1, p1, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    invoke-direct {v0, v1, p1}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->x:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lat/stefl/commons/math/vector/Vector2b;->y:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
