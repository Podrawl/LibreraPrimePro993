.class public Lat/stefl/commons/io/CloseableWriter;
.super Lat/stefl/commons/io/FilterWriter;
.source "CloseableWriter.java"


# instance fields
.field private closed:Z


# direct methods
.method public constructor <init>(Ljava/io/Writer;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lat/stefl/commons/io/FilterWriter;-><init>(Ljava/io/Writer;)V

    return-void
.end method


# virtual methods
.method public append(C)Ljava/io/Writer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableWriter;->closed:Z

    if-nez v0, :cond_0

    .line 39
    iget-object v0, p0, Lat/stefl/commons/io/CloseableWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    move-result-object p1

    return-object p1

    .line 38
    :cond_0
    new-instance p1, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {p1}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw p1
.end method

.method public append(Ljava/lang/CharSequence;)Ljava/io/Writer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableWriter;->closed:Z

    if-nez v0, :cond_0

    .line 45
    iget-object v0, p0, Lat/stefl/commons/io/CloseableWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    move-result-object p1

    return-object p1

    .line 44
    :cond_0
    new-instance p1, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {p1}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw p1
.end method

.method public append(Ljava/lang/CharSequence;II)Ljava/io/Writer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableWriter;->closed:Z

    if-nez v0, :cond_0

    .line 52
    iget-object v0, p0, Lat/stefl/commons/io/CloseableWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;II)Ljava/io/Writer;

    move-result-object p1

    return-object p1

    .line 51
    :cond_0
    new-instance p1, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {p1}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw p1
.end method

.method public bridge synthetic append(C)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 6
    invoke-virtual {p0, p1}, Lat/stefl/commons/io/CloseableWriter;->append(C)Ljava/io/Writer;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 6
    invoke-virtual {p0, p1}, Lat/stefl/commons/io/CloseableWriter;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 6
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/io/CloseableWriter;->append(Ljava/lang/CharSequence;II)Ljava/io/Writer;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableWriter;->closed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 64
    iput-boolean v0, p0, Lat/stefl/commons/io/CloseableWriter;->closed:Z

    .line 65
    iget-object v0, p0, Lat/stefl/commons/io/CloseableWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableWriter;->closed:Z

    if-nez v0, :cond_0

    .line 58
    iget-object v0, p0, Lat/stefl/commons/io/CloseableWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V

    return-void

    .line 57
    :cond_0
    new-instance v0, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {v0}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw v0
.end method

.method public isClosed()Z
    .locals 1

    .line 15
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableWriter;->closed:Z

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
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableWriter;->closed:Z

    if-nez v0, :cond_0

    .line 21
    iget-object v0, p0, Lat/stefl/commons/io/CloseableWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(I)V

    return-void

    .line 20
    :cond_0
    new-instance p1, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {p1}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw p1
.end method

.method public write(Ljava/lang/String;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableWriter;->closed:Z

    if-nez v0, :cond_0

    .line 33
    iget-object v0, p0, Lat/stefl/commons/io/CloseableWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->write(Ljava/lang/String;II)V

    return-void

    .line 32
    :cond_0
    new-instance p1, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {p1}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw p1
.end method

.method public write([CII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    iget-boolean v0, p0, Lat/stefl/commons/io/CloseableWriter;->closed:Z

    if-nez v0, :cond_0

    .line 27
    iget-object v0, p0, Lat/stefl/commons/io/CloseableWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->write([CII)V

    return-void

    .line 26
    :cond_0
    new-instance p1, Lat/stefl/commons/io/StreamClosedException;

    invoke-direct {p1}, Lat/stefl/commons/io/StreamClosedException;-><init>()V

    throw p1
.end method
