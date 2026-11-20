.class public abstract Lat/stefl/commons/math/geometry/GeometryLineAreaObjectIntersection2D;
.super Lat/stefl/commons/math/geometry/GeometryIntersection2D;
.source "GeometryLineAreaObjectIntersection2D.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<G1:",
        "Lat/stefl/commons/math/geometry/GeometryLineObject2D;",
        "G2:",
        "Lat/stefl/commons/math/geometry/GeometryLineObject2D;",
        "P:",
        "Lat/stefl/commons/math/geometry/GeometryPointObject2D;",
        "L:Lat/stefl/commons/math/geometry/GeometryLineObject2D;",
        ">",
        "Lat/stefl/commons/math/geometry/GeometryIntersection2D<",
        "TG1;TG2;TP;T",
        "L;",
        "Lat/stefl/commons/math/geometry/GeometryAreaObject2D;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lat/stefl/commons/math/geometry/GeometryLineObject2D;Lat/stefl/commons/math/geometry/GeometryLineObject2D;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TG1;TG2;)V"
        }
    .end annotation

    .line 11
    invoke-direct {p0, p1, p2}, Lat/stefl/commons/math/geometry/GeometryIntersection2D;-><init>(Lat/stefl/commons/math/geometry/GeometryObject2D;Lat/stefl/commons/math/geometry/GeometryObject2D;)V

    return-void
.end method


# virtual methods
.method protected final calcIntersectionAreasImpl()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lat/stefl/commons/math/geometry/GeometryAreaObject2D;",
            ">;"
        }
    .end annotation

    .line 16
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0
.end method
