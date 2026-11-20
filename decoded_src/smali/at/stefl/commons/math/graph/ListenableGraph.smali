.class public interface abstract Lat/stefl/commons/math/graph/ListenableGraph;
.super Ljava/lang/Object;
.source "ListenableGraph.java"

# interfaces
.implements Lat/stefl/commons/math/graph/Graph;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        "E::",
        "Lat/stefl/commons/math/graph/Edge;",
        ">",
        "Ljava/lang/Object;",
        "Lat/stefl/commons/math/graph/Graph<",
        "TV;TE;>;"
    }
.end annotation


# virtual methods
.method public abstract addListener(Lat/stefl/commons/math/graph/GraphListener;)V
.end method

.method public abstract removeListener(Lat/stefl/commons/math/graph/GraphListener;)V
.end method
