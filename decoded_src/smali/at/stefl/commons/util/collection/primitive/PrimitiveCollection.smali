.class public interface abstract Lat/stefl/commons/util/collection/primitive/PrimitiveCollection;
.super Ljava/lang/Object;
.source "PrimitiveCollection.java"

# interfaces
.implements Ljava/util/Collection;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Collection<",
        "TE;>;",
        "Ljava/lang/Iterable<",
        "TE;>;"
    }
.end annotation


# virtual methods
.method public abstract iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveIterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lat/stefl/commons/util/collection/primitive/PrimitiveIterator<",
            "TE;>;"
        }
    .end annotation
.end method

.method public bridge synthetic iterator()Ljava/util/Iterator;
    .locals 1

    .line 5
    invoke-interface {p0}, Lat/stefl/commons/util/collection/primitive/PrimitiveCollection;->iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveIterator;

    move-result-object v0

    return-object v0
.end method
