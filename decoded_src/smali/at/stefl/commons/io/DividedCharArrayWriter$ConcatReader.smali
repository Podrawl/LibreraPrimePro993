.class Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;
.super Ljava/io/Reader;
.source "DividedCharArrayWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/commons/io/DividedCharArrayWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ConcatReader"
.end annotation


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

.field private position:I

.field private final revision:I

.field final synthetic this$0:Lat/stefl/commons/io/DividedCharArrayWriter;


# direct methods
.method private constructor <init>(Lat/stefl/commons/io/DividedCharArrayWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 24
    iput-object p1, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->this$0:Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    .line 25
    invoke-static {p1}, Lat/stefl/commons/io/DividedCharArrayWriter;->-$$Nest$fgetheadNode(Lat/stefl/commons/io/DividedCharArrayWriter;)Lat/stefl/commons/util/collection/SingleLinkedNode;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    .line 26
    invoke-virtual {v0}, Lat/stefl/commons/util/collection/SingleLinkedNode;->getEntry()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [C

    iput-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentBuffer:[C

    .line 27
    invoke-static {p1}, Lat/stefl/commons/io/DividedCharArrayWriter;->-$$Nest$fgetrevision(Lat/stefl/commons/io/DividedCharArrayWriter;)I

    move-result p1

    iput p1, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->revision:I

    return-void
.end method

.method synthetic constructor <init>(Lat/stefl/commons/io/DividedCharArrayWriter;Lat/stefl/commons/io/DividedCharArrayWriter-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;-><init>(Lat/stefl/commons/io/DividedCharArrayWriter;)V

    return-void
.end method

.method private checkRevision()V
    .locals 2

    .line 31
    iget v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->revision:I

    iget-object v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->this$0:Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-static {v1}, Lat/stefl/commons/io/DividedCharArrayWriter;->-$$Nest$fgetrevision(Lat/stefl/commons/io/DividedCharArrayWriter;)I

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

    .line 36
    iget v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentIndex:I

    iget-object v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentBuffer:[C

    array-length v1, v1

    if-lt v0, v1, :cond_1

    .line 37
    iget-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/SingleLinkedNode;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 38
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/SingleLinkedNode;->getNext()Lat/stefl/commons/util/collection/SingleLinkedNode;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    .line 39
    invoke-virtual {v0}, Lat/stefl/commons/util/collection/SingleLinkedNode;->getEntry()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [C

    iput-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentBuffer:[C

    .line 40
    iput v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentIndex:I

    :cond_1
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public close()V
    .locals 0

    return-void
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-direct {p0}, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->checkRevision()V

    .line 55
    invoke-direct {p0}, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->ensureBuffer()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 56
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentBuffer:[C

    iget v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentIndex:I

    aget-char v0, v0, v1

    return v0
.end method

.method public read([C)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 61
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->read([CII)I

    move-result p1

    return p1
.end method

.method public read([CII)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    invoke-direct {p0}, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->checkRevision()V

    const/4 v0, 0x0

    :goto_0
    if-lez p3, :cond_1

    .line 71
    invoke-direct {p0}, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->ensureBuffer()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 72
    :cond_0
    iget-object v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentBuffer:[C

    array-length v1, v1

    iget v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentIndex:I

    sub-int/2addr v1, v2

    invoke-static {v1, p3}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 73
    iget-object v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentBuffer:[C

    iget v3, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentIndex:I

    invoke-static {v2, v3, p1, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v1

    sub-int/2addr p3, v1

    .line 77
    iget v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentIndex:I

    add-int/2addr v2, v1

    iput v2, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->currentIndex:I

    add-int/2addr v0, v1

    goto :goto_0

    :cond_1
    :goto_1
    if-nez v0, :cond_2

    const/4 p1, -0x1

    return p1

    :cond_2
    return v0
.end method

.method public ready()Z
    .locals 2

    .line 48
    invoke-direct {p0}, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->checkRevision()V

    .line 49
    iget v0, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->position:I

    iget-object v1, p0, Lat/stefl/commons/io/DividedCharArrayWriter$ConcatReader;->this$0:Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-static {v1}, Lat/stefl/commons/io/DividedCharArrayWriter;->-$$Nest$fgetsize(Lat/stefl/commons/io/DividedCharArrayWriter;)I

    move-result v1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
