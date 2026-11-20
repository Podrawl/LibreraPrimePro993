.class public Lat/stefl/commons/util/collection/EntryWrapper;
.super Lat/stefl/commons/util/collection/AbstractEntryWrapper;
.source "EntryWrapper.java"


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
        "Lat/stefl/commons/util/collection/AbstractEntryWrapper<",
        "TK1;TV1;TK2;TV2;>;"
    }
.end annotation


# instance fields
.field private final keyTransformer:Lat/stefl/commons/util/object/ObjectTransformer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/object/ObjectTransformer<",
            "-TK1;+TK2;>;"
        }
    .end annotation
.end field

.field private final valueExtractor:Lat/stefl/commons/util/object/ObjectPreserver;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/object/ObjectPreserver<",
            "-TV1;TV2;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Map$Entry;Lat/stefl/commons/util/object/ObjectTransformer;Lat/stefl/commons/util/object/ObjectPreserver;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "TK1;TV1;>;",
            "Lat/stefl/commons/util/object/ObjectTransformer<",
            "-TK1;+TK2;>;",
            "Lat/stefl/commons/util/object/ObjectPreserver<",
            "-TV1;TV2;>;)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0, p1}, Lat/stefl/commons/util/collection/AbstractEntryWrapper;-><init>(Ljava/util/Map$Entry;)V

    .line 19
    iput-object p2, p0, Lat/stefl/commons/util/collection/EntryWrapper;->keyTransformer:Lat/stefl/commons/util/object/ObjectTransformer;

    .line 20
    iput-object p3, p0, Lat/stefl/commons/util/collection/EntryWrapper;->valueExtractor:Lat/stefl/commons/util/object/ObjectPreserver;

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TK2;"
        }
    .end annotation

    .line 25
    iget-object v0, p0, Lat/stefl/commons/util/collection/EntryWrapper;->keyTransformer:Lat/stefl/commons/util/object/ObjectTransformer;

    iget-object v1, p0, Lat/stefl/commons/util/collection/EntryWrapper;->entry:Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lat/stefl/commons/util/object/ObjectTransformer;->transform(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV2;"
        }
    .end annotation

    .line 30
    iget-object v0, p0, Lat/stefl/commons/util/collection/EntryWrapper;->valueExtractor:Lat/stefl/commons/util/object/ObjectPreserver;

    iget-object v1, p0, Lat/stefl/commons/util/collection/EntryWrapper;->entry:Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lat/stefl/commons/util/object/ObjectPreserver;->transform(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV2;)TV2;"
        }
    .end annotation

    .line 35
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/EntryWrapper;->getValue()Ljava/lang/Object;

    move-result-object v0

    .line 36
    iget-object v1, p0, Lat/stefl/commons/util/collection/EntryWrapper;->valueExtractor:Lat/stefl/commons/util/object/ObjectPreserver;

    iget-object v2, p0, Lat/stefl/commons/util/collection/EntryWrapper;->entry:Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, p1, v2}, Lat/stefl/commons/util/object/ObjectPreserver;->preserve(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method
