.class public Lat/stefl/commons/util/collection/CharArrayQueue;
.super Ljava/util/AbstractQueue;
.source "CharArrayQueue.java"

# interfaces
.implements Ljava/util/RandomAccess;
.implements Ljava/lang/CharSequence;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractQueue<",
        "Ljava/lang/Character;",
        ">;",
        "Ljava/util/RandomAccess;",
        "Ljava/lang/CharSequence;",
        "Ljava/io/Serializable;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = -0xb0bd16bbc02e977L


# instance fields
.field private buffer:[C

.field private head:I

.field private size:I


# direct methods
.method static bridge synthetic -$$Nest$fgetbuffer(Lat/stefl/commons/util/collection/CharArrayQueue;)[C
    .locals 0

    iget-object p0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsize(Lat/stefl/commons/util/collection/CharArrayQueue;)I
    .locals 0

    iget p0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    return p0
.end method

.method static bridge synthetic -$$Nest$mindex(Lat/stefl/commons/util/collection/CharArrayQueue;I)I
    .locals 0

    invoke-direct {p0, p1}, Lat/stefl/commons/util/collection/CharArrayQueue;->index(I)I

    move-result p0

    return p0
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/util/AbstractQueue;-><init>()V

    .line 22
    new-array p1, p1, [C

    iput-object p1, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    return-void
.end method

.method private index(I)I
    .locals 1

    .line 37
    iget v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->head:I

    add-int/2addr v0, p1

    iget-object p1, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    array-length p1, p1

    rem-int/2addr v0, p1

    return v0
.end method


# virtual methods
.method public add(C)Z
    .locals 1

    .line 72
    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/CharArrayQueue;->offer(C)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "queue is out of space"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public add(Ljava/lang/Character;)Z
    .locals 0

    .line 68
    invoke-virtual {p1}, Ljava/lang/Character;->charValue()C

    move-result p1

    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/CharArrayQueue;->add(C)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic add(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 12
    check-cast p1, Ljava/lang/Character;

    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/CharArrayQueue;->add(Ljava/lang/Character;)Z

    move-result p1

    return p1
.end method

.method public addAll(Ljava/lang/CharSequence;)Z
    .locals 3

    .line 98
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    iget-object v1, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    array-length v1, v1

    iget v2, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_2

    .line 100
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 102
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-ge v1, v0, :cond_1

    .line 103
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-virtual {p0, v0}, Lat/stefl/commons/util/collection/CharArrayQueue;->add(C)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1

    .line 98
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "given char sequence is to big"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addAll([C)Z
    .locals 2

    const/4 v0, 0x0

    .line 77
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/util/collection/CharArrayQueue;->addAll([CII)Z

    move-result p1

    return p1
.end method

.method public addAll([CII)Z
    .locals 4

    if-ltz p2, :cond_5

    if-ltz p3, :cond_4

    add-int v0, p2, p3

    .line 83
    array-length v1, p1

    if-gt v0, v1, :cond_3

    .line 84
    iget-object v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    array-length v1, v0

    iget v2, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    sub-int/2addr v1, v2

    if-gt p3, v1, :cond_2

    const/4 v1, 0x0

    if-nez p3, :cond_0

    return v1

    .line 88
    :cond_0
    array-length v0, v0

    invoke-direct {p0, v2}, Lat/stefl/commons/util/collection/CharArrayQueue;->index(I)I

    move-result v2

    sub-int/2addr v0, v2

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 89
    iget-object v2, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    iget v3, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    invoke-direct {p0, v3}, Lat/stefl/commons/util/collection/CharArrayQueue;->index(I)I

    move-result v3

    invoke-static {p1, p2, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 90
    iget-object v2, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    array-length v2, v2

    iget v3, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    invoke-direct {p0, v3}, Lat/stefl/commons/util/collection/CharArrayQueue;->index(I)I

    move-result v3

    sub-int/2addr v2, v3

    if-le p3, v2, :cond_1

    add-int/2addr p2, v0

    iget-object v2, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    sub-int v0, p3, v0

    invoke-static {p1, p2, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 92
    :cond_1
    iget p1, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    add-int/2addr p1, p3

    iput p1, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    const/4 p1, 0x1

    return p1

    .line 84
    :cond_2
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    const-string p2, "given buffer is to big"

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 83
    :cond_3
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1

    .line 82
    :cond_4
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    const-string p2, "length is negative"

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 81
    :cond_5
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    const-string p2, "offset is negative"

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public capacity()I
    .locals 1

    .line 182
    iget-object v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    array-length v0, v0

    return v0
.end method

.method public charAt(I)C
    .locals 1

    .line 198
    iget v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    if-ge p1, v0, :cond_0

    .line 200
    iget-object v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    invoke-direct {p0, p1}, Lat/stefl/commons/util/collection/CharArrayQueue;->index(I)I

    move-result p1

    aget-char p1, v0, p1

    return p1

    .line 198
    :cond_0
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {v0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(I)V

    throw v0
.end method

.method public clear()V
    .locals 1

    const/4 v0, 0x0

    .line 187
    iput v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->head:I

    .line 188
    iput v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    return-void
.end method

.method public element()Ljava/lang/Character;
    .locals 1

    .line 144
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/CharArrayQueue;->elementChar()C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic element()Ljava/lang/Object;
    .locals 1

    .line 12
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/CharArrayQueue;->element()Ljava/lang/Character;

    move-result-object v0

    return-object v0
.end method

.method public elementChar()C
    .locals 2

    .line 148
    iget v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    if-lez v0, :cond_0

    .line 150
    iget-object v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    iget v1, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->head:I

    aget-char v0, v0, v1

    return v0

    .line 148
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public get(I)C
    .locals 1

    .line 41
    iget v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    if-ge p1, v0, :cond_0

    .line 43
    iget-object v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    invoke-direct {p0, p1}, Lat/stefl/commons/util/collection/CharArrayQueue;->index(I)I

    move-result p1

    aget-char p1, v0, p1

    return p1

    .line 41
    :cond_0
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {v0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(I)V

    throw v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/Character;",
            ">;"
        }
    .end annotation

    .line 155
    new-instance v0, Lat/stefl/commons/util/collection/CharArrayQueue$1;

    invoke-direct {v0, p0}, Lat/stefl/commons/util/collection/CharArrayQueue$1;-><init>(Lat/stefl/commons/util/collection/CharArrayQueue;)V

    return-object v0
.end method

.method public length()I
    .locals 1

    .line 193
    iget v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    return v0
.end method

.method public offer(C)Z
    .locals 3

    .line 58
    iget-object v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    array-length v1, v0

    iget v2, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    if-gt v1, v2, :cond_0

    const/4 p1, 0x0

    return p1

    .line 60
    :cond_0
    invoke-direct {p0, v2}, Lat/stefl/commons/util/collection/CharArrayQueue;->index(I)I

    move-result v1

    aput-char p1, v0, v1

    .line 61
    iget p1, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    return v0
.end method

.method public offer(Ljava/lang/Character;)Z
    .locals 0

    .line 54
    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/CharArrayQueue;->offer(Ljava/lang/Character;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic offer(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 12
    check-cast p1, Ljava/lang/Character;

    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/CharArrayQueue;->offer(Ljava/lang/Character;)Z

    move-result p1

    return p1
.end method

.method public peek()Ljava/lang/Character;
    .locals 2

    .line 137
    iget v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    if-gtz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 139
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    iget v1, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->head:I

    aget-char v0, v0, v1

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic peek()Ljava/lang/Object;
    .locals 1

    .line 12
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/CharArrayQueue;->peek()Ljava/lang/Character;

    move-result-object v0

    return-object v0
.end method

.method public poll()Ljava/lang/Character;
    .locals 3

    .line 111
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/CharArrayQueue;->peek()Ljava/lang/Character;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    const/4 v1, 0x1

    .line 114
    invoke-direct {p0, v1}, Lat/stefl/commons/util/collection/CharArrayQueue;->index(I)I

    move-result v2

    iput v2, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->head:I

    .line 115
    iget v2, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    sub-int/2addr v2, v1

    iput v2, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    return-object v0
.end method

.method public bridge synthetic poll()Ljava/lang/Object;
    .locals 1

    .line 12
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/CharArrayQueue;->poll()Ljava/lang/Character;

    move-result-object v0

    return-object v0
.end method

.method public put(C)V
    .locals 2

    .line 47
    iget-object v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    iget v1, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    invoke-direct {p0, v1}, Lat/stefl/commons/util/collection/CharArrayQueue;->index(I)I

    move-result v1

    aput-char p1, v0, v1

    .line 48
    iget p1, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    iget-object v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    array-length v0, v0

    const/4 v1, 0x1

    if-ge p1, v0, :cond_0

    add-int/2addr p1, v1

    iput p1, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    return-void

    .line 49
    :cond_0
    invoke-direct {p0, v1}, Lat/stefl/commons/util/collection/CharArrayQueue;->index(I)I

    move-result p1

    iput p1, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->head:I

    return-void
.end method

.method public remove()Ljava/lang/Character;
    .locals 1

    .line 122
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/CharArrayQueue;->removeChar()C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic remove()Ljava/lang/Object;
    .locals 1

    .line 12
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/CharArrayQueue;->remove()Ljava/lang/Character;

    move-result-object v0

    return-object v0
.end method

.method public removeChar()C
    .locals 3

    .line 126
    iget v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    if-lez v0, :cond_0

    .line 128
    iget-object v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    iget v1, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->head:I

    aget-char v0, v0, v1

    const/4 v1, 0x1

    .line 129
    invoke-direct {p0, v1}, Lat/stefl/commons/util/collection/CharArrayQueue;->index(I)I

    move-result v2

    iput v2, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->head:I

    .line 130
    iget v2, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    sub-int/2addr v2, v1

    iput v2, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    return v0

    .line 126
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public size()I
    .locals 1

    .line 178
    iget v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    return v0
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .locals 5

    if-gt p1, p2, :cond_4

    .line 207
    iget v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    if-ge p1, v0, :cond_3

    if-gt p2, v0, :cond_2

    const/4 v0, 0x0

    if-ne p1, p2, :cond_0

    .line 209
    new-instance p1, Lat/stefl/commons/util/collection/CharArrayQueue;

    invoke-direct {p1, v0}, Lat/stefl/commons/util/collection/CharArrayQueue;-><init>(I)V

    return-object p1

    :cond_0
    sub-int/2addr p2, p1

    .line 212
    new-instance v1, Lat/stefl/commons/util/collection/CharArrayQueue;

    invoke-direct {v1, p2}, Lat/stefl/commons/util/collection/CharArrayQueue;-><init>(I)V

    .line 214
    iget-object v2, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    array-length v2, v2

    iget v3, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->head:I

    sub-int/2addr v2, v3

    invoke-static {p2, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 215
    iget-object v3, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    invoke-direct {p0, p1}, Lat/stefl/commons/util/collection/CharArrayQueue;->index(I)I

    move-result p1

    iget-object v4, v1, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    invoke-static {v3, p1, v4, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    if-ge v2, p2, :cond_1

    .line 216
    iget-object p1, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    iget-object v3, v1, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    sub-int v4, p2, v2

    invoke-static {p1, v0, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 218
    :cond_1
    iput p2, v1, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    return-object v1

    .line 208
    :cond_2
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1

    .line 207
    :cond_3
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1

    .line 205
    :cond_4
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    const-string p2, "start is higher than end"

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 27
    iget v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    new-array v1, v0, [C

    .line 29
    iget-object v2, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    array-length v2, v2

    iget v3, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->head:I

    sub-int/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 30
    iget-object v2, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    iget v3, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->head:I

    const/4 v4, 0x0

    invoke-static {v2, v3, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 31
    iget v2, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->size:I

    if-ge v0, v2, :cond_0

    iget-object v3, p0, Lat/stefl/commons/util/collection/CharArrayQueue;->buffer:[C

    sub-int/2addr v2, v0

    invoke-static {v3, v4, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 33
    :cond_0
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method
