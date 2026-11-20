.class public Lat/stefl/commons/math/geometry/GeometryLineIntersection2D;
.super Lat/stefl/commons/math/geometry/GeometryLineObjectIntersection2D;
.source "GeometryLineIntersection2D.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/commons/math/geometry/GeometryLineObjectIntersection2D<",
        "Lat/stefl/commons/math/geometry/GeometryLine2D;",
        "Lat/stefl/commons/math/geometry/GeometryLine2D;",
        "Lat/stefl/commons/math/geometry/GeometryPoint2D;",
        "Lat/stefl/commons/math/geometry/GeometryLine2D;",
        ">;"
    }
.end annotation


# instance fields
.field private final intersectionLines:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lat/stefl/commons/math/geometry/GeometryLine2D;",
            ">;"
        }
    .end annotation
.end field

.field private final intersectionPoints:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lat/stefl/commons/math/geometry/GeometryPoint2D;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lat/stefl/commons/math/geometry/GeometryLine2D;Lat/stefl/commons/math/geometry/GeometryLine2D;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2}, Lat/stefl/commons/math/geometry/GeometryLineObjectIntersection2D;-><init>(Lat/stefl/commons/math/geometry/GeometryLineObject2D;Lat/stefl/commons/math/geometry/GeometryLineObject2D;)V

    .line 14
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lat/stefl/commons/math/geometry/GeometryLineIntersection2D;->intersectionPoints:Ljava/util/Set;

    .line 15
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lat/stefl/commons/math/geometry/GeometryLineIntersection2D;->intersectionLines:Ljava/util/Set;

    return-void
.end method

.method private static calcualteIntersectionLine(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/geometry/GeometryLine2D;
    .locals 8

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 68
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 69
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 70
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 71
    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 73
    new-instance p0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {p0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 74
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lat/stefl/commons/math/vector/Vector2d;

    .line 75
    invoke-virtual {p0, p2}, Lat/stefl/commons/math/vector/Vector2d;->add(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p0

    goto :goto_0

    .line 77
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    int-to-double p1, p1

    invoke-virtual {p0, p1, p2}, Lat/stefl/commons/math/vector/Vector2d;->div(D)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p0

    const/4 p1, 0x0

    move p2, p1

    :goto_1
    const/4 p3, 0x2

    if-ge p2, p3, :cond_3

    .line 82
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :cond_1
    :goto_2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lat/stefl/commons/math/vector/Vector2d;

    .line 83
    invoke-virtual {p0, v4}, Lat/stefl/commons/math/vector/Vector2d;->sub(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v5

    .line 84
    invoke-virtual {v5}, Lat/stefl/commons/math/vector/Vector2d;->length()D

    move-result-wide v5

    cmpl-double v7, v5, v1

    if-lez v7, :cond_1

    move-object v3, v4

    move-wide v1, v5

    goto :goto_2

    .line 90
    :cond_2
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 93
    :cond_3
    new-instance p0, Lat/stefl/commons/math/geometry/GeometryLine2D;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lat/stefl/commons/math/vector/Vector2d;

    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {p0, p1, p2}, Lat/stefl/commons/math/geometry/GeometryLine2D;-><init>(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)V

    return-object p0
.end method


# virtual methods
.method protected calcIntersectionLinesImpl()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lat/stefl/commons/math/geometry/GeometryLine2D;",
            ">;"
        }
    .end annotation

    .line 104
    invoke-virtual {p0}, Lat/stefl/commons/math/geometry/GeometryLineIntersection2D;->testIntersection()Z

    .line 105
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryLineIntersection2D;->intersectionLines:Ljava/util/Set;

    return-object v0
.end method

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

    .line 98
    invoke-virtual {p0}, Lat/stefl/commons/math/geometry/GeometryLineIntersection2D;->testIntersection()Z

    .line 99
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryLineIntersection2D;->intersectionPoints:Ljava/util/Set;

    return-object v0
.end method

.method protected testIntersectionImpl()Z
    .locals 18

    move-object/from16 v0, p0

    .line 23
    iget-object v1, v0, Lat/stefl/commons/math/geometry/GeometryLineIntersection2D;->geometryObject1:Lat/stefl/commons/math/geometry/GeometryObject2D;

    check-cast v1, Lat/stefl/commons/math/geometry/GeometryLine2D;

    iget-object v1, v1, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointA:Lat/stefl/commons/math/vector/Vector2d;

    .line 24
    iget-object v2, v0, Lat/stefl/commons/math/geometry/GeometryLineIntersection2D;->geometryObject1:Lat/stefl/commons/math/geometry/GeometryObject2D;

    check-cast v2, Lat/stefl/commons/math/geometry/GeometryLine2D;

    iget-object v2, v2, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointB:Lat/stefl/commons/math/vector/Vector2d;

    .line 25
    iget-object v3, v0, Lat/stefl/commons/math/geometry/GeometryLineIntersection2D;->geometryObject2:Lat/stefl/commons/math/geometry/GeometryObject2D;

    check-cast v3, Lat/stefl/commons/math/geometry/GeometryLine2D;

    iget-object v3, v3, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointA:Lat/stefl/commons/math/vector/Vector2d;

    .line 26
    iget-object v4, v0, Lat/stefl/commons/math/geometry/GeometryLineIntersection2D;->geometryObject2:Lat/stefl/commons/math/geometry/GeometryObject2D;

    check-cast v4, Lat/stefl/commons/math/geometry/GeometryLine2D;

    iget-object v4, v4, Lat/stefl/commons/math/geometry/GeometryLine2D;->pointB:Lat/stefl/commons/math/vector/Vector2d;

    .line 27
    iget-object v5, v0, Lat/stefl/commons/math/geometry/GeometryLineIntersection2D;->geometryObject1:Lat/stefl/commons/math/geometry/GeometryObject2D;

    check-cast v5, Lat/stefl/commons/math/geometry/GeometryLine2D;

    iget-object v5, v5, Lat/stefl/commons/math/geometry/GeometryLine2D;->vectorAB:Lat/stefl/commons/math/vector/Vector2d;

    .line 28
    iget-object v6, v0, Lat/stefl/commons/math/geometry/GeometryLineIntersection2D;->geometryObject2:Lat/stefl/commons/math/geometry/GeometryObject2D;

    check-cast v6, Lat/stefl/commons/math/geometry/GeometryLine2D;

    iget-object v6, v6, Lat/stefl/commons/math/geometry/GeometryLine2D;->vectorAB:Lat/stefl/commons/math/vector/Vector2d;

    .line 30
    invoke-virtual {v1, v2}, Lat/stefl/commons/math/vector/Vector2d;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_0

    invoke-virtual {v3, v4}, Lat/stefl/commons/math/vector/Vector2d;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v1, v3}, Lat/stefl/commons/math/vector/Vector2d;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 31
    iget-object v2, v0, Lat/stefl/commons/math/geometry/GeometryLineIntersection2D;->intersectionPoints:Ljava/util/Set;

    new-instance v3, Lat/stefl/commons/math/geometry/GeometryPoint2D;

    invoke-direct {v3, v1}, Lat/stefl/commons/math/geometry/GeometryPoint2D;-><init>(Lat/stefl/commons/math/vector/Vector2d;)V

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return v8

    .line 36
    :cond_0
    invoke-virtual {v6}, Lat/stefl/commons/math/vector/Vector2d;->negate()Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v6

    .line 37
    invoke-virtual {v3, v1}, Lat/stefl/commons/math/vector/Vector2d;->sub(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v7

    .line 39
    new-instance v9, Lat/stefl/commons/math/matrix/Matrix2d;

    invoke-direct {v9, v5, v6}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)V

    .line 40
    new-instance v10, Lat/stefl/commons/math/matrix/Matrix2d;

    invoke-direct {v10, v7, v6}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)V

    .line 41
    new-instance v6, Lat/stefl/commons/math/matrix/Matrix2d;

    invoke-direct {v6, v5, v7}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)V

    .line 43
    invoke-virtual {v9}, Lat/stefl/commons/math/matrix/Matrix2d;->determinant()D

    move-result-wide v11

    .line 44
    invoke-virtual {v10}, Lat/stefl/commons/math/matrix/Matrix2d;->determinant()D

    move-result-wide v9

    .line 45
    invoke-virtual {v6}, Lat/stefl/commons/math/matrix/Matrix2d;->determinant()D

    move-result-wide v6

    const-wide/16 v13, 0x0

    cmpl-double v15, v11, v13

    const/16 v16, 0x0

    if-nez v15, :cond_1

    move v15, v8

    goto :goto_0

    :cond_1
    move/from16 v15, v16

    :goto_0
    cmpl-double v17, v9, v13

    if-nez v17, :cond_2

    move/from16 v17, v8

    goto :goto_1

    :cond_2
    move/from16 v17, v16

    :goto_1
    and-int v15, v15, v17

    cmpl-double v17, v6, v13

    if-nez v17, :cond_3

    move/from16 v17, v8

    goto :goto_2

    :cond_3
    move/from16 v17, v16

    :goto_2
    and-int v15, v15, v17

    if-eqz v15, :cond_4

    .line 48
    iget-object v5, v0, Lat/stefl/commons/math/geometry/GeometryLineIntersection2D;->intersectionLines:Ljava/util/Set;

    invoke-static {v1, v2, v3, v4}, Lat/stefl/commons/math/geometry/GeometryLineIntersection2D;->calcualteIntersectionLine(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/geometry/GeometryLine2D;

    move-result-object v1

    invoke-interface {v5, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return v8

    .line 52
    :cond_4
    new-instance v2, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v2, v9, v10, v6, v7}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    invoke-virtual {v2, v11, v12}, Lat/stefl/commons/math/vector/Vector2d;->div(D)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v2

    .line 54
    new-instance v3, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v3, v13, v14}, Lat/stefl/commons/math/vector/Vector2d;-><init>(D)V

    invoke-virtual {v2, v3}, Lat/stefl/commons/math/vector/Vector2d;->greaterThanOrEqual(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2b;

    move-result-object v3

    .line 55
    invoke-virtual {v3}, Lat/stefl/commons/math/vector/Vector2b;->all()Z

    move-result v3

    new-instance v4, Lat/stefl/commons/math/vector/Vector2d;

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    invoke-direct {v4, v6, v7}, Lat/stefl/commons/math/vector/Vector2d;-><init>(D)V

    invoke-virtual {v2, v4}, Lat/stefl/commons/math/vector/Vector2d;->lessThanOrEqual(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2b;

    move-result-object v4

    invoke-virtual {v4}, Lat/stefl/commons/math/vector/Vector2b;->all()Z

    move-result v4

    and-int/2addr v3, v4

    if-eqz v3, :cond_5

    .line 57
    iget-object v3, v0, Lat/stefl/commons/math/geometry/GeometryLineIntersection2D;->intersectionPoints:Ljava/util/Set;

    new-instance v4, Lat/stefl/commons/math/geometry/GeometryPoint2D;

    .line 58
    invoke-virtual {v2}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v6

    .line 57
    invoke-virtual {v5, v6, v7}, Lat/stefl/commons/math/vector/Vector2d;->mul(D)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v2

    invoke-virtual {v1, v2}, Lat/stefl/commons/math/vector/Vector2d;->add(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v1

    invoke-direct {v4, v1}, Lat/stefl/commons/math/geometry/GeometryPoint2D;-><init>(Lat/stefl/commons/math/vector/Vector2d;)V

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return v8

    :cond_5
    return v16
.end method
