.class public Lorg/emdev/utils/collections/ArrayIterator;
.super Ljava/lang/Object;
.source "ArrayIterator.java"

# interfaces
.implements Ljava/util/Iterator;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TE;>;",
        "Ljava/lang/Iterable<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private index:I

.field private final values:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TE;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>([Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TE;)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 8
    iput v0, p0, Lorg/emdev/utils/collections/ArrayIterator;->index:I

    .line 11
    iput-object p1, p0, Lorg/emdev/utils/collections/ArrayIterator;->values:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 4

    .line 22
    iget v0, p0, Lorg/emdev/utils/collections/ArrayIterator;->index:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/emdev/utils/collections/ArrayIterator;->index:I

    .line 23
    :goto_0
    iget v0, p0, Lorg/emdev/utils/collections/ArrayIterator;->index:I

    iget-object v2, p0, Lorg/emdev/utils/collections/ArrayIterator;->values:[Ljava/lang/Object;

    array-length v3, v2

    if-ge v0, v3, :cond_1

    .line 24
    aget-object v3, v2, v0

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 27
    iput v0, p0, Lorg/emdev/utils/collections/ArrayIterator;->index:I

    goto :goto_0

    .line 29
    :cond_1
    :goto_1
    array-length v2, v2

    if-ge v0, v2, :cond_2

    return v1

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    const/4 v0, -0x1

    .line 16
    iput v0, p0, Lorg/emdev/utils/collections/ArrayIterator;->index:I

    return-object p0
.end method

.method public next()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 34
    iget v0, p0, Lorg/emdev/utils/collections/ArrayIterator;->index:I

    if-ltz v0, :cond_0

    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayIterator;->values:[Ljava/lang/Object;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    aget-object v0, v1, v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public remove()V
    .locals 3

    .line 39
    iget v0, p0, Lorg/emdev/utils/collections/ArrayIterator;->index:I

    if-ltz v0, :cond_0

    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayIterator;->values:[Ljava/lang/Object;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    const/4 v2, 0x0

    .line 40
    aput-object v2, v1, v0

    :cond_0
    return-void
.end method
