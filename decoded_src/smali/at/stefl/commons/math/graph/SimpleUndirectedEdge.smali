.class public Lat/stefl/commons/math/graph/SimpleUndirectedEdge;
.super Lat/stefl/commons/math/graph/AbstractUndirectedEdge;
.source "SimpleUndirectedEdge.java"


# instance fields
.field private final vertexA:Ljava/lang/Object;

.field private final vertexB:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Lat/stefl/commons/math/graph/AbstractUndirectedEdge;-><init>()V

    .line 9
    iput-object p1, p0, Lat/stefl/commons/math/graph/SimpleUndirectedEdge;->vertexA:Ljava/lang/Object;

    .line 10
    iput-object p2, p0, Lat/stefl/commons/math/graph/SimpleUndirectedEdge;->vertexB:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public contains(Ljava/lang/Object;)Z
    .locals 1

    .line 25
    iget-object v0, p0, Lat/stefl/commons/math/graph/SimpleUndirectedEdge;->vertexA:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lat/stefl/commons/math/graph/SimpleUndirectedEdge;->vertexB:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public getVertexA()Ljava/lang/Object;
    .locals 1

    .line 15
    iget-object v0, p0, Lat/stefl/commons/math/graph/SimpleUndirectedEdge;->vertexA:Ljava/lang/Object;

    return-object v0
.end method

.method public getVertexB()Ljava/lang/Object;
    .locals 1

    .line 20
    iget-object v0, p0, Lat/stefl/commons/math/graph/SimpleUndirectedEdge;->vertexB:Ljava/lang/Object;

    return-object v0
.end method
