.class public Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;
.super Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;
.source "LWXMLTeeReader.java"


# instance fields
.field private final tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;


# direct methods
.method public constructor <init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 15
    iput-object p2, p0, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    return-void
.end method


# virtual methods
.method public read()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->read()I

    move-result v0

    .line 45
    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v1, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(I)V

    .line 46
    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

    return v0
.end method

.method public read([C)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->read([C)I

    move-result v0

    .line 53
    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write([CII)V

    .line 54
    iget-object p1, p0, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

    return v0
.end method

.method public read([CII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->read([CII)I

    move-result p3

    .line 61
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write([CII)V

    .line 62
    iget-object p1, p0, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

    return p3
.end method

.method public readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 22
    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eq v0, v1, :cond_0

    .line 23
    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v1, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 24
    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

    :cond_0
    return-object v0
.end method

.method public readValue()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 35
    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v1, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    .line 36
    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;->tee:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

    :cond_0
    return-object v0
.end method
