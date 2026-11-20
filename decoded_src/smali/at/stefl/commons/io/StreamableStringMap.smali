.class public Lat/stefl/commons/io/StreamableStringMap;
.super Ljava/util/AbstractMap;
.source "StreamableStringMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lat/stefl/commons/io/StreamableStringMap$EntrySet;,
        Lat/stefl/commons/io/StreamableStringMap$EntrySetIterator;,
        Lat/stefl/commons/io/StreamableStringMap$EntryWrapper;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/AbstractMap<",
        "Ljava/lang/String;",
        "TV;>;"
    }
.end annotation


# instance fields
.field private buffer:[C

.field private bufferSize:I

.field private entrySet:Lat/stefl/commons/io/StreamableStringMap$EntrySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/io/StreamableStringMap<",
            "TV;>.EntrySet;"
        }
    .end annotation
.end field

.field private final map:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lat/stefl/commons/util/string/AbstractCharSequence;",
            "Lat/stefl/commons/util/collection/OrderedPair<",
            "Ljava/lang/String;",
            "TV;>;>;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmap(Lat/stefl/commons/io/StreamableStringMap;)Ljava/util/HashMap;
    .locals 0

    iget-object p0, p0, Lat/stefl/commons/io/StreamableStringMap;->map:Ljava/util/HashMap;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 1

    .line 103
    invoke-direct {p0}, Ljava/util/AbstractMap;-><init>()V

    .line 104
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/io/StreamableStringMap;->map:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 107
    invoke-direct {p0}, Ljava/util/AbstractMap;-><init>()V

    .line 108
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lat/stefl/commons/io/StreamableStringMap;->map:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+",
            "Ljava/lang/String;",
            "+TV;>;)V"
        }
    .end annotation

    .line 113
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    invoke-direct {p0, v0}, Lat/stefl/commons/io/StreamableStringMap;-><init>(I)V

    .line 115
    invoke-virtual {p0, p1}, Lat/stefl/commons/io/StreamableStringMap;->putAll(Ljava/util/Map;)V

    return-void
.end method

.method private get(Ljava/lang/CharSequence;)Lat/stefl/commons/util/collection/OrderedPair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            ")",
            "Lat/stefl/commons/util/collection/OrderedPair<",
            "Ljava/lang/String;",
            "TV;>;"
        }
    .end annotation

    .line 166
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringMap;->map:Ljava/util/HashMap;

    new-instance v1, Lat/stefl/commons/util/string/CharSequenceWraper;

    invoke-direct {v1, p1}, Lat/stefl/commons/util/string/CharSequenceWraper;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lat/stefl/commons/util/collection/OrderedPair;

    return-object p1
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 191
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringMap;->map:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    const/4 v0, 0x0

    .line 192
    iput-object v0, p0, Lat/stefl/commons/io/StreamableStringMap;->entrySet:Lat/stefl/commons/io/StreamableStringMap$EntrySet;

    .line 194
    invoke-virtual {p0}, Lat/stefl/commons/io/StreamableStringMap;->clearBuffer()V

    return-void
.end method

.method public clearBuffer()V
    .locals 1

    const/4 v0, 0x0

    .line 185
    iput v0, p0, Lat/stefl/commons/io/StreamableStringMap;->bufferSize:I

    const/4 v0, 0x0

    .line 186
    iput-object v0, p0, Lat/stefl/commons/io/StreamableStringMap;->buffer:[C

    return-void
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .locals 1

    .line 146
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 147
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lat/stefl/commons/io/StreamableStringMap;->containsKey(Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 146
    :cond_0
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1
.end method

.method public containsKey(Ljava/lang/String;)Z
    .locals 2

    .line 151
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringMap;->map:Ljava/util/HashMap;

    new-instance v1, Lat/stefl/commons/util/string/CharSequenceWraper;

    invoke-direct {v1, p1}, Lat/stefl/commons/util/string/CharSequenceWraper;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public entrySet()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "TV;>;>;"
        }
    .end annotation

    .line 180
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringMap;->entrySet:Lat/stefl/commons/io/StreamableStringMap$EntrySet;

    if-nez v0, :cond_0

    new-instance v0, Lat/stefl/commons/io/StreamableStringMap$EntrySet;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lat/stefl/commons/io/StreamableStringMap$EntrySet;-><init>(Lat/stefl/commons/io/StreamableStringMap;Lat/stefl/commons/io/StreamableStringMap-IA;)V

    iput-object v0, p0, Lat/stefl/commons/io/StreamableStringMap;->entrySet:Lat/stefl/commons/io/StreamableStringMap$EntrySet;

    .line 181
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringMap;->entrySet:Lat/stefl/commons/io/StreamableStringMap$EntrySet;

    return-object v0
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    .line 156
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 157
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lat/stefl/commons/io/StreamableStringMap;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 156
    :cond_0
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1
.end method

.method public get(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TV;"
        }
    .end annotation

    .line 161
    invoke-direct {p0, p1}, Lat/stefl/commons/io/StreamableStringMap;->get(Ljava/lang/CharSequence;)Lat/stefl/commons/util/collection/OrderedPair;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 162
    :cond_0
    invoke-virtual {p1}, Lat/stefl/commons/util/collection/OrderedPair;->getElement2()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public match(Ljava/io/Reader;)Lat/stefl/commons/util/collection/OrderedPair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/Reader;",
            ")",
            "Lat/stefl/commons/util/collection/OrderedPair<",
            "Ljava/lang/String;",
            "TV;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringMap;->buffer:[C

    if-nez v0, :cond_0

    iget v0, p0, Lat/stefl/commons/io/StreamableStringMap;->bufferSize:I

    new-array v0, v0, [C

    iput-object v0, p0, Lat/stefl/commons/io/StreamableStringMap;->buffer:[C

    .line 172
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringMap;->buffer:[C

    invoke-static {p1, v0}, Lat/stefl/commons/io/CharStreamUtil;->readTireless(Ljava/io/Reader;[C)I

    move-result p1

    .line 174
    new-instance v0, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;

    iget-object v1, p0, Lat/stefl/commons/io/StreamableStringMap;->buffer:[C

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;-><init>([CII)V

    .line 175
    iget-object p1, p0, Lat/stefl/commons/io/StreamableStringMap;->map:Ljava/util/HashMap;

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lat/stefl/commons/util/collection/OrderedPair;

    return-object p1
.end method

.method public bridge synthetic put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 22
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lat/stefl/commons/io/StreamableStringMap;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "TV;)TV;"
        }
    .end annotation

    .line 120
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 122
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 123
    iget v1, p0, Lat/stefl/commons/io/StreamableStringMap;->bufferSize:I

    if-le v0, v1, :cond_0

    .line 124
    iput v0, p0, Lat/stefl/commons/io/StreamableStringMap;->bufferSize:I

    .line 125
    iget-object v1, p0, Lat/stefl/commons/io/StreamableStringMap;->buffer:[C

    if-eqz v1, :cond_0

    new-array v0, v0, [C

    iput-object v0, p0, Lat/stefl/commons/io/StreamableStringMap;->buffer:[C

    .line 128
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringMap;->map:Ljava/util/HashMap;

    new-instance v1, Lat/stefl/commons/util/string/CharSequenceWraper;

    invoke-direct {v1, p1}, Lat/stefl/commons/util/string/CharSequenceWraper;-><init>(Ljava/lang/CharSequence;)V

    new-instance v2, Lat/stefl/commons/util/collection/OrderedPair;

    invoke-direct {v2, p1, p2}, Lat/stefl/commons/util/collection/OrderedPair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lat/stefl/commons/util/collection/OrderedPair;

    if-nez p1, :cond_1

    const/4 p1, 0x0

    return-object p1

    .line 130
    :cond_1
    invoke-virtual {p1}, Lat/stefl/commons/util/collection/OrderedPair;->getElement2()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public remove(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    .line 135
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 136
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lat/stefl/commons/io/StreamableStringMap;->remove(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 135
    :cond_0
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1
.end method

.method public remove(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TV;"
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringMap;->map:Ljava/util/HashMap;

    new-instance v1, Lat/stefl/commons/util/string/CharSequenceWraper;

    invoke-direct {v1, p1}, Lat/stefl/commons/util/string/CharSequenceWraper;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lat/stefl/commons/util/collection/OrderedPair;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 141
    :cond_0
    invoke-virtual {p1}, Lat/stefl/commons/util/collection/OrderedPair;->getElement2()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
