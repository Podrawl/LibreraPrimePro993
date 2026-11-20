.class public abstract Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;
.super Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveCollection;
.source "AbstractPrimitiveBooleanCollection.java"

# interfaces
.implements Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanCollection;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveCollection<",
        "Ljava/lang/Boolean;",
        ">;",
        "Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanCollection;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveCollection;-><init>()V

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Boolean;)Z
    .locals 0

    .line 12
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->add(Z)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic add(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 6
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->add(Ljava/lang/Boolean;)Z

    move-result p1

    return p1
.end method

.method public addAll(Ljava/util/Collection;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    .line 20
    instance-of v0, p1, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanCollection;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 22
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    check-cast p1, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;

    .line 23
    :goto_0
    invoke-interface {p1}, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 24
    invoke-interface {p1}, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;->nextPrimitive()Z

    move-result v0

    invoke-virtual {p0, v0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->add(Z)Z

    move-result v0

    or-int/2addr v1, v0

    goto :goto_0

    :cond_0
    return v1

    .line 26
    :cond_1
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 27
    invoke-virtual {p0, v0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->add(Ljava/lang/Boolean;)Z

    move-result v0

    or-int/2addr v1, v0

    goto :goto_1

    :cond_2
    return v1
.end method

.method public varargs addAll([Z)Z
    .locals 2

    const/4 v0, 0x0

    .line 35
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->addAll([ZII)Z

    move-result p1

    return p1
.end method

.method public addAll([ZI)Z
    .locals 1

    .line 40
    array-length v0, p1

    sub-int/2addr v0, p2

    invoke-virtual {p0, p1, p2, v0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->addAll([ZII)Z

    move-result p1

    return p1
.end method

.method public addAll([ZII)Z
    .locals 2

    add-int/2addr p3, p2

    const/4 v0, 0x0

    :goto_0
    if-ge p2, p3, :cond_0

    .line 48
    aget-boolean v1, p1, p2

    invoke-virtual {p0, v1}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->add(Z)Z

    move-result v1

    or-int/2addr v0, v1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 1

    .line 54
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 55
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    .line 56
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->contains(Z)Z

    move-result p1

    return p1

    .line 55
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 61
    instance-of v0, p1, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanCollection;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 63
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    check-cast p1, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;

    .line 64
    :cond_0
    invoke-interface {p1}, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 65
    invoke-interface {p1}, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;->nextPrimitive()Z

    move-result v0

    invoke-virtual {p0, v0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->contains(Z)Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    .line 67
    :cond_1
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 68
    invoke-virtual {p0, v0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    :cond_3
    const/4 p1, 0x1

    return p1
.end method

.method public varargs containsAll([Z)Z
    .locals 2

    const/4 v0, 0x0

    .line 76
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->containsAll([ZII)Z

    move-result p1

    return p1
.end method

.method public containsAll([ZI)Z
    .locals 1

    .line 81
    array-length v0, p1

    sub-int/2addr v0, p2

    invoke-virtual {p0, p1, p2, v0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->containsAll([ZII)Z

    move-result p1

    return p1
.end method

.method public containsAll([ZII)Z
    .locals 1

    add-int/2addr p3, p2

    :goto_0
    if-ge p2, p3, :cond_1

    .line 88
    aget-boolean v0, p1, p2

    invoke-virtual {p0, v0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->contains(Z)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public abstract iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;
.end method

.method public bridge synthetic iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveIterator;
    .locals 1

    .line 6
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic iterator()Ljava/util/Iterator;
    .locals 1

    .line 6
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;

    move-result-object v0

    return-object v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 1

    .line 94
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    .line 96
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->remove(Z)Z

    move-result p1

    return p1

    .line 95
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 103
    instance-of v0, p1, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanCollection;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 105
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    check-cast p1, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;

    .line 106
    :goto_0
    invoke-interface {p1}, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    invoke-interface {p1}, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;->nextPrimitive()Z

    move-result v0

    invoke-virtual {p0, v0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->remove(Z)Z

    move-result v0

    or-int/2addr v1, v0

    goto :goto_0

    :cond_0
    return v1

    .line 109
    :cond_1
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 110
    invoke-virtual {p0, v0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->remove(Ljava/lang/Object;)Z

    move-result v0

    or-int/2addr v1, v0

    goto :goto_1

    :cond_2
    return v1
.end method

.method public varargs removeAll([Z)Z
    .locals 2

    const/4 v0, 0x0

    .line 118
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->removeAll([ZII)Z

    move-result p1

    return p1
.end method

.method public removeAll([ZI)Z
    .locals 1

    .line 123
    array-length v0, p1

    sub-int/2addr v0, p2

    invoke-virtual {p0, p1, p2, v0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->removeAll([ZII)Z

    move-result p1

    return p1
.end method

.method public removeAll([ZII)Z
    .locals 2

    add-int/2addr p3, p2

    const/4 v0, 0x0

    :goto_0
    if-ge p2, p3, :cond_0

    .line 131
    aget-boolean v1, p1, p2

    invoke-virtual {p0, v1}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->remove(Z)Z

    move-result v1

    or-int/2addr v0, v1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 139
    instance-of v0, p1, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanCollection;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 141
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;

    .line 142
    :cond_0
    :goto_0
    invoke-interface {v0}, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 143
    invoke-interface {v0}, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;->nextPrimitive()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 144
    invoke-interface {v0}, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;->remove()V

    move v2, v1

    goto :goto_0

    :cond_1
    return v2

    .line 149
    :cond_2
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;

    move-result-object v0

    .line 150
    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 151
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 152
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    move v2, v1

    goto :goto_1

    :cond_4
    return v2
.end method

.method public toPrimitiveArray()[Z
    .locals 5

    .line 166
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->size()I

    move-result v0

    .line 167
    new-array v1, v0, [Z

    .line 168
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;->iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    .line 170
    invoke-interface {v2}, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;->nextPrimitive()Z

    move-result v4

    aput-boolean v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method
