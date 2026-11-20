.class public Lat/stefl/commons/math/geometry/GeometryPoint2D;
.super Lat/stefl/commons/math/geometry/GeometryPointObject2D;
.source "GeometryPoint2D.java"


# instance fields
.field private final point:Lat/stefl/commons/math/vector/Vector2d;


# direct methods
.method public constructor <init>(Lat/stefl/commons/math/vector/Vector2d;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Lat/stefl/commons/math/geometry/GeometryPointObject2D;-><init>()V

    .line 11
    iput-object p1, p0, Lat/stefl/commons/math/geometry/GeometryPoint2D;->point:Lat/stefl/commons/math/vector/Vector2d;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 23
    :cond_1
    instance-of v1, p1, Lat/stefl/commons/math/geometry/GeometryPoint2D;

    if-nez v1, :cond_2

    return v0

    .line 24
    :cond_2
    check-cast p1, Lat/stefl/commons/math/geometry/GeometryPoint2D;

    .line 26
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryPoint2D;->point:Lat/stefl/commons/math/vector/Vector2d;

    iget-object p1, p1, Lat/stefl/commons/math/geometry/GeometryPoint2D;->point:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0, p1}, Lat/stefl/commons/math/vector/Vector2d;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getPoint()Lat/stefl/commons/math/vector/Vector2d;
    .locals 1

    .line 35
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryPoint2D;->point:Lat/stefl/commons/math/vector/Vector2d;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 31
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryPoint2D;->point:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2d;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lat/stefl/commons/math/geometry/GeometryPoint2D;

    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lat/stefl/commons/math/geometry/GeometryPoint2D;->point:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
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
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/geometry/GeometryPoint2D;->transform(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/geometry/GeometryPoint2D;

    move-result-object p1

    return-object p1
.end method

.method public transform(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/geometry/GeometryPoint2D;
    .locals 1

    .line 40
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryPoint2D;->point:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {p1, v0}, Lat/stefl/commons/math/matrix/Matrix3d;->mul(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p1

    .line 42
    new-instance v0, Lat/stefl/commons/math/geometry/GeometryPoint2D;

    invoke-direct {v0, p1}, Lat/stefl/commons/math/geometry/GeometryPoint2D;-><init>(Lat/stefl/commons/math/vector/Vector2d;)V

    return-object v0
.end method

.method public bridge synthetic transform(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/geometry/GeometryPointObject2D;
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
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/geometry/GeometryPoint2D;->transform(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/geometry/GeometryPoint2D;

    move-result-object p1

    return-object p1
.end method
