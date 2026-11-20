.class public Lat/stefl/commons/io/CountingReader;
.super Lat/stefl/commons/io/FilterReader;
.source "CountingReader.java"


# instance fields
.field private count:J


# direct methods
.method public constructor <init>(Ljava/io/Reader;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lat/stefl/commons/io/FilterReader;-><init>(Ljava/io/Reader;)V

    return-void
.end method


# virtual methods
.method public count()J
    .locals 2

    .line 15
    iget-wide v0, p0, Lat/stefl/commons/io/CountingReader;->count:J

    return-wide v0
.end method

.method public read()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lat/stefl/commons/io/CountingReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 21
    iget-wide v1, p0, Lat/stefl/commons/io/CountingReader;->count:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lat/stefl/commons/io/CountingReader;->count:J

    :cond_0
    return v0
.end method

.method public read([C)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    iget-object v0, p0, Lat/stefl/commons/io/CountingReader;->in:Ljava/io/Reader;

    invoke-virtual {v0, p1}, Ljava/io/Reader;->read([C)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 28
    iget-wide v0, p0, Lat/stefl/commons/io/CountingReader;->count:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lat/stefl/commons/io/CountingReader;->count:J

    :cond_0
    return p1
.end method

.method public read([CII)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lat/stefl/commons/io/CountingReader;->in:Ljava/io/Reader;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Reader;->read([CII)I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_0

    .line 35
    iget-wide p2, p0, Lat/stefl/commons/io/CountingReader;->count:J

    int-to-long v0, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lat/stefl/commons/io/CountingReader;->count:J

    :cond_0
    return p1
.end method

.method public skip(J)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    iget-object v0, p0, Lat/stefl/commons/io/CountingReader;->in:Ljava/io/Reader;

    invoke-virtual {v0, p1, p2}, Ljava/io/Reader;->skip(J)J

    move-result-wide p1

    .line 42
    iget-wide v0, p0, Lat/stefl/commons/io/CountingReader;->count:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lat/stefl/commons/io/CountingReader;->count:J

    return-wide p1
.end method
