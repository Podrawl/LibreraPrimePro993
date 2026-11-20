.class public abstract Lat/stefl/commons/math/graph/AbstractGraph;
.super Ljava/lang/Object;
.source "AbstractGraph.java"

# interfaces
.implements Lat/stefl/commons/math/graph/Graph;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        "E:",
        "Lat/stefl/commons/math/graph/AbstractEdge;",
        ">",
        "Ljava/lang/Object;",
        "Lat/stefl/commons/math/graph/Graph<",
        "TV;TE;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public containsEdge(Lat/stefl/commons/math/graph/AbstractEdge;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    .line 99
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractGraph;->getEdges()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic containsEdge(Lat/stefl/commons/math/graph/Edge;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 7
    check-cast p1, Lat/stefl/commons/math/graph/AbstractEdge;

    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/AbstractGraph;->containsEdge(Lat/stefl/commons/math/graph/AbstractEdge;)Z

    move-result p1

    return p1
.end method

.method public containsVertex(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)Z"
        }
    .end annotation

    .line 94
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractGraph;->getVertices()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 20
    :cond_1
    instance-of v2, p1, Lat/stefl/commons/math/graph/AbstractGraph;

    if-nez v2, :cond_2

    return v0

    .line 21
    :cond_2
    check-cast p1, Lat/stefl/commons/math/graph/AbstractGraph;

    .line 23
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractGraph;->getVertices()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {p1}, Lat/stefl/commons/math/graph/AbstractGraph;->getVertices()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 24
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractGraph;->getEdges()Ljava/util/Collection;

    move-result-object v2

    invoke-virtual {p1}, Lat/stefl/commons/math/graph/AbstractGraph;->getEdges()Ljava/util/Collection;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public getConnectedEdges(Ljava/lang/Object;)Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)",
            "Ljava/util/Set<",
            "TE;>;"
        }
    .end annotation

    .line 66
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractGraph;->getEdges()Ljava/util/Collection;

    move-result-object v0

    .line 67
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 69
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lat/stefl/commons/math/graph/AbstractEdge;

    .line 70
    invoke-virtual {v2}, Lat/stefl/commons/math/graph/AbstractEdge;->getVertices()Ljava/util/Collection;

    move-result-object v3

    .line 71
    invoke-interface {v3, p1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public getConnectedVertices(Ljava/lang/Object;)Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)",
            "Ljava/util/Set<",
            "TV;>;"
        }
    .end annotation

    .line 80
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/AbstractGraph;->getConnectedEdges(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    .line 81
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 83
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lat/stefl/commons/math/graph/AbstractEdge;

    .line 84
    invoke-virtual {v2}, Lat/stefl/commons/math/graph/AbstractEdge;->getVertices()Ljava/util/Collection;

    move-result-object v2

    .line 85
    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 88
    :cond_0
    invoke-interface {v1, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-object v1
.end method

.method public getEdge(Ljava/util/Set;)Lat/stefl/commons/math/graph/AbstractEdge;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "TV;>;)TE;"
        }
    .end annotation

    .line 57
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractGraph;->getEdges()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/commons/math/graph/AbstractEdge;

    .line 58
    invoke-virtual {v1}, Lat/stefl/commons/math/graph/AbstractEdge;->getVertices()Ljava/util/Collection;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic getEdge(Ljava/util/Set;)Lat/stefl/commons/math/graph/Edge;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 7
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/AbstractGraph;->getEdge(Ljava/util/Set;)Lat/stefl/commons/math/graph/AbstractEdge;

    move-result-object p1

    return-object p1
.end method

.method public getEdgeCount()I
    .locals 1

    .line 41
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractGraph;->getEdges()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    return v0
.end method

.method public getEdgeCount(Lat/stefl/commons/math/graph/AbstractEdge;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)I"
        }
    .end annotation

    .line 48
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractGraph;->getEdges()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lat/stefl/commons/math/graph/AbstractEdge;

    .line 49
    invoke-virtual {p1, v2}, Lat/stefl/commons/math/graph/AbstractEdge;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public bridge synthetic getEdgeCount(Lat/stefl/commons/math/graph/Edge;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 7
    check-cast p1, Lat/stefl/commons/math/graph/AbstractEdge;

    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/AbstractGraph;->getEdgeCount(Lat/stefl/commons/math/graph/AbstractEdge;)I

    move-result p1

    return p1
.end method

.method public getVertexCount()I
    .locals 1

    .line 36
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractGraph;->getVertices()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 29
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractGraph;->getVertices()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    .line 30
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractGraph;->getEdges()Ljava/util/Collection;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    mul-int/lit8 v1, v1, 0x25

    add-int/2addr v0, v1

    return v0
.end method

.method public removeAllEdges(Lat/stefl/commons/math/graph/AbstractEdge;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    .line 104
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/AbstractGraph;->getEdgeCount(Lat/stefl/commons/math/graph/AbstractEdge;)I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_1

    .line 108
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/AbstractGraph;->removeEdge(Lat/stefl/commons/math/graph/Edge;)Z

    move-result v4

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-lez v3, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    return v1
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

    .line 7
    check-cast p1, Lat/stefl/commons/math/graph/AbstractEdge;

    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/AbstractGraph;->removeAllEdges(Lat/stefl/commons/math/graph/AbstractEdge;)Z

    move-result p1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 12
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "V = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractGraph;->getVertices()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " E = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractGraph;->getEdges()Ljava/util/Collection;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
