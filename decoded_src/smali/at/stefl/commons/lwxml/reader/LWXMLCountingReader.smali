.class public Lat/stefl/commons/lwxml/reader/LWXMLCountingReader;
.super Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;
.source "LWXMLCountingReader.java"


# instance fields
.field private final counts:[I


# direct methods
.method public constructor <init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 10
    invoke-static {}, Lat/stefl/commons/lwxml/LWXMLEvent;->values()[Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object p1

    array-length p1, p1

    new-array p1, p1, [I

    iput-object p1, p0, Lat/stefl/commons/lwxml/reader/LWXMLCountingReader;->counts:[I

    return-void
.end method


# virtual methods
.method public getCount(Lat/stefl/commons/lwxml/LWXMLEvent;)I
    .locals 1

    .line 17
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLCountingReader;->counts:[I

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result p1

    aget p1, v0, p1

    return p1
.end method

.method public read()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLCountingReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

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

    .line 44
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLCountingReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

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

    .line 34
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLCountingReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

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

    .line 39
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLCountingReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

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

    .line 22
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLCountingReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 23
    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLCountingReader;->counts:[I

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v2

    aget v3, v1, v2

    add-int/lit8 v3, v3, 0x1

    aput v3, v1, v2

    return-object v0
.end method
