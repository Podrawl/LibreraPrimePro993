.class public Lat/stefl/commons/io/JoinInputStream;
.super Ljava/io/InputStream;
.source "JoinInputStream.java"


# instance fields
.field private index:I

.field private ins:[Ljava/io/InputStream;


# direct methods
.method public varargs constructor <init>([Ljava/io/InputStream;)V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 13
    array-length v0, p1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/io/InputStream;

    iput-object p1, p0, Lat/stefl/commons/io/JoinInputStream;->ins:[Ljava/io/InputStream;

    return-void
.end method


# virtual methods
.method public available()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    invoke-virtual {p0}, Lat/stefl/commons/io/JoinInputStream;->isStreamAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 84
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/JoinInputStream;->ins:[Ljava/io/InputStream;

    iget v1, p0, Lat/stefl/commons/io/JoinInputStream;->index:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    return v0
.end method

.method public close()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 107
    :goto_0
    iget v1, p0, Lat/stefl/commons/io/JoinInputStream;->index:I

    iget-object v2, p0, Lat/stefl/commons/io/JoinInputStream;->ins:[Ljava/io/InputStream;

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 109
    :try_start_0
    aget-object v1, v2, v1

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 107
    :goto_1
    iget v1, p0, Lat/stefl/commons/io/JoinInputStream;->index:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lat/stefl/commons/io/JoinInputStream;->index:I

    goto :goto_0

    :cond_0
    if-nez v0, :cond_1

    return-void

    .line 116
    :cond_1
    throw v0
.end method

.method public getStreamCount()I
    .locals 1

    .line 21
    iget-object v0, p0, Lat/stefl/commons/io/JoinInputStream;->ins:[Ljava/io/InputStream;

    array-length v0, v0

    return v0
.end method

.method public getStreamIndex()I
    .locals 1

    .line 17
    iget v0, p0, Lat/stefl/commons/io/JoinInputStream;->index:I

    return v0
.end method

.method public isStreamAvailable()Z
    .locals 2

    .line 25
    iget v0, p0, Lat/stefl/commons/io/JoinInputStream;->index:I

    iget-object v1, p0, Lat/stefl/commons/io/JoinInputStream;->ins:[Ljava/io/InputStream;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public declared-synchronized mark(I)V
    .locals 0

    monitor-enter p0

    .line 96
    monitor-exit p0

    return-void
.end method

.method public markSupported()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/io/JoinInputStream;->isStreamAvailable()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 35
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/JoinInputStream;->ins:[Ljava/io/InputStream;

    iget v2, p0, Lat/stefl/commons/io/JoinInputStream;->index:I

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-eq v0, v1, :cond_1

    return v0

    .line 38
    :cond_1
    iget v0, p0, Lat/stefl/commons/io/JoinInputStream;->index:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lat/stefl/commons/io/JoinInputStream;->index:I

    goto :goto_0
.end method

.method public read([B)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/io/JoinInputStream;->isStreamAvailable()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 49
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/JoinInputStream;->ins:[Ljava/io/InputStream;

    iget v2, p0, Lat/stefl/commons/io/JoinInputStream;->index:I

    aget-object v0, v0, v2

    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-eq v0, v1, :cond_1

    return v0

    .line 52
    :cond_1
    iget v0, p0, Lat/stefl/commons/io/JoinInputStream;->index:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lat/stefl/commons/io/JoinInputStream;->index:I

    goto :goto_0
.end method

.method public read([BII)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/io/JoinInputStream;->isStreamAvailable()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 63
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/JoinInputStream;->ins:[Ljava/io/InputStream;

    iget v2, p0, Lat/stefl/commons/io/JoinInputStream;->index:I

    aget-object v0, v0, v2

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-eq v0, v1, :cond_1

    return v0

    .line 66
    :cond_1
    iget v0, p0, Lat/stefl/commons/io/JoinInputStream;->index:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lat/stefl/commons/io/JoinInputStream;->index:I

    goto :goto_0
.end method

.method public declared-synchronized reset()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 101
    monitor-exit p0

    return-void
.end method

.method public skip(J)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    invoke-virtual {p0}, Lat/stefl/commons/io/JoinInputStream;->isStreamAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 p1, 0x0

    return-wide p1

    .line 76
    :cond_0
    invoke-static {p0, p1, p2}, Lat/stefl/commons/io/ByteStreamUtil;->skipBytewise(Ljava/io/InputStream;J)J

    move-result-wide p1

    return-wide p1
.end method
