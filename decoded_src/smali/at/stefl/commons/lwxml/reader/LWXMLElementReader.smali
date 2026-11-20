.class public Lat/stefl/commons/lwxml/reader/LWXMLElementReader;
.super Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;
.source "LWXMLElementReader.java"


# instance fields
.field private closed:Z

.field private depth:I

.field private first:Z


# direct methods
.method public constructor <init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    const/4 p1, 0x1

    .line 12
    iput-boolean p1, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->first:Z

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

    .line 87
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->closed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 88
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->closed:Z

    .line 89
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->close()V

    return-void
.end method

.method public getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1

    .line 21
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->closed:Z

    if-eqz v0, :cond_0

    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 22
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    return-object v0
.end method

.method public read()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->closed:Z

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 58
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->read()I

    move-result v0

    return v0
.end method

.method public read(Ljava/nio/CharBuffer;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->closed:Z

    if-eqz v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 76
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->read(Ljava/nio/CharBuffer;)I

    move-result p1

    return p1
.end method

.method public read([C)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->closed:Z

    if-eqz v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 64
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->read([C)I

    move-result p1

    return p1
.end method

.method public read([CII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->closed:Z

    if-eqz v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 70
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->read([CII)I

    move-result p1

    return p1
.end method

.method public readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->closed:Z

    if-eqz v0, :cond_0

    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 29
    :cond_0
    iget v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->depth:I

    const/4 v1, 0x1

    if-gez v0, :cond_1

    .line 30
    iput-boolean v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->closed:Z

    .line 31
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 34
    :cond_1
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 36
    sget-object v2, Lat/stefl/commons/lwxml/reader/LWXMLElementReader$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v3

    aget v2, v2, v3

    if-eq v2, v1, :cond_4

    const/4 v3, 0x2

    if-eq v2, v3, :cond_3

    const/4 v3, 0x3

    if-eq v2, v3, :cond_3

    const/4 v3, 0x4

    if-eq v2, v3, :cond_2

    goto :goto_0

    .line 45
    :cond_2
    iput-boolean v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->closed:Z

    .line 46
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 42
    :cond_3
    iget v2, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->depth:I

    sub-int/2addr v2, v1

    iput v2, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->depth:I

    goto :goto_0

    .line 38
    :cond_4
    iget-boolean v2, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->first:Z

    if-nez v2, :cond_5

    iget v2, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->depth:I

    add-int/2addr v2, v1

    iput v2, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->depth:I

    :cond_5
    :goto_0
    const/4 v1, 0x0

    .line 51
    iput-boolean v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->first:Z

    return-object v0
.end method

.method public skip(J)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->closed:Z

    if-eqz v0, :cond_0

    const-wide/16 p1, 0x0

    return-wide p1

    .line 82
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0, p1, p2}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->skip(J)J

    move-result-wide p1

    return-wide p1
.end method
