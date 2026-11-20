.class public Lcom/artifex/mupdf/fitz/Buffer;
.super Ljava/lang/Object;
.source "Buffer.java"


# instance fields
.field private pointer:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 32
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 50
    invoke-direct {p0, v0}, Lcom/artifex/mupdf/fitz/Buffer;->newNativeBuffer(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/artifex/mupdf/fitz/Buffer;->pointer:J

    return-void
.end method

.method public constructor <init>(I)V
    .locals 2

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    invoke-direct {p0, p1}, Lcom/artifex/mupdf/fitz/Buffer;->newNativeBuffer(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/artifex/mupdf/fitz/Buffer;->pointer:J

    return-void
.end method

.method protected constructor <init>(J)V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/Buffer;->pointer:J

    return-void
.end method

.method private native newNativeBuffer(I)J
.end method


# virtual methods
.method public destroy()V
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Buffer;->finalize()V

    return-void
.end method

.method protected native finalize()V
.end method

.method public native getLength()I
.end method

.method public native readByte(I)I
.end method

.method public native readBytes(I[B)I
.end method

.method public native readBytesInto(I[BII)I
.end method

.method public readIntoStream(Ljava/io/OutputStream;)V
    .locals 2

    .line 87
    :try_start_0
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Buffer;->getLength()I

    move-result v0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 88
    invoke-virtual {p0, v1, v0}, Lcom/artifex/mupdf/fitz/Buffer;->readBytes(I[B)I

    .line 89
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 91
    :catch_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "unable to write all bytes from buffer into stream"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public native save(Ljava/lang/String;)V
.end method

.method public slice()Lcom/artifex/mupdf/fitz/Buffer;
    .locals 2

    const/4 v0, 0x0

    .line 79
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Buffer;->getLength()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/artifex/mupdf/fitz/Buffer;->slice(II)Lcom/artifex/mupdf/fitz/Buffer;

    move-result-object v0

    return-object v0
.end method

.method public slice(I)Lcom/artifex/mupdf/fitz/Buffer;
    .locals 1

    .line 74
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Buffer;->getLength()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/artifex/mupdf/fitz/Buffer;->slice(II)Lcom/artifex/mupdf/fitz/Buffer;

    move-result-object p1

    return-object p1
.end method

.method public native slice(II)Lcom/artifex/mupdf/fitz/Buffer;
.end method

.method public native writeBuffer(Lcom/artifex/mupdf/fitz/Buffer;)V
.end method

.method public native writeByte(B)V
.end method

.method public native writeBytes([B)V
.end method

.method public native writeBytesFrom([BII)V
.end method

.method public writeFromStream(Ljava/io/InputStream;)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v0

    :goto_0
    if-nez v2, :cond_3

    .line 102
    :try_start_0
    invoke-virtual {p1}, Ljava/io/InputStream;->available()I

    move-result v3

    if-eqz v1, :cond_0

    .line 103
    array-length v4, v1

    if-le v3, v4, :cond_1

    .line 104
    :cond_0
    new-array v1, v3, [B

    .line 105
    :cond_1
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-ltz v3, :cond_2

    .line 107
    invoke-virtual {p0, v1, v0, v3}, Lcom/artifex/mupdf/fitz/Buffer;->writeBytesFrom([BII)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_2
    const/4 v2, 0x1

    goto :goto_0

    .line 112
    :catch_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "unable to read all bytes from stream into buffer"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    return-void
.end method

.method public native writeLine(Ljava/lang/String;)V
.end method

.method public varargs native writeLines([Ljava/lang/String;)V
.end method

.method public native writeRune(I)V
.end method
