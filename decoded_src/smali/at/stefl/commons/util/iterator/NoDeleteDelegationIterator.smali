.class public Lat/stefl/commons/util/iterator/NoDeleteDelegationIterator;
.super Lat/stefl/commons/util/iterator/SimpleDelegationIterator;
.source "NoDeleteDelegationIterator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/iterator/SimpleDelegationIterator<",
        "TE;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/util/Iterator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TE;>;)V"
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1}, Lat/stefl/commons/util/iterator/SimpleDelegationIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public remove()V
    .locals 1

    .line 13
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
