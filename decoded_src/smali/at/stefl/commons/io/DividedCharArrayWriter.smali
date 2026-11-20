.class public Lat/stefl/commons/io/DividedCharArrayWriter;
.super Ljava/io/Writer;
.source "DividedCharArrayWriter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;
    }
.end annotation


# static fields
.field private static final DEFAULT_INITIAL_SIZE:I = 0x10


# instance fields
.field private currentBuffer:[C

.field private currentIndex:I

.field private currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/collection/SingleLinkedNode<",
            "[C>;"
        }
    .end annotation
.end field

.field private headNode:Lat/stefl/commons/util/collection/SingleLinkedNode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/collection/SingleLinkedNode<",
            "[C>;"
        }
    .end annotation
.end field

.field private revision:I

.field private size:I


# direct methods
.method static bridge synthetic -$$Nest$fgetheadNode(Lat/stefl/commons/io/DividedCharArrayWriter;)Lat/stefl/commons/util/collection/SingleLinkedNode;
    .locals 0

    iget-object p0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->headNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrevision(Lat/stefl/commons/io/DividedCharArrayWriter;)I
    .locals 0

    iget p0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->revision:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsize(Lat/stefl/commons/io/DividedCharArrayWriter;)I
    .locals 0

    iget p0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    return p0
.end method

.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x10

    .line 98
    invoke-direct {p0, v0}, Lat/stefl/commons/io/DividedCharArrayWriter;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 101
    invoke-direct {p0}, Ljava/io/Writer;-><init>()V

    .line 102
    new-instance v0, Lat/stefl/commons/util/collection/SingleLinkedNode;

    invoke-direct {v0}, Lat/stefl/commons/util/collection/SingleLinkedNode;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->headNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    iput-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    .line 103
    new-array p1, p1, [C

    iput-object p1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    invoke-virtual {v0, p1}, Lat/stefl/commons/util/collection/SingleLinkedNode;->setEntry(Ljava/lang/Object;)V

    return-void
.end method

.method private ensureSpace(I)V
    .locals 2

    .line 140
    iget v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    iget-object v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    array-length v1, v1

    if-lt v0, v1, :cond_0

    invoke-direct {p0, p1}, Lat/stefl/commons/io/DividedCharArrayWriter;->getMoreSpace(I)V

    :cond_0
    return-void
.end method

.method private getMoreSpace(I)V
    .locals 2

    .line 145
    iget-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/SingleLinkedNode;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 146
    iget-object p1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    invoke-virtual {p1}, Lat/stefl/commons/util/collection/SingleLinkedNode;->getNext()Lat/stefl/commons/util/collection/SingleLinkedNode;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    .line 147
    invoke-virtual {p1}, Lat/stefl/commons/util/collection/SingleLinkedNode;->getEntry()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [C

    iput-object p1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    goto :goto_0

    .line 149
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    array-length v0, v0

    shl-int/lit8 v0, v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 150
    iget-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    new-instance v1, Lat/stefl/commons/util/collection/SingleLinkedNode;

    invoke-direct {v1}, Lat/stefl/commons/util/collection/SingleLinkedNode;-><init>()V

    invoke-virtual {v0, v1}, Lat/stefl/commons/util/collection/SingleLinkedNode;->append(Lat/stefl/commons/util/collection/SingleLinkedNode;)Lat/stefl/commons/util/collection/SingleLinkedNode;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    .line 151
    new-array p1, p1, [C

    iput-object p1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    invoke-virtual {v0, p1}, Lat/stefl/commons/util/collection/SingleLinkedNode;->setEntry(Ljava/lang/Object;)V

    :goto_0
    const/4 p1, 0x0

    .line 154
    iput p1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    return-void
.end method


# virtual methods
.method public append(C)Ljava/io/Writer;
    .locals 0

    .line 249
    invoke-virtual {p0, p1}, Lat/stefl/commons/io/DividedCharArrayWriter;->write(I)V

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;)Ljava/io/Writer;
    .locals 2

    const/4 v0, 0x0

    .line 255
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/io/DividedCharArrayWriter;->append(Ljava/lang/CharSequence;II)Ljava/io/Writer;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/lang/CharSequence;II)Ljava/io/Writer;
    .locals 3

    if-ltz p2, :cond_2

    if-ltz p3, :cond_2

    if-gt p2, p3, :cond_2

    if-nez p1, :cond_0

    .line 261
    const-string p1, "null"

    :cond_0
    :goto_0
    if-gt p2, p3, :cond_1

    sub-int v0, p3, p2

    add-int/lit8 v0, v0, 0x1

    .line 264
    invoke-direct {p0, v0}, Lat/stefl/commons/io/DividedCharArrayWriter;->ensureSpace(I)V

    .line 265
    iget-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    iget v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    aput-char v2, v0, v1

    .line 266
    iget v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    .line 267
    iget v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return-object p0

    .line 260
    :cond_2
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public bridge synthetic append(C)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 11
    invoke-virtual {p0, p1}, Lat/stefl/commons/io/DividedCharArrayWriter;->append(C)Ljava/io/Writer;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 11
    invoke-virtual {p0, p1}, Lat/stefl/commons/io/DividedCharArrayWriter;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 11
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/io/DividedCharArrayWriter;->append(Ljava/lang/CharSequence;II)Ljava/io/Writer;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .locals 0

    return-void
.end method

.method public flush()V
    .locals 0

    return-void
.end method

.method public getReader()Ljava/io/Reader;
    .locals 2

    .line 136
    new-instance v0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;-><init>(Lat/stefl/commons/io/DividedCharArrayWriter;Lat/stefl/commons/io/DividedCharArrayWriter-IA;)V

    return-object v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 112
    iget v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public reset()V
    .locals 1

    .line 285
    iget-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->headNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    iput-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    .line 286
    invoke-virtual {v0}, Lat/stefl/commons/util/collection/SingleLinkedNode;->getEntry()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [C

    iput-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    const/4 v0, 0x0

    .line 287
    iput v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    .line 288
    iput v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    .line 290
    iget v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->revision:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->revision:I

    return-void
.end method

.method public size()I
    .locals 1

    .line 116
    iget v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    return v0
.end method

.method public toCharArray()[C
    .locals 7

    .line 120
    iget v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    if-nez v0, :cond_0

    sget-object v0, Lat/stefl/commons/util/array/ArrayUtil;->EMPTY_CHAR_ARRAY:[C

    return-object v0

    .line 122
    :cond_0
    new-array v0, v0, [C

    .line 125
    iget-object v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->headNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    invoke-virtual {v1}, Lat/stefl/commons/util/collection/SingleLinkedNode;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [C

    .line 126
    array-length v5, v4

    iget v6, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    sub-int/2addr v6, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-gtz v5, :cond_1

    goto :goto_1

    .line 128
    :cond_1
    invoke-static {v4, v2, v0, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 129
    array-length v4, v4

    add-int/2addr v3, v4

    goto :goto_0

    :cond_2
    :goto_1
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 108
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0}, Lat/stefl/commons/io/DividedCharArrayWriter;->toCharArray()[C

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method public write(Ljava/io/Reader;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 211
    iget v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    .line 214
    :cond_0
    :goto_0
    iget-object v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    iget v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    array-length v3, v1

    sub-int/2addr v3, v2

    invoke-virtual {p1, v1, v2, v3}, Ljava/io/Reader;->read([CII)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    .line 224
    iget p1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    sub-int/2addr p1, v0

    return p1

    .line 218
    :cond_1
    iget v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    add-int/2addr v2, v1

    iput v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    .line 219
    iget v3, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    add-int/2addr v3, v1

    iput v3, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    .line 221
    iget-object v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    array-length v3, v1

    if-lt v2, v3, :cond_0

    array-length v1, v1

    invoke-direct {p0, v1}, Lat/stefl/commons/io/DividedCharArrayWriter;->getMoreSpace(I)V

    goto :goto_0
.end method

.method public write(Ljava/io/Reader;I)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 228
    iget v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    .line 231
    :goto_0
    iget-object v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    array-length v1, v1

    iget v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    sub-int/2addr v1, v2

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 232
    iget-object v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    iget v3, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    invoke-virtual {p1, v2, v3, v1}, Ljava/io/Reader;->read([CII)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    goto :goto_1

    :cond_0
    sub-int/2addr p2, v1

    .line 236
    iget v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    add-int/2addr v2, v1

    iput v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    .line 237
    iget v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    add-int/2addr v2, v1

    iput v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    if-lez p2, :cond_1

    .line 244
    :goto_1
    iget p1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    sub-int/2addr p1, v0

    return p1

    .line 241
    :cond_1
    iget-object v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    array-length v1, v1

    invoke-direct {p0, v1}, Lat/stefl/commons/io/DividedCharArrayWriter;->ensureSpace(I)V

    goto :goto_0
.end method

.method public write(I)V
    .locals 3

    const/4 v0, 0x1

    .line 159
    invoke-direct {p0, v0}, Lat/stefl/commons/io/DividedCharArrayWriter;->ensureSpace(I)V

    .line 160
    iget-object v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    iget v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    int-to-char p1, p1

    aput-char p1, v1, v2

    add-int/2addr v2, v0

    .line 161
    iput v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    .line 162
    iget p1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    add-int/2addr p1, v0

    iput p1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    return-void
.end method

.method public write(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 190
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/io/DividedCharArrayWriter;->write(Ljava/lang/String;II)V

    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .locals 4

    .line 195
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-ltz p2, :cond_1

    if-ltz p3, :cond_1

    .line 196
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, p2

    if-gt p3, v0, :cond_1

    :goto_0
    if-lez p3, :cond_0

    .line 199
    invoke-direct {p0, p3}, Lat/stefl/commons/io/DividedCharArrayWriter;->ensureSpace(I)V

    .line 200
    iget-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    array-length v0, v0

    iget v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    sub-int/2addr v0, v1

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    add-int v1, p2, v0

    .line 201
    iget-object v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    iget v3, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    invoke-virtual {p1, p2, v1, v2, v3}, Ljava/lang/String;->getChars(II[CI)V

    sub-int/2addr p3, v0

    .line 205
    iget p2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    add-int/2addr p2, v0

    iput p2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    .line 206
    iget p2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    add-int/2addr p2, v0

    iput p2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    move p2, v1

    goto :goto_0

    :cond_0
    return-void

    .line 196
    :cond_1
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public write([C)V
    .locals 2

    const/4 v0, 0x0

    .line 167
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/io/DividedCharArrayWriter;->write([CII)V

    return-void
.end method

.method public write([CII)V
    .locals 3

    .line 172
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-ltz p2, :cond_1

    if-ltz p3, :cond_1

    .line 173
    array-length v0, p1

    sub-int/2addr v0, p2

    if-gt p3, v0, :cond_1

    .line 175
    iget v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    add-int/2addr v0, p3

    iput v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->size:I

    :goto_0
    if-lez p3, :cond_0

    .line 178
    invoke-direct {p0, p3}, Lat/stefl/commons/io/DividedCharArrayWriter;->ensureSpace(I)V

    .line 179
    iget-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    array-length v0, v0

    iget v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    sub-int/2addr v0, v1

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 180
    iget-object v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    iget v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    invoke-static {p1, p2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    .line 184
    iget v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    add-int/2addr v1, v0

    iput v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    goto :goto_0

    :cond_0
    return-void

    .line 173
    :cond_1
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public writeTo(Ljava/io/Writer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 274
    iget-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->headNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/SingleLinkedNode;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [C

    .line 275
    iget-object v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentBuffer:[C

    if-ne v1, v2, :cond_0

    const/4 v0, 0x0

    .line 276
    iget v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter;->currentIndex:I

    invoke-virtual {p1, v2, v0, v1}, Ljava/io/Writer;->write([CII)V

    return-void

    .line 279
    :cond_0
    invoke-virtual {p1, v1}, Ljava/io/Writer;->write([C)V

    goto :goto_0

    :cond_1
    return-void
.end method
