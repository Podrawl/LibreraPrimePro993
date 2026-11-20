.class Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;
.super Ljava/io/InputStream;
.source "DividedByteArrayOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/commons/io/DividedByteArrayOutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ConcatInputStream"
.end annotation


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

.field private position:I

.field private final revision:I

.field final synthetic this$0:Lat/stefl/commons/io/DividedByteArrayOutputStream;


# direct methods
.method private constructor <init>(Lat/stefl/commons/io/DividedByteArrayOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 26
    iput-object p1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->this$0:Lat/stefl/commons/io/DividedByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 27
    invoke-static {p1}, Lat/stefl/commons/io/DividedByteArrayOutputStream;->-$$Nest$fgetheadNode(Lat/stefl/commons/io/DividedByteArrayOutputStream;)Lat/stefl/commons/util/collection/SingleLinkedNode;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    .line 28
    invoke-virtual {v0}, Lat/stefl/commons/util/collection/SingleLinkedNode;->getEntry()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentBuffer:[B

    .line 29
    invoke-static {p1}, Lat/stefl/commons/io/DividedByteArrayOutputStream;->-$$Nest$fgetrevision(Lat/stefl/commons/io/DividedByteArrayOutputStream;)I

    move-result p1

    iput p1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->revision:I

    return-void
.end method

.method synthetic constructor <init>(Lat/stefl/commons/io/DividedByteArrayOutputStream;Lat/stefl/commons/io/DividedByteArrayOutputStream-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;-><init>(Lat/stefl/commons/io/DividedByteArrayOutputStream;)V

    return-void
.end method

.method private checkRevision()V
    .locals 2

    .line 33
    iget v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->revision:I

    iget-object v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->this$0:Lat/stefl/commons/io/DividedByteArrayOutputStream;

    invoke-static {v1}, Lat/stefl/commons/io/DividedByteArrayOutputStream;->-$$Nest$fgetrevision(Lat/stefl/commons/io/DividedByteArrayOutputStream;)I

    move-result v1

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "stream was reset"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private ensureBuffer()Z
    .locals 2

    .line 38
    iget v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentIndex:I

    iget-object v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentBuffer:[B

    array-length v1, v1

    if-lt v0, v1, :cond_1

    .line 39
    iget-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/SingleLinkedNode;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 40
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/SingleLinkedNode;->getNext()Lat/stefl/commons/util/collection/SingleLinkedNode;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    .line 41
    invoke-virtual {v0}, Lat/stefl/commons/util/collection/SingleLinkedNode;->getEntry()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentBuffer:[B

    .line 42
    iput v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentIndex:I

    :cond_1
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public available()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    invoke-direct {p0}, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->checkRevision()V

    .line 51
    iget-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->this$0:Lat/stefl/commons/io/DividedByteArrayOutputStream;

    invoke-static {v0}, Lat/stefl/commons/io/DividedByteArrayOutputStream;->-$$Nest$fgetsize(Lat/stefl/commons/io/DividedByteArrayOutputStream;)I

    move-result v0

    iget v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->position:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->checkRevision()V

    .line 57
    invoke-direct {p0}, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->ensureBuffer()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 58
    :cond_0
    iget v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->position:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->position:I

    .line 59
    iget-object v0, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentBuffer:[B

    iget v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentIndex:I

    aget-byte v0, v0, v1

    return v0
.end method

.method public read([B)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 64
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->read([BII)I

    move-result p1

    return p1
.end method

.method public read([BII)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    invoke-direct {p0}, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->checkRevision()V

    const/4 v0, 0x0

    :goto_0
    if-lez p3, :cond_1

    .line 73
    invoke-direct {p0}, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->ensureBuffer()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 74
    :cond_0
    iget-object v1, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentBuffer:[B

    array-length v1, v1

    iget v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentIndex:I

    sub-int/2addr v1, v2

    invoke-static {v1, p3}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 75
    iget-object v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentBuffer:[B

    iget v3, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentIndex:I

    invoke-static {v2, v3, p1, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v1

    sub-int/2addr p3, v1

    .line 79
    iget v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentIndex:I

    add-int/2addr v2, v1

    iput v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->currentIndex:I

    add-int/2addr v0, v1

    .line 81
    iget v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->position:I

    add-int/2addr v2, v1

    iput v2, p0, Lat/stefl/commons/io/DividedByteArrayOutputStream$ConcatInputStream;->position:I

    goto :goto_0

    :cond_1
    :goto_1
    if-nez v0, :cond_2

    const/4 p1, -0x1

    return p1

    :cond_2
    return v0
.end method
