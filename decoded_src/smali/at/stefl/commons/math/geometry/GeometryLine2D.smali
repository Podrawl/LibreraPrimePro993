.class public Lat/stefl/commons/math/geometry/GeometryLine2D;
.super Lat/stefl/commons/math/geometry/GeometryLineObject2D;
.source "GeometryLine2D.java"


# instance fields
.field public final normal:Lat/stefl/commons/math/vector/Vector2d;

.field public final pointA:Lat/stefl/commons/math/vector/Vector2d;

.field public final pointB:Lat/stefl/commons/math/vector/Vector2d;

.field public final vectorAB:Lat/stefl/commons/math/vector/Vector2d;


# direct methods
.method public constructor <init>(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Lat/stefl/commons/math/geometry/GeometryLineObject2D;-><init>()V

    .line 14
    iput-object p1, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointA:Lat/stefl/commons/math/vector/Vector2d;

    .line 15
    iput-object p2, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointB:Lat/stefl/commons/math/vector/Vector2d;

    .line 17
    invoke-virtual {p2, p1}, Lat/stefl/commons/math/vector/Vector2d;->sub(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->vectorAB:Lat/stefl/commons/math/vector/Vector2d;

    .line 18
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->turnLeft()Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p1

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->normalize()Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->normal:Lat/stefl/commons/math/vector/Vector2d;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 31
    :cond_1
    instance-of v2, p1, Lat/stefl/commons/math/geometry/GeometryLine2D;

    if-nez v2, :cond_2

    return v0

    .line 32
    :cond_2
    check-cast p1, Lat/stefl/commons/math/geometry/GeometryLine2D;

    .line 34
    iget-object v2, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointA:Lat/stefl/commons/math/vector/Vector2d;

    iget-object v3, p1, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointA:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v2, v3}, Lat/stefl/commons/math/vector/Vector2d;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointB:Lat/stefl/commons/math/vector/Vector2d;

    iget-object v3, p1, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointB:Lat/stefl/commons/math/vector/Vector2d;

    .line 35
    invoke-virtual {v2, v3}, Lat/stefl/commons/math/vector/Vector2d;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    :cond_3
    iget-object v2, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointA:Lat/stefl/commons/math/vector/Vector2d;

    iget-object v3, p1, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointB:Lat/stefl/commons/math/vector/Vector2d;

    .line 36
    invoke-virtual {v2, v3}, Lat/stefl/commons/math/vector/Vector2d;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointB:Lat/stefl/commons/math/vector/Vector2d;

    iget-object p1, p1, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointA:Lat/stefl/commons/math/vector/Vector2d;

    .line 37
    invoke-virtual {v2, p1}, Lat/stefl/commons/math/vector/Vector2d;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_4
    return v1

    :cond_5
    return v0
.end method

.method public getPointA()Lat/stefl/commons/math/vector/Vector2d;
    .locals 1

    .line 46
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointA:Lat/stefl/commons/math/vector/Vector2d;

    return-object v0
.end method

.method public getPointB()Lat/stefl/commons/math/vector/Vector2d;
    .locals 1

    .line 50
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointB:Lat/stefl/commons/math/vector/Vector2d;

    return-object v0
.end method

.method public getVectorAB()Lat/stefl/commons/math/vector/Vector2d;
    .locals 1

    .line 54
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->vectorAB:Lat/stefl/commons/math/vector/Vector2d;

    return-object v0
.end method

.method public getVectorBA()Lat/stefl/commons/math/vector/Vector2d;
    .locals 1

    .line 58
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->vectorAB:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2d;->negate()Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    .line 42
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointA:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2d;->hashCode()I

    move-result v0

    iget-object v1, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointB:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v1}, Lat/stefl/commons/math/vector/Vector2d;->hashCode()I

    move-result v1

    mul-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 23
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lat/stefl/commons/math/geometry/GeometryLine2D;

    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointA:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointB:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public transform(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/geometry/GeometryLine2D;
    .locals 2

    .line 63
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointA:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {p1, v0}, Lat/stefl/commons/math/matrix/Matrix3d;->mul(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v0

    .line 64
    iget-object v1, p0, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointB:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {p1, v1}, Lat/stefl/commons/math/matrix/Matrix3d;->mul(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p1

    .line 66
    new-instance v1, Lat/stefl/commons/math/geometry/GeometryLine2D;

    invoke-direct {v1, v0, p1}, Lat/stefl/commons/math/geometry/GeometryLine2D;-><init>(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)V

    return-object v1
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
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/geometry/GeometryLine2D;->transform(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/geometry/GeometryLine2D;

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
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/geometry/GeometryLine2D;->transform(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/geometry/GeometryLine2D;

    move-result-object p1

    return-object p1
.end method
