.class public abstract Lat/stefl/commons/util/iterator/SimpleDelegationIterable;
.super Lat/stefl/commons/util/iterator/DelegationIterable;
.source "SimpleDelegationIterable.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/iterator/DelegationIterable<",
        "TT;TT;>;"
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

    .line 7
    invoke-direct {p0, p1}, Lat/stefl/commons/util/iterator/DelegationIterable;-><init>(Ljava/lang/Iterable;)V

    return-void
.end method
