.class public Lat/stefl/commons/util/iterator/LimitedIterator;
.super Lat/stefl/commons/util/iterator/SimpleDelegationIterator;
.source "LimitedIterator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/iterator/SimpleDelegationIterator<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private limit:I


# direct methods
.method public constructor <init>(Ljava/util/Iterator;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "TE;>;I)V"
        }
    .end annotation

    .line 11
    invoke-direct {p0, p1}, Lat/stefl/commons/util/iterator/SimpleDelegationIterator;-><init>(Ljava/util/Iterator;)V

    if-ltz p2, :cond_0

    .line 14
    iput p2, p0, Lat/stefl/commons/util/iterator/LimitedIterator;->limit:I

    return-void

    .line 13
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "limit < 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 26
    iget v0, p0, Lat/stefl/commons/util/iterator/LimitedIterator;->limit:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lat/stefl/commons/util/iterator/LimitedIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 19
    iget v0, p0, Lat/stefl/commons/util/iterator/LimitedIterator;->limit:I

    if-eqz v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    .line 20
    iput v0, p0, Lat/stefl/commons/util/iterator/LimitedIterator;->limit:I

    .line 21
    iget-object v0, p0, Lat/stefl/commons/util/iterator/LimitedIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 19
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
