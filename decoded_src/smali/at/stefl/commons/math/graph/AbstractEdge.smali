.class public abstract Lat/stefl/commons/math/graph/AbstractEdge;
.super Ljava/lang/Object;
.source "AbstractEdge.java"

# interfaces
.implements Lat/stefl/commons/math/graph/Edge;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public contains(Ljava/lang/Object;)Z
    .locals 1

    .line 33
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractEdge;->getVertices()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 15
    :cond_1
    instance-of v1, p1, Lat/stefl/commons/math/graph/AbstractEdge;

    if-nez v1, :cond_2

    return v0

    .line 16
    :cond_2
    check-cast p1, Lat/stefl/commons/math/graph/AbstractEdge;

    .line 18
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractEdge;->getVertices()Ljava/util/Collection;

    move-result-object v0

    invoke-virtual {p1}, Lat/stefl/commons/math/graph/AbstractEdge;->getVertices()Ljava/util/Collection;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getVertexCount()I
    .locals 1

    .line 28
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractEdge;->getVertices()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    return v0
.end method

.method public hashCode()I
    .locals 1

    .line 23
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractEdge;->getVertices()Ljava/util/Collection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 7
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractEdge;->getVertices()Ljava/util/Collection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
