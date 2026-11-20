.class public interface abstract Lat/stefl/commons/util/collection/primitive/PrimitiveList;
.super Ljava/lang/Object;
.source "PrimitiveList.java"

# interfaces
.implements Ljava/util/List;
.implements Lat/stefl/commons/util/collection/primitive/PrimitiveCollection;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/List<",
        "TE;>;",
        "Lat/stefl/commons/util/collection/primitive/PrimitiveCollection<",
        "TE;>;"
    }
.end annotation


# virtual methods
.method public abstract subList(II)Lat/stefl/commons/util/collection/primitive/PrimitiveList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lat/stefl/commons/util/collection/primitive/PrimitiveList<",
            "TE;>;"
        }
    .end annotation
.end method

.method public bridge synthetic subList(II)Ljava/util/List;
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

    .line 5
    invoke-interface {p0, p1, p2}, Lat/stefl/commons/util/collection/primitive/PrimitiveList;->subList(II)Lat/stefl/commons/util/collection/primitive/PrimitiveList;

    move-result-object p1

    return-object p1
.end method
