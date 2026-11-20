.class public Lat/stefl/commons/math/geometry/GeometryPointLineIntersection2D;
.super Lat/stefl/commons/math/geometry/GeometryPointLineObjectIntersection2D;
.source "GeometryPointLineIntersection2D.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/commons/math/geometry/GeometryPointLineObjectIntersection2D<",
        "Lat/stefl/commons/math/geometry/GeometryPoint2D;",
        "Lat/stefl/commons/math/geometry/GeometryLine2D;",
        "Lat/stefl/commons/math/geometry/GeometryPoint2D;",
        ">;"
    }
.end annotation


# instance fields
.field private intersectionPoints:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lat/stefl/commons/math/geometry/GeometryPoint2D;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lat/stefl/commons/math/geometry/GeometryPoint2D;Lat/stefl/commons/math/geometry/GeometryLine2D;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1, p2}, Lat/stefl/commons/math/geometry/GeometryPointLineObjectIntersection2D;-><init>(Lat/stefl/commons/math/geometry/GeometryPointObject2D;Lat/stefl/commons/math/geometry/GeometryLineObject2D;)V

    .line 12
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lat/stefl/commons/math/geometry/GeometryPointLineIntersection2D;->intersectionPoints:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method protected calcIntersectionPointsImpl()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lat/stefl/commons/math/geometry/GeometryPoint2D;",
            ">;"
        }
    .end annotation

    .line 47
    invoke-virtual {p0}, Lat/stefl/commons/math/geometry/GeometryPointLineIntersection2D;->testIntersectionImpl()Z

    .line 48
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryPointLineIntersection2D;->intersectionPoints:Ljava/util/Set;

    return-object v0
.end method

.method protected testIntersectionImpl()Z
    .locals 8

    .line 21
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryPointLineIntersection2D;->geometryObject1:Lat/stefl/commons/math/geometry/GeometryObject2D;

    check-cast v0, Lat/stefl/commons/math/geometry/GeometryPoint2D;

    invoke-virtual {v0}, Lat/stefl/commons/math/geometry/GeometryPoint2D;->getPoint()Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v0

    .line 22
    iget-object v1, p0, Lat/stefl/commons/math/geometry/GeometryPointLineIntersection2D;->geometryObject2:Lat/stefl/commons/math/geometry/GeometryObject2D;

    check-cast v1, Lat/stefl/commons/math/geometry/GeometryLine2D;

    invoke-virtual {v1}, Lat/stefl/commons/math/geometry/GeometryLine2D;->getPointA()Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v1

    .line 23
    iget-object v2, p0, Lat/stefl/commons/math/geometry/GeometryPointLineIntersection2D;->geometryObject2:Lat/stefl/commons/math/geometry/GeometryObject2D;

    check-cast v2, Lat/stefl/commons/math/geometry/GeometryLine2D;

    invoke-virtual {v2}, Lat/stefl/commons/math/geometry/GeometryLine2D;->getPointB()Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v2

    .line 24
    invoke-virtual {v2, v1}, Lat/stefl/commons/math/vector/Vector2d;->sub(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v3

    .line 26
    invoke-virtual {v0, v1}, Lat/stefl/commons/math/vector/Vector2d;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    invoke-virtual {v1, v2}, Lat/stefl/commons/math/vector/Vector2d;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 27
    iget-object v1, p0, Lat/stefl/commons/math/geometry/GeometryPointLineIntersection2D;->intersectionPoints:Ljava/util/Set;

    new-instance v2, Lat/stefl/commons/math/geometry/GeometryPoint2D;

    invoke-direct {v2, v0}, Lat/stefl/commons/math/geometry/GeometryPoint2D;-><init>(Lat/stefl/commons/math/vector/Vector2d;)V

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return v5

    .line 31
    :cond_0
    invoke-virtual {v0, v1}, Lat/stefl/commons/math/vector/Vector2d;->sub(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v1

    invoke-virtual {v1, v3}, Lat/stefl/commons/math/vector/Vector2d;->div(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v1

    .line 33
    invoke-virtual {v1}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v2

    invoke-virtual {v1}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v6

    cmpl-double v2, v2, v6

    if-eqz v2, :cond_1

    return v5

    .line 35
    :cond_1
    invoke-virtual {v1}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmpl-double v3, v1, v3

    if-ltz v3, :cond_2

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    cmpg-double v1, v1, v3

    if-gtz v1, :cond_2

    .line 38
    iget-object v1, p0, Lat/stefl/commons/math/geometry/GeometryPointLineIntersection2D;->intersectionPoints:Ljava/util/Set;

    new-instance v2, Lat/stefl/commons/math/geometry/GeometryPoint2D;

    invoke-direct {v2, v0}, Lat/stefl/commons/math/geometry/GeometryPoint2D;-><init>(Lat/stefl/commons/math/vector/Vector2d;)V

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return v5

    :cond_2
    const/4 v0, 0x0

    return v0
.end method
