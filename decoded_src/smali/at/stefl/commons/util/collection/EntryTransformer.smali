.class public Lat/stefl/commons/util/collection/EntryTransformer;
.super Ljava/lang/Object;
.source "EntryTransformer.java"

# interfaces
.implements Lat/stefl/commons/util/object/ObjectTransformer;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K1:",
        "Ljava/lang/Object;",
        "V1:",
        "Ljava/lang/Object;",
        "K2:",
        "Ljava/lang/Object;",
        "V2:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lat/stefl/commons/util/object/ObjectTransformer<",
        "Ljava/util/Map$Entry<",
        "TK1;TV1;>;",
        "Ljava/util/Map$Entry<",
        "TK2;TV2;>;>;"
    }
.end annotation


# instance fields
.field private final entryTransformer:Lat/stefl/commons/util/object/ObjectTransformer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/object/ObjectTransformer<",
            "-",
            "Lat/stefl/commons/util/collection/OrderedPair<",
            "TK2;TV2;>;+",
            "Ljava/util/Map$Entry<",
            "TK2;TV2;>;>;"
        }
    .end annotation
.end field

.field private final keyTransformer:Lat/stefl/commons/util/object/ObjectTransformer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/object/ObjectTransformer<",
            "-TK1;+TK2;>;"
        }
    .end annotation
.end field

.field private final valueTransformer:Lat/stefl/commons/util/object/ObjectTransformer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/object/ObjectTransformer<",
            "-TV1;+TV2;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lat/stefl/commons/util/object/ObjectTransformer;Lat/stefl/commons/util/object/ObjectTransformer;Lat/stefl/commons/util/object/ObjectTransformer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/util/object/ObjectTransformer<",
            "-TK1;+TK2;>;",
            "Lat/stefl/commons/util/object/ObjectTransformer<",
            "-TV1;+TV2;>;",
            "Lat/stefl/commons/util/object/ObjectTransformer<",
            "-",
            "Lat/stefl/commons/util/collection/OrderedPair<",
            "TK2;TV2;>;+",
            "Ljava/util/Map$Entry<",
            "TK2;TV2;>;>;)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lat/stefl/commons/util/collection/EntryTransformer;->keyTransformer:Lat/stefl/commons/util/object/ObjectTransformer;

    .line 19
    iput-object p2, p0, Lat/stefl/commons/util/collection/EntryTransformer;->valueTransformer:Lat/stefl/commons/util/object/ObjectTransformer;

    .line 20
    iput-object p3, p0, Lat/stefl/commons/util/collection/EntryTransformer;->entryTransformer:Lat/stefl/commons/util/object/ObjectTransformer;

    return-void
.end method


# virtual methods
.method public bridge synthetic transform(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 7
    check-cast p1, Ljava/util/Map$Entry;

    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/EntryTransformer;->transform(Ljava/util/Map$Entry;)Ljava/util/Map$Entry;

    move-result-object p1

    return-object p1
.end method

.method public transform(Ljava/util/Map$Entry;)Ljava/util/Map$Entry;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "TK1;TV1;>;)",
            "Ljava/util/Map$Entry<",
            "TK2;TV2;>;"
        }
    .end annotation

    .line 25
    iget-object v0, p0, Lat/stefl/commons/util/collection/EntryTransformer;->keyTransformer:Lat/stefl/commons/util/object/ObjectTransformer;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lat/stefl/commons/util/object/ObjectTransformer;->transform(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 26
    iget-object v1, p0, Lat/stefl/commons/util/collection/EntryTransformer;->valueTransformer:Lat/stefl/commons/util/object/ObjectTransformer;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v1, p1}, Lat/stefl/commons/util/object/ObjectTransformer;->transform(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 27
    iget-object v1, p0, Lat/stefl/commons/util/collection/EntryTransformer;->entryTransformer:Lat/stefl/commons/util/object/ObjectTransformer;

    new-instance v2, Lat/stefl/commons/util/collection/OrderedPair;

    invoke-direct {v2, v0, p1}, Lat/stefl/commons/util/collection/OrderedPair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 28
    invoke-interface {v1, v2}, Lat/stefl/commons/util/object/ObjectTransformer;->transform(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    return-object p1
.end method
