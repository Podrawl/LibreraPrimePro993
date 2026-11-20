.class public Lat/stefl/commons/io/CloseableOutputStream;
.super Lat/stefl/commons/io/FilterOutputStream;
.source "CloseableOutputStream.java"


# instance fields
.field private closed:Z


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lat/stefl/commons/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableOutputStream;->closed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 45
    iput-boolean v0, p0, Lat/stefl/commons/io/CloseableOutputStream;->closed:Z

    .line 46
    iget-object v0, p0, Lat/stefl/commons/io/CloseableOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableOutputStream;->closed:Z

    if-nez v0, :cond_0

    .line 39
    iget-object v0, p0, Lat/stefl/commons/io/CloseableOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void

    .line 38
    :cond_0
    new-instance v0, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {v0}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw v0
.end method

.method public isClosed()Z
    .locals 1

    .line 15
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableOutputStream;->closed:Z

    return v0
.end method

.method public write(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableOutputStream;->closed:Z

    if-nez v0, :cond_0

    .line 21
    iget-object v0, p0, Lat/stefl/commons/io/CloseableOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void

    .line 20
    :cond_0
    new-instance p1, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {p1}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw p1
.end method

.method public write([B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableOutputStream;->closed:Z

    if-nez v0, :cond_0

    .line 27
    iget-object v0, p0, Lat/stefl/commons/io/CloseableOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    return-void

    .line 26
    :cond_0
    new-instance p1, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {p1}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw p1
.end method

.method public write([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableOutputStream;->closed:Z

    if-nez v0, :cond_0

    .line 33
    iget-object v0, p0, Lat/stefl/commons/io/CloseableOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    return-void

    .line 32
    :cond_0
    new-instance p1, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {p1}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw p1
.end method
