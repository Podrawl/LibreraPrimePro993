.class public Lat/stefl/commons/util/collection/SimpleOrderedPair;
.super Lat/stefl/commons/util/collection/OrderedPair;
.source "SimpleOrderedPair.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/collection/OrderedPair<",
        "TE;TE;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;TE;)V"
        }
    .end annotation

    .line 6
    invoke-direct {p0, p1, p2}, Lat/stefl/commons/util/collection/OrderedPair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic setElement1(Ljava/lang/Object;)Lat/stefl/commons/util/collection/OrderedPair;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 3
    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/SimpleOrderedPair;->setElement1(Ljava/lang/Object;)Lat/stefl/commons/util/collection/SimpleOrderedPair;

    move-result-object p1

    return-object p1
.end method

.method public setElement1(Ljava/lang/Object;)Lat/stefl/commons/util/collection/SimpleOrderedPair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)",
            "Lat/stefl/commons/util/collection/SimpleOrderedPair<",
            "TE;>;"
        }
    .end annotation

    .line 11
    new-instance v0, Lat/stefl/commons/util/collection/SimpleOrderedPair;

    invoke-virtual {p0}, Lat/stefl/commons/util/collection/SimpleOrderedPair;->getElement2()Ljava/lang/Object;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lat/stefl/commons/util/collection/SimpleOrderedPair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public bridge synthetic setElement2(Ljava/lang/Object;)Lat/stefl/commons/util/collection/OrderedPair;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 3
    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/SimpleOrderedPair;->setElement2(Ljava/lang/Object;)Lat/stefl/commons/util/collection/SimpleOrderedPair;

    move-result-object p1

    return-object p1
.end method

.method public setElement2(Ljava/lang/Object;)Lat/stefl/commons/util/collection/SimpleOrderedPair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)",
            "Lat/stefl/commons/util/collection/SimpleOrderedPair<",
            "TE;>;"
        }
    .end annotation

    .line 16
    new-instance v0, Lat/stefl/commons/util/collection/SimpleOrderedPair;

    invoke-virtual {p0}, Lat/stefl/commons/util/collection/SimpleOrderedPair;->getElement1()Ljava/lang/Object;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lat/stefl/commons/util/collection/SimpleOrderedPair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method
