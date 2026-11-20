.class public abstract Lat/stefl/commons/lwxml/reader/LWXMLReader;
.super Ljava/io/Reader;
.source "LWXMLReader.java"


# instance fields
.field private tmpOut:Lat/stefl/commons/io/DividedCharArrayWriter;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    .line 18
    new-instance v0, Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-direct {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLReader;->tmpOut:Lat/stefl/commons/io/DividedCharArrayWriter;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public abstract getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
.end method

.method public abstract getCurrentEventNumber()J
.end method

.method public mark(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    new-instance p1, Ljava/io/IOException;

    const-string v0, "mark/reset not supported"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public markSupported()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public abstract read()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public read(Ljava/nio/CharBuffer;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    invoke-static {p0, p1}, Lat/stefl/commons/io/CharStreamUtil;->readCharwise(Ljava/io/Reader;Ljava/nio/CharBuffer;)I

    move-result p1

    return p1
.end method

.method public read([C)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    invoke-static {p0, p1}, Lat/stefl/commons/io/CharStreamUtil;->readCharwise(Ljava/io/Reader;[C)I

    move-result p1

    return p1
.end method

.method public read([CII)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/io/CharStreamUtil;->readCharwise(Ljava/io/Reader;[CII)I

    move-result p1

    return p1
.end method

.method public abstract readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public readFollowingValue()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    invoke-static {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasFollowingValue(Lat/stefl/commons/lwxml/LWXMLEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 40
    :cond_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 41
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public readValue()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    invoke-static {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue(Lat/stefl/commons/lwxml/LWXMLEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 31
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLReader;->tmpOut:Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-virtual {v0, p0}, Lat/stefl/commons/io/DividedCharArrayWriter;->write(Ljava/io/Reader;)I

    .line 32
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLReader;->tmpOut:Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-virtual {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;->toString()Ljava/lang/String;

    move-result-object v0

    .line 33
    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLReader;->tmpOut:Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-virtual {v1}, Lat/stefl/commons/io/DividedCharArrayWriter;->reset()V

    return-object v0
.end method

.method public ready()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    return v0
.end method

.method public reset()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    new-instance v0, Ljava/io/IOException;

    const-string v1, "mark/reset not supported"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public skip(J)J
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    invoke-static {p0, p1, p2}, Lat/stefl/commons/io/CharStreamUtil;->skipCharwise(Ljava/io/Reader;J)J

    move-result-wide p1

    return-wide p1
.end method
