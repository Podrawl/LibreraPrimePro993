.class public abstract Lat/stefl/commons/math/geometry/GeometryIntersection2D;
.super Ljava/lang/Object;
.source "GeometryIntersection2D.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<G1:",
        "Lat/stefl/commons/math/geometry/GeometryObject2D;",
        "G2:",
        "Lat/stefl/commons/math/geometry/GeometryObject2D;",
        "P:",
        "Lat/stefl/commons/math/geometry/GeometryObject2D;",
        "L:Lat/stefl/commons/math/geometry/GeometryLineObject2D;",
        "A:",
        "Lat/stefl/commons/math/geometry/GeometryAreaObject2D;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field protected final geometryObject1:Lat/stefl/commons/math/geometry/GeometryObject2D;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TG1;"
        }
    .end annotation
.end field

.field protected final geometryObject2:Lat/stefl/commons/math/geometry/GeometryObject2D;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TG2;"
        }
    .end annotation
.end field

.field private intersection:Z

.field private intersectionAreas:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "TA;>;"
        }
    .end annotation
.end field

.field private intersectionLines:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "T",
            "L;",
            ">;"
        }
    .end annotation
.end field

.field private intersectionPoints:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "TP;>;"
        }
    .end annotation
.end field

.field private intersectionTested:Z


# direct methods
.method public constructor <init>(Lat/stefl/commons/math/geometry/GeometryObject2D;Lat/stefl/commons/math/geometry/GeometryObject2D;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TG1;TG2;)V"
        }
    .end annotation

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->geometryObject1:Lat/stefl/commons/math/geometry/GeometryObject2D;

    .line 21
    iput-object p2, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->geometryObject2:Lat/stefl/commons/math/geometry/GeometryObject2D;

    return-void
.end method


# virtual methods
.method public final calcIntersectionAreas()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TA;>;"
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersectionAreas:Ljava/util/Set;

    if-nez v0, :cond_0

    .line 73
    invoke-virtual {p0}, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->calcIntersectionAreasImpl()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersectionAreas:Ljava/util/Set;

    .line 74
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersectionAreas:Ljava/util/Set;

    .line 77
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersectionAreas:Ljava/util/Set;

    return-object v0
.end method

.method protected abstract calcIntersectionAreasImpl()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TA;>;"
        }
    .end annotation
.end method

.method public final calcIntersectionLines()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "T",
            "L;",
            ">;"
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersectionLines:Ljava/util/Set;

    if-nez v0, :cond_0

    .line 62
    invoke-virtual {p0}, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->calcIntersectionLinesImpl()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersectionLines:Ljava/util/Set;

    .line 63
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersectionLines:Ljava/util/Set;

    .line 66
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersectionLines:Ljava/util/Set;

    return-object v0
.end method

.method protected abstract calcIntersectionLinesImpl()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "T",
            "L;",
            ">;"
        }
    .end annotation
.end method

.method public final calcIntersectionPoints()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TP;>;"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersectionPoints:Ljava/util/Set;

    if-nez v0, :cond_0

    .line 50
    invoke-virtual {p0}, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->calcIntersectionPointsImpl()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersectionPoints:Ljava/util/Set;

    .line 52
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersectionPoints:Ljava/util/Set;

    .line 55
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersectionPoints:Ljava/util/Set;

    return-object v0
.end method

.method protected abstract calcIntersectionPointsImpl()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TP;>;"
        }
    .end annotation
.end method

.method public getGeometryObject1()Lat/stefl/commons/math/geometry/GeometryObject2D;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TG1;"
        }
    .end annotation

    .line 25
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->geometryObject1:Lat/stefl/commons/math/geometry/GeometryObject2D;

    return-object v0
.end method

.method public getGeometryObject2()Lat/stefl/commons/math/geometry/GeometryObject2D;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TG2;"
        }
    .end annotation

    .line 29
    iget-object v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->geometryObject2:Lat/stefl/commons/math/geometry/GeometryObject2D;

    return-object v0
.end method

.method public final testIntersection()Z
    .locals 1

    .line 35
    iget-boolean v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersectionTested:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->testIntersectionImpl()Z

    move-result v0

    iput-boolean v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersection:Z

    .line 37
    :cond_0
    iget-boolean v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersection:Z

    if-nez v0, :cond_1

    .line 38
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersectionPoints:Ljava/util/Set;

    .line 39
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersectionLines:Ljava/util/Set;

    .line 40
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersectionAreas:Ljava/util/Set;

    .line 43
    :cond_1
    iget-boolean v0, p0, Lat/stefl/commons/math/geometry/GeometryIntersection2D;->intersection:Z

    return v0
.end method

.method protected abstract testIntersectionImpl()Z
.end method
