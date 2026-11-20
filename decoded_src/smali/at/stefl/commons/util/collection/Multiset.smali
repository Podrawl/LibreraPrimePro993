.class public interface abstract Lat/stefl/commons/util/collection/Multiset;
.super Ljava/lang/Object;
.source "Multiset.java"

# interfaces
.implements Ljava/util/Set;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Set<",
        "TE;>;"
    }
.end annotation


# virtual methods
.method public abstract add(Ljava/lang/Object;I)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;I)Z"
        }
    .end annotation
.end method

.method public abstract contains(Ljava/lang/Object;I)Z
.end method

.method public abstract containsExactly(Ljava/lang/Object;I)Z
.end method

.method public abstract remove(Ljava/lang/Object;I)Z
.end method

.method public abstract removeAll(Ljava/lang/Object;)Z
.end method

.method public abstract uniqueCount()I
.end method

.method public abstract uniqueCount(Ljava/lang/Object;)I
.end method

.method public abstract uniqueIterator()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation
.end method

.method public abstract uniqueSet()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TE;>;"
        }
    .end annotation
.end method
