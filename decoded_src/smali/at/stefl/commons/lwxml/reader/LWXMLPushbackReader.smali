.class public Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;
.super Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;
.source "LWXMLPushbackReader.java"


# instance fields
.field private countingReader:Lat/stefl/commons/io/CountingReader;

.field private currentEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

.field private currentValue:Ljava/lang/String;

.field private eventNumberDifference:J

.field private eventStack:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lat/stefl/commons/lwxml/LWXMLEvent;",
            ">;"
        }
    .end annotation
.end field

.field private streamReading:Z

.field private valueReader:Ljava/io/Reader;

.field private valueStack:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 20
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->eventStack:Ljava/util/LinkedList;

    .line 21
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->valueStack:Ljava/util/LinkedList;

    return-void
.end method

.method private unreadEventImpl(Lat/stefl/commons/lwxml/LWXMLEvent;Ljava/lang/String;)V
    .locals 2

    .line 106
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->eventStack:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    .line 107
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->valueStack:Ljava/util/LinkedList;

    invoke-virtual {p1, p2}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    .line 109
    :cond_0
    iget-wide p1, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->eventNumberDifference:J

    const-wide/16 v0, 0x1

    sub-long/2addr p1, v0

    iput-wide p1, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->eventNumberDifference:J

    return-void
.end method


# virtual methods
.method public getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1

    .line 37
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->currentEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0
.end method

.method public getCurrentEventNumber()J
    .locals 4

    .line 42
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->getCurrentEventNumber()J

    move-result-wide v0

    iget-wide v2, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->eventNumberDifference:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public read()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->valueReader:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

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

    .line 144
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->valueReader:Ljava/io/Reader;

    invoke-virtual {v0, p1}, Ljava/io/Reader;->read(Ljava/nio/CharBuffer;)I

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

    .line 134
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->valueReader:Ljava/io/Reader;

    invoke-virtual {v0, p1}, Ljava/io/Reader;->read([C)I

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

    .line 139
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->valueReader:Ljava/io/Reader;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Reader;->read([CII)I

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

    .line 47
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->eventStack:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->streamReading:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 50
    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->currentValue:Ljava/lang/String;

    .line 51
    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->countingReader:Lat/stefl/commons/io/CountingReader;

    .line 53
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 54
    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->currentEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eqz v1, :cond_2

    invoke-virtual {v1, v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->isFollowingEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    new-instance v1, Lat/stefl/commons/lwxml/LWXMLIllegalFollowerException;

    iget-object v2, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->currentEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-direct {v1, v2, v0}, Lat/stefl/commons/lwxml/LWXMLIllegalFollowerException;-><init>(Lat/stefl/commons/lwxml/LWXMLEvent;Lat/stefl/commons/lwxml/LWXMLEvent;)V

    throw v1

    .line 57
    :cond_2
    :goto_1
    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->currentEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 58
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->valueReader:Ljava/io/Reader;

    goto :goto_3

    .line 60
    :cond_3
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->eventStack:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/lwxml/LWXMLEvent;

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->currentEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 62
    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 63
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->valueStack:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->currentValue:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 66
    new-instance v0, Ljava/io/StringReader;

    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->currentValue:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->valueReader:Ljava/io/Reader;

    .line 67
    new-instance v0, Lat/stefl/commons/io/CountingReader;

    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->valueReader:Ljava/io/Reader;

    invoke-direct {v0, v1}, Lat/stefl/commons/io/CountingReader;-><init>(Ljava/io/Reader;)V

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->countingReader:Lat/stefl/commons/io/CountingReader;

    .line 68
    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->valueReader:Ljava/io/Reader;

    goto :goto_2

    .line 70
    :cond_4
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->valueReader:Ljava/io/Reader;

    .line 71
    iput-boolean v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->streamReading:Z

    goto :goto_2

    .line 74
    :cond_5
    sget-object v0, Lat/stefl/commons/io/ClosedReader;->CLOSED_READER:Lat/stefl/commons/io/ClosedReader;

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->valueReader:Ljava/io/Reader;

    .line 77
    :goto_2
    iget-wide v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->eventNumberDifference:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->eventNumberDifference:J

    .line 80
    :goto_3
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->currentEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0
.end method

.method public readValue()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 121
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->streamReading:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 123
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->currentEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-static {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue(Lat/stefl/commons/lwxml/LWXMLEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    return-object v0

    .line 124
    :cond_1
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->currentValue:Ljava/lang/String;

    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->countingReader:Lat/stefl/commons/io/CountingReader;

    invoke-virtual {v1}, Lat/stefl/commons/io/CountingReader;->count()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public skip(J)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 149
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->valueReader:Ljava/io/Reader;

    invoke-virtual {v0, p1, p2}, Ljava/io/Reader;->skip(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public touchEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 115
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->unreadEvent()V

    return-object v0
.end method

.method public unreadEvent()V
    .locals 2

    .line 84
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->currentEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->unreadEventImpl(Lat/stefl/commons/lwxml/LWXMLEvent;Ljava/lang/String;)V

    return-void
.end method

.method public unreadEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V
    .locals 1

    const/4 v0, 0x0

    .line 88
    invoke-virtual {p0, p1, v0}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->unreadEvent(Lat/stefl/commons/lwxml/LWXMLEvent;Ljava/lang/String;)V

    return-void
.end method

.method public unreadEvent(Lat/stefl/commons/lwxml/LWXMLEvent;Ljava/lang/String;)V
    .locals 1

    .line 96
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "value necessary"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 98
    :cond_1
    :goto_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->eventStack:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->eventStack:Ljava/util/LinkedList;

    .line 99
    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p1, v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->isFollowingEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    new-instance p2, Lat/stefl/commons/lwxml/LWXMLIllegalFollowerException;

    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->eventStack:Ljava/util/LinkedList;

    .line 100
    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-direct {p2, v0, p1}, Lat/stefl/commons/lwxml/LWXMLIllegalFollowerException;-><init>(Lat/stefl/commons/lwxml/LWXMLEvent;Lat/stefl/commons/lwxml/LWXMLEvent;)V

    throw p2

    .line 102
    :cond_3
    :goto_1
    invoke-direct {p0, p1, p2}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->unreadEventImpl(Lat/stefl/commons/lwxml/LWXMLEvent;Ljava/lang/String;)V

    return-void
.end method

.method public unreadEvent(Ljava/lang/String;)V
    .locals 1

    .line 92
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->currentEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p0, v0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->unreadEvent(Lat/stefl/commons/lwxml/LWXMLEvent;Ljava/lang/String;)V

    return-void
.end method
