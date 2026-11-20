.class public Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;
.super Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;
.source "LWXMLFlatReader.java"


# instance fields
.field private depth:I

.field private endEmptyElement:Z

.field private lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;


# direct methods
.method public constructor <init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    return-void
.end method


# virtual methods
.method public getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1

    .line 20
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->endEmptyElement:Z

    if-eqz v0, :cond_0

    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_EMPTY_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 21
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0
.end method

.method public read()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->endEmptyElement:Z

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 72
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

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

    .line 89
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->endEmptyElement:Z

    if-eqz v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 90
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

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

    .line 77
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->endEmptyElement:Z

    if-eqz v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 78
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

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

    .line 83
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->endEmptyElement:Z

    if-eqz v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 84
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->read([CII)I

    move-result p1

    return p1
.end method

.method public readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 26
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->endEmptyElement:Z

    const/4 v1, 0x1

    move v2, v1

    .line 33
    :goto_0
    iget-object v3, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v3}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v3

    .line 35
    sget-object v4, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v3}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v5

    aget v4, v4, v5

    packed-switch v4, :pswitch_data_0

    goto :goto_1

    .line 45
    :pswitch_0
    iget v4, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->depth:I

    sub-int/2addr v4, v1

    iput v4, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->depth:I

    if-gez v4, :cond_0

    .line 48
    iput v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->depth:I

    move v2, v0

    goto :goto_1

    .line 37
    :pswitch_1
    iget v4, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->depth:I

    add-int/2addr v4, v1

    iput v4, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->depth:I

    .line 41
    :pswitch_2
    iget v4, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->depth:I

    if-ne v4, v1, :cond_0

    goto :goto_2

    .line 57
    :cond_0
    :goto_1
    iget v4, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->depth:I

    if-gtz v4, :cond_2

    :goto_2
    if-eqz v2, :cond_1

    .line 61
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-ne v3, v0, :cond_1

    .line 62
    iput-boolean v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->endEmptyElement:Z

    .line 63
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_EMPTY_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 66
    :cond_1
    iput-object v3, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v3

    :cond_2
    move v2, v0

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public skip(J)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 95
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->endEmptyElement:Z

    if-eqz v0, :cond_0

    const-wide/16 p1, 0x0

    return-wide p1

    .line 96
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0, p1, p2}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->skip(J)J

    move-result-wide p1

    return-wide p1
.end method
