.class public Lat/stefl/commons/io/CloseableReader;
.super Lat/stefl/commons/io/FilterReader;
.source "CloseableReader.java"


# instance fields
.field private closed:Z


# direct methods
.method public constructor <init>(Ljava/io/Reader;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Lat/stefl/commons/io/FilterReader;-><init>(Ljava/io/Reader;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    const/4 v0, 0x1

    .line 69
    iput-boolean v0, p0, Lat/stefl/commons/io/CloseableReader;->closed:Z

    return-void
.end method

.method public isClosed()Z
    .locals 1

    .line 16
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableReader;->closed:Z

    return v0
.end method

.method public mark(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableReader;->closed:Z

    if-nez v0, :cond_0

    .line 58
    iget-object v0, p0, Lat/stefl/commons/io/CloseableReader;->in:Ljava/io/Reader;

    invoke-virtual {v0, p1}, Ljava/io/Reader;->mark(I)V

    return-void

    .line 57
    :cond_0
    new-instance p1, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {p1}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw p1
.end method

.method public read()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableReader;->closed:Z

    if-nez v0, :cond_0

    .line 22
    iget-object v0, p0, Lat/stefl/commons/io/CloseableReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    return v0

    .line 21
    :cond_0
    new-instance v0, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {v0}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw v0
.end method

.method public read(Ljava/nio/CharBuffer;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableReader;->closed:Z

    if-nez v0, :cond_0

    .line 34
    iget-object v0, p0, Lat/stefl/commons/io/CloseableReader;->in:Ljava/io/Reader;

    invoke-virtual {v0, p1}, Ljava/io/Reader;->read(Ljava/nio/CharBuffer;)I

    move-result p1

    return p1

    .line 33
    :cond_0
    new-instance p1, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {p1}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw p1
.end method

.method public read([C)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableReader;->closed:Z

    if-nez v0, :cond_0

    .line 28
    iget-object v0, p0, Lat/stefl/commons/io/CloseableReader;->in:Ljava/io/Reader;

    invoke-virtual {v0, p1}, Ljava/io/Reader;->read([C)I

    move-result p1

    return p1

    .line 27
    :cond_0
    new-instance p1, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {p1}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw p1
.end method

.method public read([CII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableReader;->closed:Z

    if-nez v0, :cond_0

    .line 40
    iget-object v0, p0, Lat/stefl/commons/io/CloseableReader;->in:Ljava/io/Reader;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Reader;->read([CII)I

    move-result p1

    return p1

    .line 39
    :cond_0
    new-instance p1, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {p1}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw p1
.end method

.method public ready()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableReader;->closed:Z

    if-nez v0, :cond_0

    .line 46
    iget-object v0, p0, Lat/stefl/commons/io/CloseableReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->ready()Z

    move-result v0

    return v0

    .line 45
    :cond_0
    new-instance v0, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {v0}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw v0
.end method

.method public reset()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableReader;->closed:Z

    if-nez v0, :cond_0

    .line 52
    iget-object v0, p0, Lat/stefl/commons/io/CloseableReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->reset()V

    return-void

    .line 51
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

    .line 63
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableReader;->closed:Z

    if-nez v0, :cond_0

    .line 64
    iget-object v0, p0, Lat/stefl/commons/io/CloseableReader;->in:Ljava/io/Reader;

    invoke-virtual {v0, p1, p2}, Ljava/io/Reader;->skip(J)J

    move-result-wide p1

    return-wide p1

    .line 63
    :cond_0
    new-instance p1, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {p1}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw p1
.end method
