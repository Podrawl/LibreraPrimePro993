.class public Lat/stefl/commons/io/StreamableStringSet;
.super Ljava/util/AbstractSet;
.source "StreamableStringSet.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSet<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# static fields
.field private static final VALUE:Ljava/lang/Object;


# instance fields
.field private final map:Lat/stefl/commons/io/StreamableStringMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/io/StreamableStringMap<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lat/stefl/commons/io/StreamableStringSet;->VALUE:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    .line 18
    new-instance v0, Lat/stefl/commons/io/StreamableStringMap;

    invoke-direct {v0}, Lat/stefl/commons/io/StreamableStringMap;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/io/StreamableStringSet;->map:Lat/stefl/commons/io/StreamableStringMap;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    .line 22
    new-instance v0, Lat/stefl/commons/io/StreamableStringMap;

    invoke-direct {v0, p1}, Lat/stefl/commons/io/StreamableStringMap;-><init>(I)V

    iput-object v0, p0, Lat/stefl/commons/io/StreamableStringSet;->map:Lat/stefl/commons/io/StreamableStringMap;

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/io/StreamableStringMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/io/StreamableStringMap<",
            "*>;)V"
        }
    .end annotation

    .line 32
    invoke-virtual {p1}, Lat/stefl/commons/io/StreamableStringMap;->size()I

    move-result v0

    invoke-direct {p0, v0}, Lat/stefl/commons/io/StreamableStringSet;-><init>(I)V

    .line 34
    invoke-virtual {p1}, Lat/stefl/commons/io/StreamableStringMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-virtual {p0, p1}, Lat/stefl/commons/io/StreamableStringSet;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public constructor <init>(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 26
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-direct {p0, v0}, Lat/stefl/commons/io/StreamableStringSet;-><init>(I)V

    .line 28
    invoke-virtual {p0, p1}, Lat/stefl/commons/io/StreamableStringSet;->addAll(Ljava/util/Collection;)Z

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

    .line 11
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lat/stefl/commons/io/StreamableStringSet;->add(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public add(Ljava/lang/String;)Z
    .locals 2

    .line 59
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringSet;->map:Lat/stefl/commons/io/StreamableStringMap;

    sget-object v1, Lat/stefl/commons/io/StreamableStringSet;->VALUE:Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Lat/stefl/commons/io/StreamableStringMap;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public clear()V
    .locals 1

    .line 78
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringSet;->map:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0}, Lat/stefl/commons/io/StreamableStringMap;->clear()V

    return-void
.end method

.method public clearBuffer()V
    .locals 1

    .line 73
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringSet;->map:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0}, Lat/stefl/commons/io/StreamableStringMap;->clearBuffer()V

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 1

    .line 54
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringSet;->map:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0, p1}, Lat/stefl/commons/io/StreamableStringMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isEmpty()Z
    .locals 1

    .line 39
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringSet;->map:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0}, Lat/stefl/commons/io/StreamableStringMap;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringSet;->map:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0}, Lat/stefl/commons/io/StreamableStringMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public match(Ljava/io/Reader;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringSet;->map:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0, p1}, Lat/stefl/commons/io/StreamableStringMap;->match(Ljava/io/Reader;)Lat/stefl/commons/util/collection/OrderedPair;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 69
    :cond_0
    invoke-virtual {p1}, Lat/stefl/commons/util/collection/OrderedPair;->getElement1()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 1

    .line 64
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringSet;->map:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0, p1}, Lat/stefl/commons/io/StreamableStringMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public size()I
    .locals 1

    .line 44
    iget-object v0, p0, Lat/stefl/commons/io/StreamableStringSet;->map:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0}, Lat/stefl/commons/io/StreamableStringMap;->size()I

    move-result v0

    return v0
.end method
