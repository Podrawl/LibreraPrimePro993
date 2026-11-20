.class public Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;
.super Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanSet;
.source "SimplePrimitiveBooleanSet.java"


# instance fields
.field private containsFalse:Z

.field private containsTrue:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanSet;-><init>()V

    return-void
.end method


# virtual methods
.method public add(Z)Z
    .locals 1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 25
    iget-boolean p1, p0, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->containsTrue:Z

    iput-boolean v0, p0, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->containsTrue:Z

    :goto_0
    xor-int/2addr p1, v0

    return p1

    .line 26
    :cond_0
    iget-boolean p1, p0, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->containsFalse:Z

    iput-boolean v0, p0, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->containsFalse:Z

    goto :goto_0
.end method

.method public contains(Z)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 31
    iget-boolean p1, p0, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->containsTrue:Z

    return p1

    .line 32
    :cond_0
    iget-boolean p1, p0, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->containsFalse:Z

    return p1
.end method

.method public isEmpty()Z
    .locals 2

    .line 10
    iget-boolean v0, p0, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->containsFalse:Z

    xor-int/lit8 v0, v0, 0x1

    iget-boolean v1, p0, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->containsTrue:Z

    xor-int/lit8 v1, v1, 0x1

    and-int/2addr v0, v1

    return v0
.end method

.method public isFull()Z
    .locals 2

    .line 15
    iget-boolean v0, p0, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->containsFalse:Z

    iget-boolean v1, p0, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->containsTrue:Z

    and-int/2addr v0, v1

    return v0
.end method

.method public iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public bridge synthetic iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveIterator;
    .locals 1

    .line 3
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic iterator()Ljava/util/Iterator;
    .locals 1

    .line 3
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;

    move-result-object v0

    return-object v0
.end method

.method public remove(Z)Z
    .locals 1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 37
    iget-boolean p1, p0, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->containsTrue:Z

    iput-boolean v0, p0, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->containsTrue:Z

    :goto_0
    xor-int/2addr p1, v0

    return p1

    .line 38
    :cond_0
    iget-boolean p1, p0, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->containsFalse:Z

    iput-boolean v0, p0, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->containsFalse:Z

    goto :goto_0
.end method

.method public size()I
    .locals 2

    .line 20
    iget-boolean v0, p0, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->containsFalse:Z

    iget-boolean v1, p0, Lat/stefl/commons/util/collection/primitive/SimplePrimitiveBooleanSet;->containsTrue:Z

    add-int/2addr v0, v1

    return v0
.end method
