.class public Lat/stefl/commons/math/geometry/GeometryCircle2D;
.super Lat/stefl/commons/math/geometry/GeometryLineObject2D;
.source "GeometryCircle2D.java"


# instance fields
.field private final center:Lat/stefl/commons/math/vector/Vector2d;

.field private final radius:D


# direct methods
.method public constructor <init>(Lat/stefl/commons/math/vector/Vector2d;D)V
    .locals 0

    .line 11
    invoke-direct {p0}, Lat/stefl/commons/math/geometry/GeometryLineObject2D;-><init>()V

    .line 12
    iput-object p1, p0, Lat/stefl/commons/math/geometry/GeometryCircle2D;->center:Lat/stefl/commons/math/vector/Vector2d;

    .line 13
    iput-wide p2, p0, Lat/stefl/commons/math/geometry/GeometryCircle2D;->radius:D

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 26
    :cond_1
    instance-of v2, p1, Lat/stefl/commons/math/geometry/GeometryCircle2D;

    if-nez v2, :cond_2

    return v0

    .line 27
    :cond_2
    check-cast p1, Lat/stefl/commons/math/geometry/GeometryCircle2D;

    .line 29
    iget-object v2, p0, Lat/stefl/commons/math/geometry/GeometryCircle2D;->center:Lat/stefl/commons/math/vector/Vector2d;

    iget-object v3, p1, Lat/stefl/commons/math/geometry/GeometryCircle2D;->center:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v2, v3}, Lat/stefl/commons/math/vector/Vector2d;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-wide v2, p0, Lat/stefl/commons/math/geometry/GeometryCircle2D;->radius:D

    iget-wide v4, p1, Lat/stefl/commons/math/geometry/GeometryCircle2D;->radius:D

    cmpl-double p1, v2, v4

    if-nez p1, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public getCenter()Lat/stefl/commons/math/vector/Vector2d;
    .locals 1

    .line 40
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryCircle2D;->center:Lat/stefl/commons/math/vector/Vector2d;

    return-object v0
.end method

.method public getRadius()D
    .locals 2

    .line 44
    iget-wide v0, p0, Lat/stefl/commons/math/geometry/GeometryCircle2D;->radius:D

    return-wide v0
.end method

.method public hashCode()I
    .locals 5

    .line 35
    iget-wide v0, p0, Lat/stefl/commons/math/geometry/GeometryCircle2D;->radius:D

    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    .line 36
    iget-object v2, p0, Lat/stefl/commons/math/geometry/GeometryCircle2D;->center:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v2}, Lat/stefl/commons/math/vector/Vector2d;->hashCode()I

    move-result v2

    long-to-int v3, v0

    const/16 v4, 0x20

    shr-long/2addr v0, v4

    long-to-int v0, v0

    xor-int/2addr v0, v3

    mul-int/2addr v2, v0

    return v2
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lat/stefl/commons/math/geometry/GeometryCircle2D;

    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lat/stefl/commons/math/geometry/GeometryCircle2D;->center:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lat/stefl/commons/math/geometry/GeometryCircle2D;->radius:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public transform(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/geometry/GeometryCircle2D;
    .locals 3

    .line 49
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryCircle2D;->center:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {p1, v0}, Lat/stefl/commons/math/matrix/Matrix3d;->mul(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p1

    .line 51
    new-instance v0, Lat/stefl/commons/math/geometry/GeometryCircle2D;

    iget-wide v1, p0, Lat/stefl/commons/math/geometry/GeometryCircle2D;->radius:D

    invoke-direct {v0, p1, v1, v2}, Lat/stefl/commons/math/geometry/GeometryCircle2D;-><init>(Lat/stefl/commons/math/vector/Vector2d;D)V

    return-object v0
.end method

.method public bridge synthetic transform(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/geometry/GeometryLineObject2D;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 6
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/geometry/GeometryCircle2D;->transform(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/geometry/GeometryCircle2D;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic transform(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/geometry/GeometryObject2D;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 6
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/geometry/GeometryCircle2D;->transform(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/geometry/GeometryCircle2D;

    move-result-object p1

    return-object p1
.end method
