.class public abstract Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveCollection;
.super Ljava/util/AbstractCollection;
.source "AbstractPrimitiveCollection.java"

# interfaces
.implements Lat/stefl/commons/util/collection/primitive/PrimitiveCollection;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/AbstractCollection<",
        "TE;>;",
        "Lat/stefl/commons/util/collection/primitive/PrimitiveCollection<",
        "TE;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveIterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lat/stefl/commons/util/collection/primitive/PrimitiveIterator<",
            "TE;>;"
        }
    .end annotation
.end method

.method public bridge synthetic iterator()Ljava/util/Iterator;
    .locals 1

    .line 5
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveCollection;->iterator()Lat/stefl/commons/util/collection/primitive/PrimitiveIterator;

    move-result-object v0

    return-object v0
.end method
