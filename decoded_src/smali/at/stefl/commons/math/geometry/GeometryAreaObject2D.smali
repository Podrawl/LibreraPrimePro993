.class public abstract Lat/stefl/commons/math/geometry/GeometryAreaObject2D;
.super Lat/stefl/commons/math/geometry/GeometryObject2D;
.source "GeometryAreaObject2D.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Lat/stefl/commons/math/geometry/GeometryObject2D;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract transform(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/geometry/GeometryAreaObject2D;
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

    .line 5
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/geometry/GeometryAreaObject2D;->transform(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/geometry/GeometryAreaObject2D;

    move-result-object p1

    return-object p1
.end method
