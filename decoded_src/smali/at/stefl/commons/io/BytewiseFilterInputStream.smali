.class public abstract Lat/stefl/commons/io/BytewiseFilterInputStream;
.super Lat/stefl/commons/io/FilterInputStream;
.source "BytewiseFilterInputStream.java"


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 0

    .line 9
    invoke-direct {p0, p1}, Lat/stefl/commons/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method public abstract read()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public read([B)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 17
    array-length v1, p1

    invoke-static {p0, p1, v0, v1}, Lat/stefl/commons/io/ByteStreamUtil;->readBytewise(Ljava/io/InputStream;[BII)I

    move-result p1

    return p1
.end method

.method public read([BII)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/io/ByteStreamUtil;->readBytewise(Ljava/io/InputStream;[BII)I

    move-result p1

    return p1
.end method

.method public skip(J)J
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    invoke-static {p0, p1, p2}, Lat/stefl/commons/io/ByteStreamUtil;->skipBytewise(Ljava/io/InputStream;J)J

    move-result-wide p1

    return-wide p1
.end method
