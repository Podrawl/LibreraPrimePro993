.class Lat/stefl/commons/io/StreamableStringMap$EntrySetIterator;
.super Lat/stefl/commons/util/iterator/DelegationIterator;
.source "StreamableStringMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/commons/io/StreamableStringMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EntrySetIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/commons/util/iterator/DelegationIterator<",
        "Ljava/util/Map$Entry<",
        "Lat/stefl/commons/util/string/AbstractCharSequence;",
        "Lat/stefl/commons/util/collection/OrderedPair<",
        "Ljava/lang/String;",
        "TV;>;>;",
        "Ljava/util/Map$Entry<",
        "Ljava/lang/String;",
        "TV;>;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lat/stefl/commons/io/StreamableStringMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 56
    invoke-static {p1}, Lat/stefl/commons/io/StreamableStringMap;->-$$Nest$fgetmap(Lat/stefl/commons/io/StreamableStringMap;)Ljava/util/HashMap;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-direct {p0, p1}, Lat/stefl/commons/util/iterator/DelegationIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 51
    invoke-virtual {p0}, Lat/stefl/commons/io/StreamableStringMap$EntrySetIterator;->next()Ljava/util/Map$Entry;

    move-result-object v0

    return-object v0
.end method

.method public next()Ljava/util/Map$Entry;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "TV;>;"
        }
    .end annotation

    .line 61
    new-instance v0, Lat/stefl/commons/io/StreamableStringMap$EntryWrapper;

    iget-object v1, p0, Lat/stefl/commons/io/StreamableStringMap$EntrySetIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-direct {v0, v1}, Lat/stefl/commons/io/StreamableStringMap$EntryWrapper;-><init>(Ljava/util/Map$Entry;)V

    return-object v0
.end method
