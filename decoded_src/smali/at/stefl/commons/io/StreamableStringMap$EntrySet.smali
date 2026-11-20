.class Lat/stefl/commons/io/StreamableStringMap$EntrySet;
.super Ljava/util/AbstractSet;
.source "StreamableStringMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/commons/io/StreamableStringMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EntrySet"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSet<",
        "Ljava/util/Map$Entry<",
        "Ljava/lang/String;",
        "TV;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lat/stefl/commons/io/StreamableStringMap;


# direct methods
.method private constructor <init>(Lat/stefl/commons/io/StreamableStringMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 65
    iput-object p1, p0, Lat/stefl/commons/io/StreamableStringMap$EntrySet;->this$0:Lat/stefl/commons/io/StreamableStringMap;

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lat/stefl/commons/io/StreamableStringMap;Lat/stefl/commons/io/StreamableStringMap-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lat/stefl/commons/io/StreamableStringMap$EntrySet;-><init>(Lat/stefl/commons/io/StreamableStringMap;)V

    return-void
.end method


# virtual methods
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

    .line 65
    check-cast p1, Ljava/util/Map$Entry;

    invoke-virtual {p0, p1}, Lat/stefl/commons/io/StreamableStringMap$EntrySet;->add(Ljava/util/Map$Entry;)Z

    move-result p1

    return p1
.end method

.method public add(Ljava/util/Map$Entry;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "TV;>;)Z"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringMap$EntrySet;->this$0:Lat/stefl/commons/io/StreamableStringMap;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lat/stefl/commons/io/StreamableStringMap;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    return p1
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 1

    .line 87
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringMap$EntrySet;->this$0:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0, p1}, Lat/stefl/commons/io/StreamableStringMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "TV;>;>;"
        }
    .end annotation

    .line 69
    new-instance v0, Lat/stefl/commons/io/StreamableStringMap$EntrySetIterator;

    iget-object v1, p0, Lat/stefl/commons/io/StreamableStringMap$EntrySet;->this$0:Lat/stefl/commons/io/StreamableStringMap;

    invoke-direct {v0, v1}, Lat/stefl/commons/io/StreamableStringMap$EntrySetIterator;-><init>(Lat/stefl/commons/io/StreamableStringMap;)V

    return-object v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 2

    .line 80
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringMap$EntrySet;->this$0:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0, p1}, Lat/stefl/commons/io/StreamableStringMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 81
    iget-object v1, p0, Lat/stefl/commons/io/StreamableStringMap$EntrySet;->this$0:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v1, p1}, Lat/stefl/commons/io/StreamableStringMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return v0
.end method

.method public size()I
    .locals 1

    .line 92
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringMap$EntrySet;->this$0:Lat/stefl/commons/io/StreamableStringMap;

    invoke-static {v0}, Lat/stefl/commons/io/StreamableStringMap;->-$$Nest$fgetmap(Lat/stefl/commons/io/StreamableStringMap;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    return v0
.end method
