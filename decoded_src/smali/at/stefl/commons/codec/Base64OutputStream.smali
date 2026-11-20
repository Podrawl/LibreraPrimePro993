.class public Lat/stefl/commons/codec/Base64OutputStream;
.super Ljava/io/OutputStream;
.source "Base64OutputStream.java"


# instance fields
.field private closed:Z

.field private inBuffer:[B

.field private index:I

.field private final out:Ljava/io/Writer;

.field private outBuffer:[C

.field private final settings:Lat/stefl/commons/codec/Base64Settings;


# direct methods
.method public constructor <init>(Ljava/io/Writer;Lat/stefl/commons/codec/Base64Settings;)V
    .locals 1

    .line 20
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    const/4 v0, 0x3

    .line 16
    new-array v0, v0, [B

    iput-object v0, p0, Lat/stefl/commons/codec/Base64OutputStream;->inBuffer:[B

    const/4 v0, 0x4

    .line 17
    new-array v0, v0, [C

    iput-object v0, p0, Lat/stefl/commons/codec/Base64OutputStream;->outBuffer:[C

    .line 21
    iput-object p1, p0, Lat/stefl/commons/codec/Base64OutputStream;->out:Ljava/io/Writer;

    .line 22
    iput-object p2, p0, Lat/stefl/commons/codec/Base64OutputStream;->settings:Lat/stefl/commons/codec/Base64Settings;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    iget-boolean v0, p0, Lat/stefl/commons/codec/Base64OutputStream;->closed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 51
    iput-boolean v0, p0, Lat/stefl/commons/codec/Base64OutputStream;->closed:Z

    .line 53
    iget v0, p0, Lat/stefl/commons/codec/Base64OutputStream;->index:I

    if-lez v0, :cond_1

    .line 54
    iget-object v1, p0, Lat/stefl/commons/codec/Base64OutputStream;->inBuffer:[B

    iget-object v2, p0, Lat/stefl/commons/codec/Base64OutputStream;->outBuffer:[C

    iget-object v3, p0, Lat/stefl/commons/codec/Base64OutputStream;->settings:Lat/stefl/commons/codec/Base64Settings;

    invoke-static {v1, v0, v2, v3}, Lat/stefl/commons/codec/Base64;->encode3Byte([BI[CLat/stefl/commons/codec/Base64Settings;)V

    .line 55
    iget-object v0, p0, Lat/stefl/commons/codec/Base64OutputStream;->out:Ljava/io/Writer;

    iget-object v1, p0, Lat/stefl/commons/codec/Base64OutputStream;->outBuffer:[C

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write([C)V

    .line 56
    iget-object v0, p0, Lat/stefl/commons/codec/Base64OutputStream;->out:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V

    .line 59
    :cond_1
    iget-object v0, p0, Lat/stefl/commons/codec/Base64OutputStream;->out:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    return-void
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lat/stefl/commons/codec/Base64OutputStream;->out:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method public write(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    iget-boolean v0, p0, Lat/stefl/commons/codec/Base64OutputStream;->closed:Z

    if-nez v0, :cond_1

    .line 29
    iget-object v0, p0, Lat/stefl/commons/codec/Base64OutputStream;->inBuffer:[B

    iget v1, p0, Lat/stefl/commons/codec/Base64OutputStream;->index:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lat/stefl/commons/codec/Base64OutputStream;->index:I

    int-to-byte p1, p1

    aput-byte p1, v0, v1

    const/4 p1, 0x3

    if-lt v2, p1, :cond_0

    .line 32
    iget-object p1, p0, Lat/stefl/commons/codec/Base64OutputStream;->outBuffer:[C

    iget-object v1, p0, Lat/stefl/commons/codec/Base64OutputStream;->settings:Lat/stefl/commons/codec/Base64Settings;

    invoke-static {v0, p1, v1}, Lat/stefl/commons/codec/Base64;->encode3Byte([B[CLat/stefl/commons/codec/Base64Settings;)V

    .line 33
    iget-object p1, p0, Lat/stefl/commons/codec/Base64OutputStream;->out:Ljava/io/Writer;

    iget-object v0, p0, Lat/stefl/commons/codec/Base64OutputStream;->outBuffer:[C

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write([C)V

    const/4 p1, 0x0

    .line 34
    iput p1, p0, Lat/stefl/commons/codec/Base64OutputStream;->index:I

    :cond_0
    return-void

    .line 27
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "stream is already closed"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public write([BII)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    invoke-super {p0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method
