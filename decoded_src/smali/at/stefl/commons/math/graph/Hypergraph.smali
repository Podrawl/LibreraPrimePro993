.class public interface abstract Lat/stefl/commons/math/graph/Hypergraph;
.super Ljava/lang/Object;
.source "Hypergraph.java"

# interfaces
.implements Lat/stefl/commons/math/graph/Graph;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        "E::",
        "Lat/stefl/commons/math/graph/Hyperedge;",
        ">",
        "Ljava/lang/Object;",
        "Lat/stefl/commons/math/graph/Graph<",
        "TV;TE;>;"
    }
.end annotation


# virtual methods
.method public bridge synthetic getEdges()Ljava/util/Collection;
    .locals 1

    .line 5
    invoke-interface {p0}, Lat/stefl/commons/math/graph/Hypergraph;->getEdges()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public abstract getEdges()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TE;>;"
        }
    .end annotation
.end method
