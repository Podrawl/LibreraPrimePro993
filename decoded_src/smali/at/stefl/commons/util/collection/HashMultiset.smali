.class public Lat/stefl/commons/util/collection/HashMultiset;
.super Lat/stefl/commons/util/collection/MultisetWrapper;
.source "HashMultiset.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/collection/MultisetWrapper<",
        "TE;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 11
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-direct {p0, v0}, Lat/stefl/commons/util/collection/MultisetWrapper;-><init>(Ljava/util/Map;)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 15
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(I)V

    invoke-direct {p0, v0}, Lat/stefl/commons/util/collection/MultisetWrapper;-><init>(Ljava/util/Map;)V

    return-void
.end method

.method public constructor <init>(IF)V
    .locals 1

    .line 19
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1, p2}, Ljava/util/HashMap;-><init>(IF)V

    invoke-direct {p0, v0}, Lat/stefl/commons/util/collection/MultisetWrapper;-><init>(Ljava/util/Map;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TE;>;)V"
        }
    .end annotation

    .line 23
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-direct {p0, v0}, Lat/stefl/commons/util/collection/HashMultiset;-><init>(I)V

    .line 24
    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/HashMultiset;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
