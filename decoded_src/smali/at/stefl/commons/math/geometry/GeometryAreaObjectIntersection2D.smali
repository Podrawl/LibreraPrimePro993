.class public abstract Lat/stefl/commons/math/geometry/GeometryAreaObjectIntersection2D;
.super Lat/stefl/commons/math/geometry/GeometryIntersection2D;
.source "GeometryAreaObjectIntersection2D.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<G1:",
        "Lat/stefl/commons/math/geometry/GeometryAreaObject2D;",
        "G2:",
        "Lat/stefl/commons/math/geometry/GeometryAreaObject2D;",
        "P:",
        "Lat/stefl/commons/math/geometry/GeometryPointObject2D;",
        "L:Lat/stefl/commons/math/geometry/GeometryLineObject2D;",
        "A:",
        "Lat/stefl/commons/math/geometry/GeometryAreaObject2D;",
        ">",
        "Lat/stefl/commons/math/geometry/GeometryIntersection2D<",
        "TG1;TG2;TP;T",
        "L;",
        "TA;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lat/stefl/commons/math/geometry/GeometryAreaObject2D;Lat/stefl/commons/math/geometry/GeometryAreaObject2D;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TG1;TG2;)V"
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1, p2}, Lat/stefl/commons/math/geometry/GeometryIntersection2D;-><init>(Lat/stefl/commons/math/geometry/GeometryObject2D;Lat/stefl/commons/math/geometry/GeometryObject2D;)V

    return-void
.end method
