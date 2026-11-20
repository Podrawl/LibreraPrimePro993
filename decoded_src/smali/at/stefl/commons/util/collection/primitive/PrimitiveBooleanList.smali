.class public interface abstract Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanList;
.super Ljava/lang/Object;
.source "PrimitiveBooleanList.java"

# interfaces
.implements Lat/stefl/commons/util/collection/primitive/PrimitiveList;
.implements Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanCollection;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lat/stefl/commons/util/collection/primitive/PrimitiveList<",
        "Ljava/lang/Boolean;",
        ">;",
        "Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanCollection;"
    }
.end annotation


# virtual methods
.method public abstract add(IZ)V
.end method

.method public abstract getPrimitive(I)Z
.end method

.method public abstract indexOf(Z)I
.end method

.method public abstract lastIndexOf(Z)I
.end method

.method public abstract set(IZ)Ljava/lang/Boolean;
.end method

.method public abstract subList(II)Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanList;
.end method

.method public bridge synthetic subList(II)Lat/stefl/commons/util/collection/primitive/PrimitiveList;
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

    .line 3
    invoke-interface {p0, p1, p2}, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanList;->subList(II)Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanList;

    move-result-object p1

    return-object p1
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

    .line 3
    invoke-interface {p0, p1, p2}, Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanList;->subList(II)Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanList;

    move-result-object p1

    return-object p1
.end method
