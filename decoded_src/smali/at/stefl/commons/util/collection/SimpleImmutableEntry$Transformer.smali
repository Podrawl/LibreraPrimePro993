.class public Lat/stefl/commons/util/collection/SimpleImmutableEntry$Transformer;
.super Ljava/lang/Object;
.source "SimpleImmutableEntry.java"

# interfaces
.implements Lat/stefl/commons/util/object/ObjectTransformer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/commons/util/collection/SimpleImmutableEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Transformer"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lat/stefl/commons/util/object/ObjectTransformer<",
        "Lat/stefl/commons/util/collection/OrderedPair<",
        "TK;TV;>;",
        "Lat/stefl/commons/util/collection/SimpleImmutableEntry<",
        "TK;TV;>;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public transform(Lat/stefl/commons/util/collection/OrderedPair;)Lat/stefl/commons/util/collection/SimpleImmutableEntry;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/util/collection/OrderedPair<",
            "TK;TV;>;)",
            "Lat/stefl/commons/util/collection/SimpleImmutableEntry<",
            "TK;TV;>;"
        }
    .end annotation

    .line 14
    new-instance v0, Lat/stefl/commons/util/collection/SimpleImmutableEntry;

    invoke-virtual {p1}, Lat/stefl/commons/util/collection/OrderedPair;->getElement1()Ljava/lang/Object;

    move-result-object v1

    .line 15
    invoke-virtual {p1}, Lat/stefl/commons/util/collection/OrderedPair;->getElement2()Ljava/lang/Object;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lat/stefl/commons/util/collection/SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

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

    .line 9
    check-cast p1, Lat/stefl/commons/util/collection/OrderedPair;

    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/SimpleImmutableEntry$Transformer;->transform(Lat/stefl/commons/util/collection/OrderedPair;)Lat/stefl/commons/util/collection/SimpleImmutableEntry;

    move-result-object p1

    return-object p1
.end method
