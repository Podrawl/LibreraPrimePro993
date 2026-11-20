.class public abstract Lat/stefl/commons/math/graph/AbstractUndirectedEdge;
.super Lat/stefl/commons/math/graph/AbstractEdge;
.source "AbstractUndirectedEdge.java"

# interfaces
.implements Lat/stefl/commons/math/graph/UndirectedEdge;


# static fields
.field public static final VERTEX_COUNT:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Lat/stefl/commons/math/graph/AbstractEdge;-><init>()V

    return-void
.end method


# virtual methods
.method public getVertexCount()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public getVertices()Lat/stefl/commons/util/collection/Multiset;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lat/stefl/commons/util/collection/Multiset<",
            "+",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 18
    new-instance v0, Lat/stefl/commons/util/collection/HashMultiset;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lat/stefl/commons/util/collection/HashMultiset;-><init>(I)V

    .line 20
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractUndirectedEdge;->getVertexA()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lat/stefl/commons/util/collection/Multiset;->add(Ljava/lang/Object;)Z

    .line 21
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractUndirectedEdge;->getVertexB()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lat/stefl/commons/util/collection/Multiset;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public bridge synthetic getVertices()Ljava/util/Collection;
    .locals 1

    .line 6
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractUndirectedEdge;->getVertices()Lat/stefl/commons/util/collection/Multiset;

    move-result-object v0

    return-object v0
.end method

.method public isLoop()Z
    .locals 2

    .line 28
    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractUndirectedEdge;->getVertexA()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0}, Lat/stefl/commons/math/graph/AbstractUndirectedEdge;->getVertexB()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
