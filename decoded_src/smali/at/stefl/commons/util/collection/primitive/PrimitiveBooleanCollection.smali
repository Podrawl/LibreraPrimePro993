.class public interface abstract Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanCollection;
.super Ljava/lang/Object;
.source "PrimitiveBooleanCollection.java"

# interfaces
.implements Lat/stefl/commons/util/collection/primitive/PrimitiveCollection;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lat/stefl/commons/util/collection/primitive/PrimitiveCollection<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract add(Z)Z
.end method

.method public varargs abstract addAll([Z)Z
.end method

.method public abstract addAll([ZI)Z
.end method

.method public abstract addAll([ZII)Z
.end method

.method public abstract contains(Z)Z
.end method

.method public varargs abstract containsAll([Z)Z
.end method

.method public abstract containsAll([ZI)Z
.end method

.method public abstract containsAll([ZII)Z
.end method

.method public abstract iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;
.end method

.method public bridge synthetic iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveIterator;
    .locals 1

    .line 3
    invoke-interface {p0}, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanCollection;->iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic iterator()Ljava/util/Iterator;
    .locals 1

    .line 3
    invoke-interface {p0}, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanCollection;->iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;

    move-result-object v0

    return-object v0
.end method

.method public abstract remove(Z)Z
.end method

.method public varargs abstract removeAll([Z)Z
.end method

.method public abstract removeAll([ZI)Z
.end method

.method public abstract removeAll([ZII)Z
.end method

.method public abstract toPrimitiveArray()[Z
.end method
