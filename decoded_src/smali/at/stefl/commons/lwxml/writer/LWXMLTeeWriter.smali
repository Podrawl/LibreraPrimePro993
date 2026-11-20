.class public Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;
.super Lat/stefl/commons/lwxml/writer/LWXMLFilterWriter;
.source "LWXMLTeeWriter.java"


# instance fields
.field private final autoFlushTee:Z

.field private final tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;


# direct methods
.method public constructor <init>(Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V
    .locals 1

    const/4 v0, 0x0

    .line 16
    invoke-direct {p0, p1, p2, v0}, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;-><init>(Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Z)V

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Z)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLFilterWriter;-><init>(Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V

    .line 22
    iput-object p2, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    .line 23
    iput-boolean p3, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->autoFlushTee:Z

    return-void
.end method


# virtual methods
.method public append(C)Lat/stefl/commons/lwxml/writer/LWXMLWriter;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->append(C)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    .line 78
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->append(C)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    .line 79
    iget-boolean p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

    :cond_0
    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLWriter;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    .line 86
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    .line 87
    iget-boolean p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

    :cond_0
    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLWriter;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    .line 95
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    .line 96
    iget-boolean p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

    :cond_0
    return-object p0
.end method

.method public bridge synthetic append(C)Ljava/io/Writer;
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

    .line 10
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->append(C)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;)Ljava/io/Writer;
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

    .line 10
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;II)Ljava/io/Writer;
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

    .line 10
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    move-result-object p1

    return-object p1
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

    .line 10
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->append(C)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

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

    .line 10
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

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

    .line 10
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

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

    .line 102
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

    .line 103
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

    return-void
.end method

.method public write(Ljava/io/Reader;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    new-instance v1, Lat/stefl/commons/io/TeeReader;

    iget-object v2, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-direct {v1, p1, v2}, Lat/stefl/commons/io/TeeReader;-><init>(Ljava/io/Reader;Ljava/io/Writer;)V

    invoke-virtual {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/io/Reader;)I

    move-result p1

    .line 57
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->autoFlushTee:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

    :cond_0
    return p1
.end method

.method public write(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(I)V

    .line 36
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(I)V

    .line 37
    iget-boolean p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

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

    .line 63
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    .line 64
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    .line 65
    iget-boolean p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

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

    .line 70
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;II)V

    .line 71
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;II)V

    .line 72
    iget-boolean p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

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

    .line 42
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write([C)V

    .line 43
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write([C)V

    .line 44
    iget-boolean p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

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

    .line 49
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write([CII)V

    .line 50
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write([CII)V

    .line 51
    iget-boolean p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

    :cond_0
    return-void
.end method

.method public writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 29
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 30
    iget-boolean p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

    :cond_0
    return-void
.end method
