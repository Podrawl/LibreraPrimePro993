.class public abstract Lat/stefl/commons/util/collection/AbstractMultiset;
.super Ljava/util/AbstractSet;
.source "AbstractMultiset.java"

# interfaces
.implements Lat/stefl/commons/util/collection/Multiset;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lat/stefl/commons/util/collection/AbstractMultiset$UniqueSet;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/AbstractSet<",
        "TE;>;",
        "Lat/stefl/commons/util/collection/Multiset<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private uniqueSet:Lat/stefl/commons/util/collection/AbstractMultiset$UniqueSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/collection/AbstractMultiset<",
            "TE;>.UniqueSet;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    .line 88
    invoke-virtual {p0, p1, v0}, Lat/stefl/commons/util/collection/AbstractMultiset;->add(Ljava/lang/Object;I)Z

    move-result p1

    return p1
.end method

.method public contains(Ljava/lang/Object;I)Z
    .locals 2

    .line 74
    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/AbstractMultiset;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 75
    :cond_0
    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/AbstractMultiset;->uniqueCount(Ljava/lang/Object;)I

    move-result p1

    if-ge p1, p2, :cond_1

    return v1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public containsExactly(Ljava/lang/Object;I)Z
    .locals 2

    .line 81
    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/AbstractMultiset;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 82
    :cond_0
    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/AbstractMultiset;->uniqueCount(Ljava/lang/Object;)I

    move-result p1

    if-eq p1, p2, :cond_1

    return v1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 58
    :cond_1
    instance-of v2, p1, Lat/stefl/commons/util/collection/Multiset;

    if-nez v2, :cond_2

    return v0

    .line 59
    :cond_2
    check-cast p1, Lat/stefl/commons/util/collection/Multiset;

    .line 61
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/AbstractMultiset;->size()I

    move-result v2

    invoke-interface {p1}, Lat/stefl/commons/util/collection/Multiset;->size()I

    move-result v3

    if-eq v2, v3, :cond_3

    return v0

    .line 62
    :cond_3
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/AbstractMultiset;->uniqueCount()I

    move-result v2

    invoke-interface {p1}, Lat/stefl/commons/util/collection/Multiset;->uniqueCount()I

    move-result v3

    if-eq v2, v3, :cond_4

    return v0

    .line 64
    :cond_4
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/AbstractMultiset;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 65
    invoke-virtual {p0, v3}, Lat/stefl/commons/util/collection/AbstractMultiset;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    return v0

    .line 66
    :cond_6
    invoke-virtual {p0, v3}, Lat/stefl/commons/util/collection/AbstractMultiset;->uniqueCount(Ljava/lang/Object;)I

    move-result v4

    invoke-interface {p1, v3}, Lat/stefl/commons/util/collection/Multiset;->uniqueCount(Ljava/lang/Object;)I

    move-result v3

    if-eq v4, v3, :cond_5

    return v0

    :cond_7
    return v1
.end method

.method public hashCode()I
    .locals 3

    .line 45
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/AbstractMultiset;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 46
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_0

    :cond_1
    return v1
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 1

    const/4 v0, 0x1

    .line 93
    invoke-virtual {p0, p1, v0}, Lat/stefl/commons/util/collection/AbstractMultiset;->remove(Ljava/lang/Object;I)Z

    move-result p1

    return p1
.end method

.method public removeAll(Ljava/lang/Object;)Z
    .locals 1

    .line 98
    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/AbstractMultiset;->uniqueCount(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lat/stefl/commons/util/collection/AbstractMultiset;->remove(Ljava/lang/Object;I)Z

    move-result p1

    return p1
.end method

.method public uniqueSet()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TE;>;"
        }
    .end annotation

    .line 103
    iget-object v0, p0, Lat/stefl/commons/util/collection/AbstractMultiset;->uniqueSet:Lat/stefl/commons/util/collection/AbstractMultiset$UniqueSet;

    if-nez v0, :cond_0

    new-instance v0, Lat/stefl/commons/util/collection/AbstractMultiset$UniqueSet;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lat/stefl/commons/util/collection/AbstractMultiset$UniqueSet;-><init>(Lat/stefl/commons/util/collection/AbstractMultiset;Lat/stefl/commons/util/collection/AbstractMultiset-IA;)V

    iput-object v0, p0, Lat/stefl/commons/util/collection/AbstractMultiset;->uniqueSet:Lat/stefl/commons/util/collection/AbstractMultiset$UniqueSet;

    :cond_0
    return-object v0
.end method
