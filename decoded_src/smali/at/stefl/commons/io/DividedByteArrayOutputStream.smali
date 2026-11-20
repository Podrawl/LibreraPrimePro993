.class public Lat/stefl/commons/io/DividedByteArrayOutputStream;
.super Ljava/io/OutputStream;
.source "DividedByteArrayOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;
    }
.end annotation


# static fields
.field private static final DEFAULT_INITIAL_SIZE:I = 0x10


# instance fields
.field private currentBuffer:[B

.field private currentIndex:I

.field private currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/collection/SingleLinkedNode<",
            "[B>;"
        }
    .end annotation
.end field

.field private headNode:Lat/stefl/commons/util/collection/SingleLinkedNode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/collection/SingleLinkedNode<",
            "[B>;"
        }
    .end annotation
.end field

.field private revision:I

.field private size:I


# direct methods
.method static bridge synthetic -$$Nest$fgetheadNode(Lat/stefl/commons/io/DividedByteArrayOutputStream;)Lat/stefl/commons/util/collection/SingleLinkedNode;
    .locals 0

    iget-object p0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->headNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrevision(Lat/stefl/commons/io/DividedByteArrayOutputStream;)I
    .locals 0

    iget p0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->revision:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsize(Lat/stefl/commons/io/DividedByteArrayOutputStream;)I
    .locals 0

    iget p0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->size:I

    return p0
.end method

.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x10

    .line 98
    invoke-direct {p0, v0}, Lat/stefl/commons/io/DividedByteArrayOutputStream;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 101
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 102
    new-instance v0, Lat/stefl/commons/util/collection/SingleLinkedNode;

    invoke-direct {v0}, Lat/stefl/commons/util/collection/SingleLinkedNode;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->headNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    iput-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    .line 103
    new-array p1, p1, [B

    iput-object p1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentBuffer:[B

    invoke-virtual {v0, p1}, Lat/stefl/commons/util/collection/SingleLinkedNode;->setEntry(Ljava/lang/Object;)V

    return-void
.end method

.method private ensureSpace(I)V
    .locals 2

    .line 144
    iget v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentIndex:I

    iget-object v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentBuffer:[B

    array-length v1, v1

    if-lt v0, v1, :cond_0

    invoke-direct {p0, p1}, Lat/stefl/commons/io/DividedByteArrayOutputStream;->getMoreSpace(I)V

    :cond_0
    return-void
.end method

.method private getMoreSpace(I)V
    .locals 2

    .line 149
    iget-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/SingleLinkedNode;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 150
    iget-object p1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    invoke-virtual {p1}, Lat/stefl/commons/util/collection/SingleLinkedNode;->getNext()Lat/stefl/commons/util/collection/SingleLinkedNode;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    .line 151
    invoke-virtual {p1}, Lat/stefl/commons/util/collection/SingleLinkedNode;->getEntry()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentBuffer:[B

    goto :goto_0

    .line 153
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentBuffer:[B

    array-length v0, v0

    shl-int/lit8 v0, v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 154
    iget-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    new-instance v1, Lat/stefl/commons/util/collection/SingleLinkedNode;

    invoke-direct {v1}, Lat/stefl/commons/util/collection/SingleLinkedNode;-><init>()V

    invoke-virtual {v0, v1}, Lat/stefl/commons/util/collection/SingleLinkedNode;->append(Lat/stefl/commons/util/collection/SingleLinkedNode;)Lat/stefl/commons/util/collection/SingleLinkedNode;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    .line 155
    new-array p1, p1, [B

    iput-object p1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentBuffer:[B

    invoke-virtual {v0, p1}, Lat/stefl/commons/util/collection/SingleLinkedNode;->setEntry(Ljava/lang/Object;)V

    :goto_0
    const/4 p1, 0x0

    .line 158
    iput p1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentIndex:I

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0

    return-void
.end method

.method public flush()V
    .locals 0

    return-void
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 2

    .line 140
    new-instance v0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;-><init>(Lat/stefl/commons/io/DividedByteArrayOutputStream;Lat/stefl/commons/io/DividedByteArrayOutputStream-IA;)V

    return-object v0
.end method

.method public reset()V
    .locals 1

    .line 242
    iget-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->headNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    iput-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    .line 243
    invoke-virtual {v0}, Lat/stefl/commons/util/collection/SingleLinkedNode;->getEntry()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentBuffer:[B

    const/4 v0, 0x0

    .line 244
    iput v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentIndex:I

    .line 245
    iput v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->size:I

    .line 247
    iget v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->revision:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->revision:I

    return-void
.end method

.method public size()I
    .locals 1

    .line 120
    iget v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->size:I

    return v0
.end method

.method public toByteArray()[B
    .locals 7

    .line 124
    iget v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->size:I

    if-nez v0, :cond_0

    sget-object v0, Lat/stefl/commons/util/array/ArrayUtil;->EMPTY_BYTE_ARRAY:[B

    return-object v0

    .line 126
    :cond_0
    new-array v0, v0, [B

    .line 129
    iget-object v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->headNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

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

    check-cast v4, [B

    .line 130
    array-length v5, v4

    iget v6, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->size:I

    sub-int/2addr v6, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-gtz v5, :cond_1

    goto :goto_1

    .line 132
    :cond_1
    invoke-static {v4, v2, v0, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 133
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

    invoke-virtual {p0}, Lat/stefl/commons/io/DividedByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V

    return-object v0
.end method

.method public toString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 116
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0}, Lat/stefl/commons/io/DividedByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object v0
.end method

.method public toString(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .locals 2

    .line 112
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0}, Lat/stefl/commons/io/DividedByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method public write(Ljava/io/InputStream;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 193
    iget v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->size:I

    .line 196
    :goto_0
    iget-object v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentBuffer:[B

    iget v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentIndex:I

    array-length v3, v1

    sub-int/2addr v3, v2

    invoke-virtual {p1, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    .line 206
    iget p1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->size:I

    sub-int/2addr p1, v0

    return p1

    .line 200
    :cond_0
    iget v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentIndex:I

    add-int/2addr v2, v1

    iput v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentIndex:I

    .line 201
    iget v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->size:I

    add-int/2addr v2, v1

    iput v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->size:I

    .line 203
    iget-object v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentBuffer:[B

    array-length v1, v1

    invoke-direct {p0, v1}, Lat/stefl/commons/io/DividedByteArrayOutputStream;->ensureSpace(I)V

    goto :goto_0
.end method

.method public write(Ljava/io/InputStream;I)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 211
    iget v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->size:I

    .line 214
    :goto_0
    iget-object v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentBuffer:[B

    array-length v1, v1

    iget v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentIndex:I

    sub-int/2addr v1, v2

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 215
    iget-object v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentBuffer:[B

    iget v3, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentIndex:I

    invoke-virtual {p1, v2, v3, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    goto :goto_1

    :cond_0
    sub-int/2addr p2, v1

    .line 219
    iget v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentIndex:I

    add-int/2addr v2, v1

    iput v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentIndex:I

    .line 220
    iget v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->size:I

    add-int/2addr v2, v1

    iput v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->size:I

    if-lez p2, :cond_1

    .line 227
    :goto_1
    iget p1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->size:I

    sub-int/2addr p1, v0

    return p1

    .line 224
    :cond_1
    iget-object v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentBuffer:[B

    array-length v1, v1

    invoke-direct {p0, v1}, Lat/stefl/commons/io/DividedByteArrayOutputStream;->ensureSpace(I)V

    goto :goto_0
.end method

.method public write(I)V
    .locals 3

    const/4 v0, 0x1

    .line 163
    invoke-direct {p0, v0}, Lat/stefl/commons/io/DividedByteArrayOutputStream;->ensureSpace(I)V

    .line 164
    iget-object v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentBuffer:[B

    iget v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentIndex:I

    int-to-byte p1, p1

    aput-byte p1, v1, v2

    add-int/2addr v2, v0

    .line 165
    iput v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentIndex:I

    .line 166
    iget p1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->size:I

    add-int/2addr p1, v0

    iput p1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->size:I

    return-void
.end method

.method public write([B)V
    .locals 2

    const/4 v0, 0x0

    .line 171
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/io/DividedByteArrayOutputStream;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .locals 3

    .line 176
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-ltz p2, :cond_1

    if-ltz p3, :cond_1

    .line 177
    array-length v0, p1

    sub-int/2addr v0, p2

    if-gt p3, v0, :cond_1

    :goto_0
    if-lez p3, :cond_0

    .line 180
    invoke-direct {p0, p3}, Lat/stefl/commons/io/DividedByteArrayOutputStream;->ensureSpace(I)V

    .line 181
    iget-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentBuffer:[B

    array-length v0, v0

    iget v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentIndex:I

    sub-int/2addr v0, v1

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 182
    iget-object v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentBuffer:[B

    iget v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentIndex:I

    invoke-static {p1, p2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    .line 186
    iget v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentIndex:I

    add-int/2addr v1, v0

    iput v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentIndex:I

    .line 187
    iget v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->size:I

    add-int/2addr v1, v0

    iput v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->size:I

    goto :goto_0

    :cond_0
    return-void

    .line 177
    :cond_1
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public writeTo(Ljava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    iget-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->headNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/SingleLinkedNode;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 232
    iget-object v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentBuffer:[B

    if-ne v1, v2, :cond_0

    const/4 v0, 0x0

    .line 233
    iget v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream;->currentIndex:I

    invoke-virtual {p1, v2, v0, v1}, Ljava/io/OutputStream;->write([BII)V

    return-void

    .line 236
    :cond_0
    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write([B)V

    goto :goto_0

    :cond_1
    return-void
.end method
