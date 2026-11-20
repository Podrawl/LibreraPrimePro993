.class public Lat/stefl/commons/math/graph/HashUndirectedGraph;
.super Lat/stefl/commons/math/graph/AbstractUndirectedGraph;
.source "HashUndirectedGraph.java"

# interfaces
.implements Lat/stefl/commons/math/graph/ListenableGraph;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        "E:",
        "Lat/stefl/commons/math/graph/AbstractUndirectedEdge;",
        ">",
        "Lat/stefl/commons/math/graph/AbstractUndirectedGraph<",
        "TV;TE;>;",
        "Lat/stefl/commons/math/graph/ListenableGraph<",
        "TV;TE;>;"
    }
.end annotation


# instance fields
.field private final edges:Lat/stefl/commons/util/collection/Multiset;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/collection/Multiset<",
            "TE;>;"
        }
    .end annotation
.end field

.field private final listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lat/stefl/commons/math/graph/GraphListener;",
            ">;"
        }
    .end annotation
.end field

.field private final vertices:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "TV;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Lat/stefl/commons/math/graph/AbstractUndirectedGraph;-><init>()V

    .line 14
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->vertices:Ljava/util/Set;

    .line 15
    new-instance v0, Lat/stefl/commons/util/collection/HashMultiset;

    invoke-direct {v0}, Lat/stefl/commons/util/collection/HashMultiset;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->edges:Lat/stefl/commons/util/collection/Multiset;

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->listeners:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/graph/Graph;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/math/graph/Graph<",
            "TV;TE;>;)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Lat/stefl/commons/math/graph/AbstractUndirectedGraph;-><init>()V

    .line 14
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->vertices:Ljava/util/Set;

    .line 15
    new-instance v0, Lat/stefl/commons/util/collection/HashMultiset;

    invoke-direct {v0}, Lat/stefl/commons/util/collection/HashMultiset;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->edges:Lat/stefl/commons/util/collection/Multiset;

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->listeners:Ljava/util/List;

    .line 22
    invoke-interface {p1}, Lat/stefl/commons/math/graph/Graph;->getVertices()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 23
    invoke-virtual {p0, v1}, Lat/stefl/commons/math/graph/HashUndirectedGraph;->addVertex(Ljava/lang/Object;)Z

    goto :goto_0

    .line 26
    :cond_0
    invoke-interface {p1}, Lat/stefl/commons/math/graph/Graph;->getEdges()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/math/graph/AbstractUndirectedEdge;

    .line 27
    invoke-virtual {p0, v0}, Lat/stefl/commons/math/graph/HashUndirectedGraph;->addEdge(Lat/stefl/commons/math/graph/AbstractUndirectedEdge;)Z

    goto :goto_1

    :cond_1
    return-void
.end method

.method private fireEdgeAdded(Lat/stefl/commons/math/graph/AbstractUndirectedEdge;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 122
    iget-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->listeners:Ljava/util/List;

    monitor-enter v0

    .line 123
    :try_start_0
    iget-object v1, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lat/stefl/commons/math/graph/GraphListener;

    .line 124
    invoke-interface {v2, p1}, Lat/stefl/commons/math/graph/GraphListener;->edgeAdded(Lat/stefl/commons/math/graph/Edge;)V

    goto :goto_0

    .line 126
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private fireEdgeRemoved(Lat/stefl/commons/math/graph/AbstractUndirectedEdge;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 138
    iget-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->listeners:Ljava/util/List;

    monitor-enter v0

    .line 139
    :try_start_0
    iget-object v1, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lat/stefl/commons/math/graph/GraphListener;

    .line 140
    invoke-interface {v2, p1}, Lat/stefl/commons/math/graph/GraphListener;->edgeRemoved(Lat/stefl/commons/math/graph/Edge;)V

    goto :goto_0

    .line 142
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private fireVertexAdded(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)V"
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->listeners:Ljava/util/List;

    monitor-enter v0

    .line 115
    :try_start_0
    iget-object v1, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lat/stefl/commons/math/graph/GraphListener;

    .line 116
    invoke-interface {v2, p1}, Lat/stefl/commons/math/graph/GraphListener;->vertexAdded(Ljava/lang/Object;)V

    goto :goto_0

    .line 118
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private fireVertexRemoved(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)V"
        }
    .end annotation

    .line 130
    iget-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->listeners:Ljava/util/List;

    monitor-enter v0

    .line 131
    :try_start_0
    iget-object v1, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lat/stefl/commons/math/graph/GraphListener;

    .line 132
    invoke-interface {v2, p1}, Lat/stefl/commons/math/graph/GraphListener;->vertexRemoved(Ljava/lang/Object;)V

    goto :goto_0

    .line 134
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method


# virtual methods
.method public declared-synchronized addEdge(Lat/stefl/commons/math/graph/AbstractUndirectedEdge;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    monitor-enter p0

    .line 75
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->edges:Lat/stefl/commons/util/collection/Multiset;

    invoke-interface {v0, p1}, Lat/stefl/commons/util/collection/Multiset;->add(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 76
    :cond_0
    :try_start_1
    invoke-direct {p0, p1}, Lat/stefl/commons/math/graph/HashUndirectedGraph;->fireEdgeAdded(Lat/stefl/commons/math/graph/AbstractUndirectedEdge;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 77
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public bridge synthetic addEdge(Lat/stefl/commons/math/graph/Edge;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 11
    check-cast p1, Lat/stefl/commons/math/graph/AbstractUndirectedEdge;

    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/HashUndirectedGraph;->addEdge(Lat/stefl/commons/math/graph/AbstractUndirectedEdge;)Z

    move-result p1

    return p1
.end method

.method public addListener(Lat/stefl/commons/math/graph/GraphListener;)V
    .locals 2

    .line 82
    iget-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->listeners:Ljava/util/List;

    monitor-enter v0

    .line 83
    :try_start_0
    iget-object v1, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->listeners:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 84
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public declared-synchronized addVertex(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)Z"
        }
    .end annotation

    monitor-enter p0

    .line 68
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->vertices:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 69
    :cond_0
    :try_start_1
    invoke-direct {p0, p1}, Lat/stefl/commons/math/graph/HashUndirectedGraph;->fireVertexAdded(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 70
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public bridge synthetic containsEdge(Lat/stefl/commons/math/graph/AbstractEdge;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 11
    check-cast p1, Lat/stefl/commons/math/graph/AbstractUndirectedEdge;

    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/HashUndirectedGraph;->containsEdge(Lat/stefl/commons/math/graph/AbstractUndirectedEdge;)Z

    move-result p1

    return p1
.end method

.method public containsEdge(Lat/stefl/commons/math/graph/AbstractUndirectedEdge;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->edges:Lat/stefl/commons/util/collection/Multiset;

    invoke-interface {v0, p1}, Lat/stefl/commons/util/collection/Multiset;->contains(Ljava/lang/Object;)Z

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

    .line 11
    check-cast p1, Lat/stefl/commons/math/graph/AbstractUndirectedEdge;

    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/HashUndirectedGraph;->containsEdge(Lat/stefl/commons/math/graph/AbstractUndirectedEdge;)Z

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

    .line 58
    iget-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->vertices:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public declared-synchronized getEdgeCount()I
    .locals 1

    monitor-enter p0

    .line 38
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->edges:Lat/stefl/commons/util/collection/Multiset;

    invoke-interface {v0}, Lat/stefl/commons/util/collection/Multiset;->size()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public bridge synthetic getEdgeCount(Lat/stefl/commons/math/graph/AbstractEdge;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 11
    check-cast p1, Lat/stefl/commons/math/graph/AbstractUndirectedEdge;

    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/HashUndirectedGraph;->getEdgeCount(Lat/stefl/commons/math/graph/AbstractUndirectedEdge;)I

    move-result p1

    return p1
.end method

.method public declared-synchronized getEdgeCount(Lat/stefl/commons/math/graph/AbstractUndirectedEdge;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)I"
        }
    .end annotation

    monitor-enter p0

    .line 43
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->edges:Lat/stefl/commons/util/collection/Multiset;

    invoke-interface {v0, p1}, Lat/stefl/commons/util/collection/Multiset;->uniqueCount(Ljava/lang/Object;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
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

    .line 11
    check-cast p1, Lat/stefl/commons/math/graph/AbstractUndirectedEdge;

    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/HashUndirectedGraph;->getEdgeCount(Lat/stefl/commons/math/graph/AbstractUndirectedEdge;)I

    move-result p1

    return p1
.end method

.method public declared-synchronized getEdges()Lat/stefl/commons/util/collection/Multiset;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lat/stefl/commons/util/collection/Multiset<",
            "TE;>;"
        }
    .end annotation

    monitor-enter p0

    .line 53
    :try_start_0
    new-instance v0, Lat/stefl/commons/util/collection/HashMultiset;

    iget-object v1, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->edges:Lat/stefl/commons/util/collection/Multiset;

    invoke-direct {v0, v1}, Lat/stefl/commons/util/collection/HashMultiset;-><init>(Ljava/util/Collection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public bridge synthetic getEdges()Ljava/util/Collection;
    .locals 1

    .line 11
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/HashUndirectedGraph;->getEdges()Lat/stefl/commons/util/collection/Multiset;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized getVertexCount()I
    .locals 1

    monitor-enter p0

    .line 33
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->vertices:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized getVertices()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TV;>;"
        }
    .end annotation

    monitor-enter p0

    .line 48
    :try_start_0
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->vertices:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized removeEdge(Lat/stefl/commons/math/graph/AbstractUndirectedEdge;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    monitor-enter p0

    .line 101
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->edges:Lat/stefl/commons/util/collection/Multiset;

    invoke-interface {v0, p1}, Lat/stefl/commons/util/collection/Multiset;->remove(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 102
    :cond_0
    :try_start_1
    invoke-direct {p0, p1}, Lat/stefl/commons/math/graph/HashUndirectedGraph;->fireEdgeRemoved(Lat/stefl/commons/math/graph/AbstractUndirectedEdge;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 103
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public bridge synthetic removeEdge(Lat/stefl/commons/math/graph/Edge;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 11
    check-cast p1, Lat/stefl/commons/math/graph/AbstractUndirectedEdge;

    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/HashUndirectedGraph;->removeEdge(Lat/stefl/commons/math/graph/AbstractUndirectedEdge;)Z

    move-result p1

    return p1
.end method

.method public removeListener(Lat/stefl/commons/math/graph/GraphListener;)V
    .locals 2

    .line 108
    iget-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->listeners:Ljava/util/List;

    monitor-enter v0

    .line 109
    :try_start_0
    iget-object v1, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->listeners:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 110
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public declared-synchronized removeVertex(Ljava/lang/Object;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)Z"
        }
    .end annotation

    monitor-enter p0

    .line 89
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->vertices:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 91
    :cond_0
    :try_start_1
    new-instance v0, Lat/stefl/commons/util/collection/HashMultiset;

    iget-object v1, p0, Lat/stefl/commons/math/graph/HashUndirectedGraph;->edges:Lat/stefl/commons/util/collection/Multiset;

    invoke-direct {v0, v1}, Lat/stefl/commons/util/collection/HashMultiset;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/HashMultiset;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/commons/math/graph/AbstractUndirectedEdge;

    .line 92
    invoke-virtual {v1, p1}, Lat/stefl/commons/math/graph/AbstractUndirectedEdge;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0, v1}, Lat/stefl/commons/math/graph/HashUndirectedGraph;->removeEdge(Lat/stefl/commons/math/graph/AbstractUndirectedEdge;)Z

    goto :goto_0

    .line 95
    :cond_2
    invoke-direct {p0, p1}, Lat/stefl/commons/math/graph/HashUndirectedGraph;->fireVertexRemoved(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 96
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method
