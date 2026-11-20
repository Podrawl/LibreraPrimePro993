.class public Lat/stefl/commons/io/FullyInputStream;
.super Lat/stefl/commons/io/DelegationInputStream;
.source "FullyInputStream.java"


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 0

    .line 9
    invoke-direct {p0, p1}, Lat/stefl/commons/io/DelegationInputStream;-><init>(Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method public read()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 14
    iget-object v0, p0, Lat/stefl/commons/io/FullyInputStream;->in:Ljava/io/InputStream;

    invoke-static {v0}, Lat/stefl/commons/io/ByteStreamUtil;->readFully(Ljava/io/InputStream;)B

    move-result v0

    return v0
.end method

.method public read([B)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    iget-object v0, p0, Lat/stefl/commons/io/FullyInputStream;->in:Ljava/io/InputStream;

    invoke-static {v0, p1}, Lat/stefl/commons/io/ByteStreamUtil;->readFully(Ljava/io/InputStream;[B)I

    move-result p1

    return p1
.end method

.method public read([BII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lat/stefl/commons/io/FullyInputStream;->in:Ljava/io/InputStream;

    invoke-static {v0, p1, p2, p3}, Lat/stefl/commons/io/ByteStreamUtil;->readFully(Ljava/io/InputStream;[BII)I

    move-result p1

    return p1
.end method
