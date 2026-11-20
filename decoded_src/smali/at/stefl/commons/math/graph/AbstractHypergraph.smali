.class public abstract Lat/stefl/commons/math/graph/AbstractHypergraph;
.super Lat/stefl/commons/math/graph/AbstractGraph;
.source "AbstractHypergraph.java"

# interfaces
.implements Lat/stefl/commons/math/graph/Hypergraph;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        "E:",
        "Lat/stefl/commons/math/graph/AbstractHyperedge;",
        ">",
        "Lat/stefl/commons/math/graph/AbstractGraph<",
        "TV;TE;>;",
        "Lat/stefl/commons/math/graph/Hypergraph<",
        "TV;TE;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Lat/stefl/commons/math/graph/AbstractGraph;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic removeAllEdges(Lat/stefl/commons/math/graph/AbstractEdge;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 3
    check-cast p1, Lat/stefl/commons/math/graph/AbstractHyperedge;

    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/AbstractHypergraph;->removeAllEdges(Lat/stefl/commons/math/graph/AbstractHyperedge;)Z

    move-result p1

    return p1
.end method

.method public removeAllEdges(Lat/stefl/commons/math/graph/AbstractHyperedge;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    .line 8
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/AbstractHypergraph;->removeEdge(Lat/stefl/commons/math/graph/Edge;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic removeAllEdges(Lat/stefl/commons/math/graph/Edge;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 3
    check-cast p1, Lat/stefl/commons/math/graph/AbstractHyperedge;

    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/AbstractHypergraph;->removeAllEdges(Lat/stefl/commons/math/graph/AbstractHyperedge;)Z

    move-result p1

    return p1
.end method
