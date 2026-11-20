.class public abstract Lat/stefl/commons/math/graph/AbstractUndirectedGraph;
.super Lat/stefl/commons/math/graph/AbstractGraph;
.source "AbstractUndirectedGraph.java"

# interfaces
.implements Lat/stefl/commons/math/graph/UndirectedGraph;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        "E:",
        "Lat/stefl/commons/math/graph/AbstractUndirectedEdge;",
        ">",
        "Lat/stefl/commons/math/graph/AbstractGraph<",
        "TV;TE;>;",
        "Lat/stefl/commons/math/graph/UndirectedGraph<",
        "TV;TE;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Lat/stefl/commons/math/graph/AbstractGraph;-><init>()V

    return-void
.end method


# virtual methods
.method public getVertexDegree(Ljava/lang/Object;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)I"
        }
    .end annotation

    .line 10
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/AbstractUndirectedGraph;->getConnectedEdges(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    .line 13
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/commons/math/graph/AbstractUndirectedEdge;

    .line 14
    invoke-virtual {v1}, Lat/stefl/commons/math/graph/AbstractUndirectedEdge;->isLoop()Z

    move-result v1

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method
