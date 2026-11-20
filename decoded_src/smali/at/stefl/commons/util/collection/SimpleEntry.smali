.class public Lat/stefl/commons/util/collection/SimpleEntry;
.super Lat/stefl/commons/util/collection/AbstractEntry;
.source "SimpleEntry.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lat/stefl/commons/util/collection/SimpleEntry$Transformer;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/collection/AbstractEntry<",
        "TK;TV;>;"
    }
.end annotation


# instance fields
.field private final key:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TK;"
        }
    .end annotation
.end field

.field private value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TV;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Lat/stefl/commons/util/collection/AbstractEntry;-><init>()V

    .line 27
    iput-object p1, p0, Lat/stefl/commons/util/collection/SimpleEntry;->key:Ljava/lang/Object;

    .line 28
    iput-object p2, p0, Lat/stefl/commons/util/collection/SimpleEntry;->value:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/util/Map$Entry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "+TK;+TV;>;)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Lat/stefl/commons/util/collection/AbstractEntry;-><init>()V

    .line 32
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/util/collection/SimpleEntry;->key:Ljava/lang/Object;

    .line 33
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/commons/util/collection/SimpleEntry;->value:Ljava/lang/Object;

    return-void
.end method

.method public static getTransformer()Lat/stefl/commons/util/collection/SimpleEntry$Transformer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">()",
            "Lat/stefl/commons/util/collection/SimpleEntry$Transformer<",
            "TK;TV;>;"
        }
    .end annotation

    .line 20
    new-instance v0, Lat/stefl/commons/util/collection/SimpleEntry$Transformer;

    invoke-direct {v0}, Lat/stefl/commons/util/collection/SimpleEntry$Transformer;-><init>()V

    return-object v0
.end method


# virtual methods
.method public getKey()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TK;"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lat/stefl/commons/util/collection/SimpleEntry;->key:Ljava/lang/Object;

    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lat/stefl/commons/util/collection/SimpleEntry;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)TV;"
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lat/stefl/commons/util/collection/SimpleEntry;->value:Ljava/lang/Object;

    .line 49
    iput-object p1, p0, Lat/stefl/commons/util/collection/SimpleEntry;->value:Ljava/lang/Object;

    return-object v0
.end method
