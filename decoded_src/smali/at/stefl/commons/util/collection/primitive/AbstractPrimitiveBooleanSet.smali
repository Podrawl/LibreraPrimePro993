.class public abstract Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanSet;
.super Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;
.source "AbstractPrimitiveBooleanSet.java"

# interfaces
.implements Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanSet;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanCollection;-><init>()V

    return-void
.end method


# virtual methods
.method public addAll(Ljava/util/Collection;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    .line 11
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanSet;->isFull()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 14
    :cond_0
    instance-of v0, p1, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanCollection;

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    .line 15
    check-cast p1, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanCollection;

    .line 16
    invoke-interface {p1, v1}, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanCollection;->contains(Z)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v1}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanSet;->add(Z)Z

    move-result v0

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    invoke-interface {p1, v2}, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanCollection;->contains(Z)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0, v2}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanSet;->add(Z)Z

    move-result v1

    :cond_2
    or-int p1, v0, v1

    return p1

    .line 18
    :cond_3
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0, v1}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanSet;->add(Z)Z

    move-result v0

    goto :goto_1

    :cond_4
    move v0, v1

    :goto_1
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p0, v2}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanSet;->add(Z)Z

    move-result v1

    :cond_5
    or-int p1, v0, v1

    return p1
.end method

.method public abstract isFull()Z
.end method

.method public abstract iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;
.end method

.method public bridge synthetic iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveIterator;
    .locals 1

    .line 5
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanSet;->iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic iterator()Ljava/util/Iterator;
    .locals 1

    .line 5
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanSet;->iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;

    move-result-object v0

    return-object v0
.end method
