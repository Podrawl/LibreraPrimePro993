.class public Lat/stefl/commons/util/iterator/NoDeleteDelegationIterable;
.super Lat/stefl/commons/util/iterator/SimpleDelegationIterable;
.source "NoDeleteDelegationIterable.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/iterator/SimpleDelegationIterable<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+TT;>;)V"
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1}, Lat/stefl/commons/util/iterator/SimpleDelegationIterable;-><init>(Ljava/lang/Iterable;)V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 13
    new-instance v0, Lat/stefl/commons/util/iterator/NoDeleteDelegationIterator;

    iget-object v1, p0, Lat/stefl/commons/util/iterator/NoDeleteDelegationIterable;->iterable:Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, v1}, Lat/stefl/commons/util/iterator/NoDeleteDelegationIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method
