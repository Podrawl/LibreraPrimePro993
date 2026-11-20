.class public interface abstract Lat/stefl/commons/math/graph/Hyperedge;
.super Ljava/lang/Object;
.source "Hyperedge.java"

# interfaces
.implements Lat/stefl/commons/math/graph/Edge;


# virtual methods
.method public bridge synthetic getVertices()Ljava/util/Collection;
    .locals 1

    .line 5
    invoke-interface {p0}, Lat/stefl/commons/math/graph/Hyperedge;->getVertices()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public abstract getVertices()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end method
