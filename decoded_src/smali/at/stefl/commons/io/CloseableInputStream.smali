.class public Lat/stefl/commons/io/CloseableInputStream;
.super Lat/stefl/commons/io/FilterInputStream;
.source "CloseableInputStream.java"


# instance fields
.field private closed:Z


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lat/stefl/commons/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method public available()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableInputStream;->closed:Z

    if-nez v0, :cond_0

    .line 39
    iget-object v0, p0, Lat/stefl/commons/io/CloseableInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    return v0

    .line 38
    :cond_0
    new-instance v0, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {v0}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw v0
.end method

.method public close()V
    .locals 1

    const/4 v0, 0x1

    .line 62
    iput-boolean v0, p0, Lat/stefl/commons/io/CloseableInputStream;->closed:Z

    return-void
.end method

.method public isClosed()Z
    .locals 1

    .line 15
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableInputStream;->closed:Z

    return v0
.end method

.method public declared-synchronized mark(I)V
    .locals 1

    monitor-enter p0

    .line 50
    :try_start_0
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableInputStream;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    .line 51
    :cond_0
    :try_start_1
    iget-object v0, p0, Lat/stefl/commons/io/CloseableInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1}, Ljava/io/InputStream;->mark(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 52
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public read()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableInputStream;->closed:Z

    if-nez v0, :cond_0

    .line 21
    iget-object v0, p0, Lat/stefl/commons/io/CloseableInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    return v0

    .line 20
    :cond_0
    new-instance v0, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {v0}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw v0
.end method

.method public read([B)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableInputStream;->closed:Z

    if-nez v0, :cond_0

    .line 27
    iget-object v0, p0, Lat/stefl/commons/io/CloseableInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result p1

    return p1

    .line 26
    :cond_0
    new-instance p1, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {p1}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw p1
.end method

.method public read([BII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableInputStream;->closed:Z

    if-nez v0, :cond_0

    .line 33
    iget-object v0, p0, Lat/stefl/commons/io/CloseableInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    return p1

    .line 32
    :cond_0
    new-instance p1, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {p1}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw p1
.end method

.method public reset()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableInputStream;->closed:Z

    if-nez v0, :cond_0

    .line 45
    iget-object v0, p0, Lat/stefl/commons/io/CloseableInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V

    return-void

    .line 44
    :cond_0
    new-instance v0, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {v0}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw v0
.end method

.method public skip(J)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableInputStream;->closed:Z

    if-nez v0, :cond_0

    .line 57
    iget-object v0, p0, Lat/stefl/commons/io/CloseableInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide p1

    return-wide p1

    .line 56
    :cond_0
    new-instance p1, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {p1}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw p1
.end method
