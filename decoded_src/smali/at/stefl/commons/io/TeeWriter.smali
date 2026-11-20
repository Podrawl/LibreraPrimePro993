.class public Lat/stefl/commons/io/TeeWriter;
.super Lat/stefl/commons/io/FilterWriter;
.source "TeeWriter.java"


# instance fields
.field private final autoFlushTee:Z

.field private final tee:Ljava/io/Writer;


# direct methods
.method public constructor <init>(Ljava/io/Writer;Ljava/io/Writer;)V
    .locals 1

    const/4 v0, 0x0

    .line 12
    invoke-direct {p0, p1, p2, v0}, Lat/stefl/commons/io/TeeWriter;-><init>(Ljava/io/Writer;Ljava/io/Writer;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Writer;Ljava/io/Writer;Z)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lat/stefl/commons/io/FilterWriter;-><init>(Ljava/io/Writer;)V

    .line 18
    iput-object p2, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    .line 19
    iput-boolean p3, p0, Lat/stefl/commons/io/TeeWriter;->autoFlushTee:Z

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

    .line 59
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    .line 60
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    .line 61
    iget-boolean p1, p0, Lat/stefl/commons/io/TeeWriter;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    :cond_0
    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;)Ljava/io/Writer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    .line 68
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    .line 69
    iget-boolean p1, p0, Lat/stefl/commons/io/TeeWriter;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    :cond_0
    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;II)Ljava/io/Writer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;II)Ljava/io/Writer;

    .line 77
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;II)Ljava/io/Writer;

    .line 78
    iget-boolean p1, p0, Lat/stefl/commons/io/TeeWriter;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    :cond_0
    return-object p0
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
    invoke-virtual {p0, p1}, Lat/stefl/commons/io/TeeWriter;->append(C)Ljava/io/Writer;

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
    invoke-virtual {p0, p1}, Lat/stefl/commons/io/TeeWriter;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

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
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/io/TeeWriter;->append(Ljava/lang/CharSequence;II)Ljava/io/Writer;

    move-result-object p1

    return-object p1
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V

    .line 85
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method public write(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(I)V

    .line 25
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(I)V

    .line 26
    iget-boolean p1, p0, Lat/stefl/commons/io/TeeWriter;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    :cond_0
    return-void
.end method

.method public write(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 46
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 47
    iget-boolean p1, p0, Lat/stefl/commons/io/TeeWriter;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    :cond_0
    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->write(Ljava/lang/String;II)V

    .line 53
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->write(Ljava/lang/String;II)V

    .line 54
    iget-boolean p1, p0, Lat/stefl/commons/io/TeeWriter;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    :cond_0
    return-void
.end method

.method public write([C)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write([C)V

    .line 32
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write([C)V

    .line 33
    iget-boolean p1, p0, Lat/stefl/commons/io/TeeWriter;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    :cond_0
    return-void
.end method

.method public write([CII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->write([CII)V

    .line 39
    iget-object v0, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->write([CII)V

    .line 40
    iget-boolean p1, p0, Lat/stefl/commons/io/TeeWriter;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/io/TeeWriter;->tee:Ljava/io/Writer;

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    :cond_0
    return-void
.end method
