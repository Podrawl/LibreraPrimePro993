.class public Lcom/artifex/mupdf/fitz/FitzInputStream;
.super Ljava/io/InputStream;
.source "FitzInputStream.java"


# instance fields
.field private closed:Z

.field private markpos:J

.field private pointer:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 31
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method private constructor <init>(J)V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 45
    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/FitzInputStream;->pointer:J

    const-wide/16 p1, -0x1

    .line 46
    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/FitzInputStream;->markpos:J

    const/4 p1, 0x0

    .line 47
    iput-boolean p1, p0, Lcom/artifex/mupdf/fitz/FitzInputStream;->closed:Z

    return-void
.end method

.method private native readArray([BII)I
.end method

.method private native readByte()I
.end method


# virtual methods
.method public native available()I
.end method

.method public native close()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public destroy()V
    .locals 0

    .line 41
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/FitzInputStream;->finalize()V

    return-void
.end method

.method protected native finalize()V
.end method

.method public native mark(I)V
.end method

.method public native markSupported()Z
.end method

.method public read()I
    .locals 1

    .line 59
    invoke-direct {p0}, Lcom/artifex/mupdf/fitz/FitzInputStream;->readByte()I

    move-result v0

    return v0
.end method

.method public read([B)I
    .locals 2

    const/4 v0, 0x0

    .line 65
    array-length v1, p1

    invoke-direct {p0, p1, v0, v1}, Lcom/artifex/mupdf/fitz/FitzInputStream;->readArray([BII)I

    move-result p1

    return p1
.end method

.method public read([BII)I
    .locals 0

    .line 62
    invoke-direct {p0, p1, p2, p3}, Lcom/artifex/mupdf/fitz/FitzInputStream;->readArray([BII)I

    move-result p1

    return p1
.end method

.method public native reset()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
