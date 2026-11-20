.class public abstract Lat/stefl/commons/util/collection/MultisetWrapper;
.super Lat/stefl/commons/util/collection/AbstractMultiset;
.source "MultisetWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;,
        Lat/stefl/commons/util/collection/MultisetWrapper$UniqueIterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/collection/AbstractMultiset<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "TE;",
            "Lat/stefl/commons/util/primitive/IntegerReference;",
            ">;"
        }
    .end annotation
.end field

.field private size:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmap(Lat/stefl/commons/util/collection/MultisetWrapper;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->map:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsize(Lat/stefl/commons/util/collection/MultisetWrapper;)I
    .locals 0

    iget p0, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->size:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputsize(Lat/stefl/commons/util/collection/MultisetWrapper;I)V
    .locals 0

    iput p1, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->size:I

    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "TE;",
            "Lat/stefl/commons/util/primitive/IntegerReference;",
            ">;)V"
        }
    .end annotation

    .line 90
    invoke-direct {p0}, Lat/stefl/commons/util/collection/AbstractMultiset;-><init>()V

    .line 91
    iput-object p1, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->map:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;I)Z"
        }
    .end annotation

    if-lez p2, :cond_1

    .line 155
    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/util/primitive/IntegerReference;

    if-nez v0, :cond_0

    .line 156
    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->map:Ljava/util/Map;

    new-instance v1, Lat/stefl/commons/util/primitive/IntegerReference;

    invoke-direct {v1}, Lat/stefl/commons/util/primitive/IntegerReference;-><init>()V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v1

    .line 159
    :cond_0
    iget p1, v0, Lat/stefl/commons/util/primitive/IntegerReference;->value:I

    add-int/2addr p1, p2

    iput p1, v0, Lat/stefl/commons/util/primitive/IntegerReference;->value:I

    .line 160
    iget p1, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->size:I

    add-int/2addr p1, p2

    iput p1, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->size:I

    const/4 p1, 0x1

    return p1

    .line 153
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "c <= 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public clear()V
    .locals 1

    .line 194
    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->map:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    .line 195
    iput v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->size:I

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 1

    .line 136
    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public contains(Ljava/lang/Object;I)Z
    .locals 0

    if-lez p2, :cond_1

    .line 142
    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/MultisetWrapper;->uniqueCount(Ljava/lang/Object;)I

    move-result p1

    if-lt p1, p2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1

    .line 141
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "c <= 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public containsExactly(Ljava/lang/Object;I)Z
    .locals 0

    if-lez p2, :cond_1

    .line 148
    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/MultisetWrapper;->uniqueCount(Ljava/lang/Object;)I

    move-result p1

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1

    .line 147
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "c <= 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    .line 96
    instance-of v0, p1, Lat/stefl/commons/util/collection/MultisetWrapper;

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Lat/stefl/commons/util/collection/AbstractMultiset;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 97
    :cond_0
    check-cast p1, Lat/stefl/commons/util/collection/MultisetWrapper;

    .line 99
    iget v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->size:I

    iget v1, p1, Lat/stefl/commons/util/collection/MultisetWrapper;->size:I

    if-eq v0, v1, :cond_1

    const/4 p1, 0x0

    return p1

    .line 100
    :cond_1
    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->map:Ljava/util/Map;

    iget-object p1, p1, Lat/stefl/commons/util/collection/MultisetWrapper;->map:Ljava/util/Map;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isEmpty()Z
    .locals 1

    .line 131
    iget v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->size:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    .line 111
    new-instance v0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;-><init>(Lat/stefl/commons/util/collection/MultisetWrapper;Lat/stefl/commons/util/collection/MultisetWrapper-IA;)V

    return-object v0
.end method

.method public remove(Ljava/lang/Object;I)Z
    .locals 2

    if-lez p2, :cond_2

    .line 168
    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/util/primitive/IntegerReference;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 171
    :cond_0
    iget v1, v0, Lat/stefl/commons/util/primitive/IntegerReference;->value:I

    if-gt v1, p2, :cond_1

    .line 172
    iget-object p2, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->map:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    iget p1, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->size:I

    iget p2, v0, Lat/stefl/commons/util/primitive/IntegerReference;->value:I

    sub-int/2addr p1, p2

    iput p1, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->size:I

    goto :goto_0

    .line 175
    :cond_1
    iget p1, v0, Lat/stefl/commons/util/primitive/IntegerReference;->value:I

    sub-int/2addr p1, p2

    iput p1, v0, Lat/stefl/commons/util/primitive/IntegerReference;->value:I

    .line 176
    iget p1, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->size:I

    sub-int/2addr p1, p2

    iput p1, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->size:I

    :goto_0
    const/4 p1, 0x1

    return p1

    .line 166
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "c <= 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public removeAll(Ljava/lang/Object;)Z
    .locals 2

    .line 184
    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/util/primitive/IntegerReference;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 187
    :cond_0
    iget-object v1, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->map:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    iget p1, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->size:I

    iget v0, v0, Lat/stefl/commons/util/primitive/IntegerReference;->value:I

    sub-int/2addr p1, v0

    iput p1, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->size:I

    const/4 p1, 0x1

    return p1
.end method

.method public size()I
    .locals 1

    .line 121
    iget v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->size:I

    return v0
.end method

.method public uniqueCount()I
    .locals 1

    .line 126
    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->map:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0
.end method

.method public uniqueCount(Ljava/lang/Object;)I
    .locals 1

    .line 105
    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lat/stefl/commons/util/primitive/IntegerReference;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 106
    :cond_0
    iget p1, p1, Lat/stefl/commons/util/primitive/IntegerReference;->value:I

    return p1
.end method

.method public uniqueIterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    .line 116
    new-instance v0, Lat/stefl/commons/util/collection/MultisetWrapper$UniqueIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lat/stefl/commons/util/collection/MultisetWrapper$UniqueIterator;-><init>(Lat/stefl/commons/util/collection/MultisetWrapper;Lat/stefl/commons/util/collection/MultisetWrapper-IA;)V

    return-object v0
.end method
