.class Lat/stefl/commons/io/StreamableStringMap$EntryWrapper;
.super Lat/stefl/commons/util/collection/AbstractEntryWrapper;
.source "StreamableStringMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/commons/io/StreamableStringMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EntryWrapper"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/collection/AbstractEntryWrapper<",
        "Lat/stefl/commons/util/string/AbstractCharSequence;",
        "Lat/stefl/commons/util/collection/OrderedPair<",
        "Ljava/lang/String;",
        "TV;>;",
        "Ljava/lang/String;",
        "TV;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/util/Map$Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Lat/stefl/commons/util/string/AbstractCharSequence;",
            "Lat/stefl/commons/util/collection/OrderedPair<",
            "Ljava/lang/String;",
            "TV;>;>;)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1}, Lat/stefl/commons/util/collection/AbstractEntryWrapper;-><init>(Ljava/util/Map$Entry;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic getKey()Ljava/lang/Object;
    .locals 1

    .line 24
    invoke-virtual {p0}, Lat/stefl/commons/io/StreamableStringMap$EntryWrapper;->getKey()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringMap$EntryWrapper;->entry:Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/util/string/AbstractCharSequence;

    invoke-virtual {v0}, Lat/stefl/commons/util/string/AbstractCharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .line 40
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringMap$EntryWrapper;->entry:Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/util/collection/OrderedPair;

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/OrderedPair;->getElement2()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)TV;"
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringMap$EntryWrapper;->entry:Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/util/collection/OrderedPair;

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/OrderedPair;->getElement2()Ljava/lang/Object;

    move-result-object v0

    .line 46
    iget-object v1, p0, Lat/stefl/commons/io/StreamableStringMap$EntryWrapper;->entry:Ljava/util/Map$Entry;

    iget-object v2, p0, Lat/stefl/commons/io/StreamableStringMap$EntryWrapper;->entry:Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lat/stefl/commons/util/collection/OrderedPair;

    invoke-virtual {v2, p1}, Lat/stefl/commons/util/collection/OrderedPair;->setElement2(Ljava/lang/Object;)Lat/stefl/commons/util/collection/OrderedPair;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
