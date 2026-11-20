.class public interface abstract Lat/stefl/commons/math/graph/UndirectedGraph;
.super Ljava/lang/Object;
.source "UndirectedGraph.java"

# interfaces
.implements Lat/stefl/commons/math/graph/Graph;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        "E::",
        "Lat/stefl/commons/math/graph/UndirectedEdge;",
        ">",
        "Ljava/lang/Object;",
        "Lat/stefl/commons/math/graph/Graph<",
        "TV;TE;>;"
    }
.end annotation


# virtual methods
.method public abstract getEdges()Lat/stefl/commons/util/collection/Multiset;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lat/stefl/commons/util/collection/Multiset<",
            "TE;>;"
        }
    .end annotation
.end method

.method public bridge synthetic getEdges()Ljava/util/Collection;
    .locals 1

    .line 5
    invoke-interface {p0}, Lat/stefl/commons/math/graph/UndirectedGraph;->getEdges()Lat/stefl/commons/util/collection/Multiset;

    move-result-object v0

    return-object v0
.end method

.method public abstract getVertexDegree(Ljava/lang/Object;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)I"
        }
    .end annotation
.end method
