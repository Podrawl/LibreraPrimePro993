.class public abstract Lat/stefl/commons/math/graph/GenericGraphAdapter;
.super Lat/stefl/commons/math/graph/GraphAdapter;
.source "GenericGraphAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        "E::",
        "Lat/stefl/commons/math/graph/Edge;",
        ">",
        "Lat/stefl/commons/math/graph/GraphAdapter;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Lat/stefl/commons/math/graph/GraphAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final edgeAdded(Lat/stefl/commons/math/graph/Edge;)V
    .locals 0

    .line 21
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/GenericGraphAdapter;->edgeAddedGeneric(Lat/stefl/commons/math/graph/Edge;)V

    return-void
.end method

.method protected edgeAddedGeneric(Lat/stefl/commons/math/graph/Edge;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    return-void
.end method

.method public final edgeRemoved(Lat/stefl/commons/math/graph/Edge;)V
    .locals 0

    .line 39
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/GenericGraphAdapter;->edgeRemovedGeneric(Lat/stefl/commons/math/graph/Edge;)V

    return-void
.end method

.method protected edgeRemovedGeneric(Lat/stefl/commons/math/graph/Edge;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    return-void
.end method

.method public final vertexAdded(Ljava/lang/Object;)V
    .locals 0

    .line 12
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/GenericGraphAdapter;->vertexAddedGeneric(Ljava/lang/Object;)V

    return-void
.end method

.method protected vertexAddedGeneric(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)V"
        }
    .end annotation

    return-void
.end method

.method public final vertexRemoved(Ljava/lang/Object;)V
    .locals 0

    .line 30
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/graph/GenericGraphAdapter;->vertexAddedGeneric(Ljava/lang/Object;)V

    return-void
.end method

.method protected vertexRemovedGeneric(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)V"
        }
    .end annotation

    return-void
.end method
