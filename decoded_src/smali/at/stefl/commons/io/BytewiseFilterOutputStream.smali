.class public abstract Lat/stefl/commons/io/BytewiseFilterOutputStream;
.super Lat/stefl/commons/io/FilterOutputStream;
.source "BytewiseFilterOutputStream.java"


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 0

    .line 9
    invoke-direct {p0, p1}, Lat/stefl/commons/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    return-void
.end method


# virtual methods
.method public abstract write(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public write([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 17
    array-length v1, p1

    invoke-static {p0, p1, v0, v1}, Lat/stefl/commons/io/ByteStreamUtil;->writeBytewise(Ljava/io/OutputStream;[BII)V

    return-void
.end method

.method public write([BII)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/io/ByteStreamUtil;->writeBytewise(Ljava/io/OutputStream;[BII)V

    return-void
.end method
