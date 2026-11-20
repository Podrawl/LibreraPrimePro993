.class public abstract Lat/stefl/commons/io/CharwiseFilterReader;
.super Lat/stefl/commons/io/FilterReader;
.source "CharwiseFilterReader.java"


# direct methods
.method public constructor <init>(Ljava/io/Reader;)V
    .locals 0

    .line 10
    invoke-direct {p0, p1}, Lat/stefl/commons/io/FilterReader;-><init>(Ljava/io/Reader;)V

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

.method public read(Ljava/nio/CharBuffer;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    invoke-static {p0, p1}, Lat/stefl/commons/io/CharStreamUtil;->readCharwise(Ljava/io/Reader;Ljava/nio/CharBuffer;)I

    move-result p1

    return p1
.end method

.method public read([C)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 18
    array-length v1, p1

    invoke-static {p0, p1, v0, v1}, Lat/stefl/commons/io/CharStreamUtil;->readCharwise(Ljava/io/Reader;[CII)I

    move-result p1

    return p1
.end method

.method public read([CII)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/io/CharStreamUtil;->readCharwise(Ljava/io/Reader;[CII)I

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

    .line 33
    invoke-static {p0, p1, p2}, Lat/stefl/commons/io/CharStreamUtil;->skipCharwise(Ljava/io/Reader;J)J

    move-result-wide p1

    return-wide p1
.end method
