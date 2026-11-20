.class public interface abstract Lat/stefl/commons/math/graph/UndirectedEdge;
.super Ljava/lang/Object;
.source "UndirectedEdge.java"

# interfaces
.implements Lat/stefl/commons/math/graph/Edge;


# virtual methods
.method public abstract getVertexA()Ljava/lang/Object;
.end method

.method public abstract getVertexB()Ljava/lang/Object;
.end method

.method public abstract getVertices()Lat/stefl/commons/util/collection/Multiset;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lat/stefl/commons/util/collection/Multiset<",
            "+",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end method

.method public bridge synthetic getVertices()Ljava/util/Collection;
    .locals 1

    .line 5
    invoke-interface {p0}, Lat/stefl/commons/math/graph/UndirectedEdge;->getVertices()Lat/stefl/commons/util/collection/Multiset;

    move-result-object v0

    return-object v0
.end method

.method public abstract isLoop()Z
.end method
