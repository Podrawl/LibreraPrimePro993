.class public Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;
.super Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;
.source "LWXMLElementDelegationReader.java"


# instance fields
.field private ein:Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

.field private lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;


# direct methods
.method public constructor <init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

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

    .line 71
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->close()V

    .line 73
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->ein:Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    if-eqz v0, :cond_0

    .line 74
    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;->close()V

    const/4 v0, 0x0

    .line 75
    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->ein:Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    :cond_0
    return-void
.end method

.method public getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1

    .line 36
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0
.end method

.method public getElementReader()Lat/stefl/commons/lwxml/reader/LWXMLElementReader;
    .locals 2

    .line 20
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->ein:Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    if-nez v0, :cond_0

    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->ein:Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    .line 21
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->ein:Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    return-object v0
.end method

.method public read()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->ein:Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    if-nez v0, :cond_0

    .line 42
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->read()I

    move-result v0

    return v0

    .line 41
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public read(Ljava/nio/CharBuffer;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->ein:Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    if-nez v0, :cond_0

    .line 60
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->read(Ljava/nio/CharBuffer;)I

    move-result p1

    return p1

    .line 59
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method public read([C)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->ein:Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    if-nez v0, :cond_0

    .line 48
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->read([C)I

    move-result p1

    return p1

    .line 47
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method public read([CII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->ein:Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    if-nez v0, :cond_0

    .line 54
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->read([CII)I

    move-result p1

    return p1

    .line 53
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method public readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->ein:Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    if-eqz v0, :cond_0

    .line 27
    invoke-static {v0}, Lat/stefl/commons/lwxml/LWXMLUtil;->flush(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    const/4 v0, 0x0

    .line 28
    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->ein:Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    .line 31
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0
.end method

.method public skip(J)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->ein:Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    if-nez v0, :cond_0

    .line 66
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0, p1, p2}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->skip(J)J

    move-result-wide p1

    return-wide p1

    .line 65
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method
