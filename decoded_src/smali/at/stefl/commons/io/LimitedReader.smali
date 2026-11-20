.class public Lat/stefl/commons/io/LimitedReader;
.super Lat/stefl/commons/io/DelegationReader;
.source "LimitedReader.java"


# instance fields
.field private left:J


# direct methods
.method public constructor <init>(Ljava/io/Reader;J)V
    .locals 2

    .line 12
    invoke-direct {p0, p1}, Lat/stefl/commons/io/DelegationReader;-><init>(Ljava/io/Reader;)V

    const-wide/16 v0, 0x0

    cmp-long p1, p2, v0

    if-ltz p1, :cond_0

    .line 15
    iput-wide p2, p0, Lat/stefl/commons/io/LimitedReader;->left:J

    return-void

    .line 14
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "limit < 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public left()J
    .locals 2

    .line 19
    iget-wide v0, p0, Lat/stefl/commons/io/LimitedReader;->left:J

    return-wide v0
.end method

.method public read()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    iget-wide v0, p0, Lat/stefl/commons/io/LimitedReader;->left:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    .line 25
    iput-wide v0, p0, Lat/stefl/commons/io/LimitedReader;->left:J

    .line 26
    iget-object v0, p0, Lat/stefl/commons/io/LimitedReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    return v0
.end method

.method public read(Ljava/nio/CharBuffer;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    iget-wide v0, p0, Lat/stefl/commons/io/LimitedReader;->left:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 45
    :cond_0
    invoke-virtual {p1}, Ljava/nio/CharBuffer;->duplicate()Ljava/nio/CharBuffer;

    move-result-object v0

    .line 46
    invoke-virtual {p1}, Ljava/nio/CharBuffer;->position()I

    move-result v1

    int-to-long v1, v1

    iget-wide v3, p0, Lat/stefl/commons/io/LimitedReader;->left:J

    add-long/2addr v1, v3

    invoke-virtual {p1}, Ljava/nio/CharBuffer;->limit()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    invoke-virtual {p1, v1}, Ljava/nio/CharBuffer;->limit(I)Ljava/nio/Buffer;

    .line 47
    iget-object v1, p0, Lat/stefl/commons/io/LimitedReader;->in:Ljava/io/Reader;

    invoke-virtual {v1, v0}, Ljava/io/Reader;->read(Ljava/nio/CharBuffer;)I

    move-result v0

    .line 48
    invoke-virtual {p1}, Ljava/nio/CharBuffer;->position()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p1, v1}, Ljava/nio/CharBuffer;->position(I)Ljava/nio/Buffer;

    .line 49
    iget-wide v1, p0, Lat/stefl/commons/io/LimitedReader;->left:J

    int-to-long v3, v0

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lat/stefl/commons/io/LimitedReader;->left:J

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

    .line 31
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/io/LimitedReader;->read([CII)I

    move-result p1

    return p1
.end method

.method public read([CII)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    iget-wide v0, p0, Lat/stefl/commons/io/LimitedReader;->left:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 37
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/LimitedReader;->in:Ljava/io/Reader;

    iget-wide v1, p0, Lat/stefl/commons/io/LimitedReader;->left:J

    int-to-long v3, p3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int p3, v1

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Reader;->read([CII)I

    move-result p1

    .line 38
    iget-wide p2, p0, Lat/stefl/commons/io/LimitedReader;->left:J

    int-to-long v0, p1

    sub-long/2addr p2, v0

    iput-wide p2, p0, Lat/stefl/commons/io/LimitedReader;->left:J

    return p1
.end method

.method public ready()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    iget-wide v0, p0, Lat/stefl/commons/io/LimitedReader;->left:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    iget-object v0, p0, Lat/stefl/commons/io/LimitedReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->ready()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
