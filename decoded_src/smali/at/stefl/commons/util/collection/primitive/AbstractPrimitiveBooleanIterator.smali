.class public abstract Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanIterator;
.super Ljava/lang/Object;
.source "AbstractPrimitiveBooleanIterator.java"

# interfaces
.implements Lat/stefl/commons/util/collection/primitive/PrimitiveBooleanIterator;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public next()Ljava/lang/Boolean;
    .locals 1

    .line 8
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanIterator;->nextPrimitive()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 3
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/primitive/AbstractPrimitiveBooleanIterator;->next()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
