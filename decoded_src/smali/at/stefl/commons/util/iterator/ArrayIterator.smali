.class public Lat/stefl/commons/util/iterator/ArrayIterator;
.super Lat/stefl/commons/util/iterator/AbstractIterator;
.source "ArrayIterator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/iterator/AbstractIterator<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final array:Ljava/lang/Object;

.field private index:I

.field private final length:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1

    .line 12
    invoke-direct {p0}, Lat/stefl/commons/util/iterator/AbstractIterator;-><init>()V

    .line 13
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 16
    iput-object p1, p0, Lat/stefl/commons/util/iterator/ArrayIterator;->array:Ljava/lang/Object;

    .line 17
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lat/stefl/commons/util/iterator/ArrayIterator;->length:I

    return-void

    .line 13
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "not an array"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 22
    iget v0, p0, Lat/stefl/commons/util/iterator/ArrayIterator;->index:I

    iget v1, p0, Lat/stefl/commons/util/iterator/ArrayIterator;->length:I

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lat/stefl/commons/util/iterator/ArrayIterator;->array:Ljava/lang/Object;

    iget v1, p0, Lat/stefl/commons/util/iterator/ArrayIterator;->index:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lat/stefl/commons/util/iterator/ArrayIterator;->index:I

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
