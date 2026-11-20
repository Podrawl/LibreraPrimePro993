.class public Lat/stefl/commons/util/collection/SimpleImmutableEntry;
.super Lat/stefl/commons/util/collection/SimpleEntry;
.source "SimpleImmutableEntry.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lat/stefl/commons/util/collection/SimpleImmutableEntry$Transformer;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/collection/SimpleEntry<",
        "TK;TV;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)V"
        }
    .end annotation

    .line 24
    invoke-direct {p0, p1, p2}, Lat/stefl/commons/util/collection/SimpleEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Map$Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "+TK;+TV;>;)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1}, Lat/stefl/commons/util/collection/SimpleEntry;-><init>(Ljava/util/Map$Entry;)V

    return-void
.end method

.method public static getImmutableTransformer()Lat/stefl/commons/util/collection/SimpleImmutableEntry$Transformer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">()",
            "Lat/stefl/commons/util/collection/SimpleImmutableEntry$Transformer<",
            "TK;TV;>;"
        }
    .end annotation

    .line 20
    new-instance v0, Lat/stefl/commons/util/collection/SimpleImmutableEntry$Transformer;

    invoke-direct {v0}, Lat/stefl/commons/util/collection/SimpleImmutableEntry$Transformer;-><init>()V

    return-object v0
.end method


# virtual methods
.method public setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)TV;"
        }
    .end annotation

    .line 33
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method
