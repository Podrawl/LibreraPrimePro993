.class public Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;
.super Lat/stefl/commons/lwxml/writer/LWXMLWriter;
.source "LWXMLEventListWriter.java"


# instance fields
.field private eventList:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lat/stefl/commons/lwxml/LWXMLEvent;",
            ">;"
        }
    .end annotation
.end field

.field private eventNumber:J

.field private eventWritten:Z

.field private lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

.field private valueList:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private valueWriter:Lat/stefl/commons/io/DividedCharArrayWriter;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;-><init>()V

    .line 20
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->eventList:Ljava/util/LinkedList;

    .line 21
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueList:Ljava/util/LinkedList;

    .line 22
    new-instance v0, Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-direct {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueWriter:Lat/stefl/commons/io/DividedCharArrayWriter;

    return-void
.end method

.method private checkWrite()V
    .locals 2

    .line 89
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eqz v0, :cond_2

    .line 91
    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 93
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->eventWritten:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;

    const-string v1, "value is already written"

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 91
    :cond_1
    new-instance v0, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;

    const-string v1, "current event has no value"

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 89
    :cond_2
    new-instance v0, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;

    const-string v1, "no current event"

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private finishLastEvent()V
    .locals 2

    .line 60
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->eventWritten:Z

    if-eqz v0, :cond_0

    return-void

    .line 62
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-static {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue(Lat/stefl/commons/lwxml/LWXMLEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 63
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueList:Ljava/util/LinkedList;

    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueWriter:Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-virtual {v1}, Lat/stefl/commons/io/DividedCharArrayWriter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 64
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueWriter:Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-virtual {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;->reset()V

    :cond_1
    const/4 v0, 0x1

    .line 67
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->eventWritten:Z

    return-void
.end method


# virtual methods
.method public append(C)Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;
    .locals 1

    .line 129
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->checkWrite()V

    .line 130
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueWriter:Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/io/DividedCharArrayWriter;->append(C)Ljava/io/Writer;

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;
    .locals 1

    .line 136
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->checkWrite()V

    .line 137
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueWriter:Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/io/DividedCharArrayWriter;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;
    .locals 1

    .line 143
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->checkWrite()V

    .line 144
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueWriter:Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/commons/io/DividedCharArrayWriter;->append(Ljava/lang/CharSequence;II)Ljava/io/Writer;

    return-object p0
.end method

.method public bridge synthetic append(C)Lat/stefl/commons/lwxml/writer/LWXMLWriter;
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

    .line 15
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->append(C)Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLWriter;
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

    .line 15
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLWriter;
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

    .line 15
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;

    move-result-object p1

    return-object p1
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

    .line 15
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->append(C)Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;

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

    .line 15
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;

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

    .line 15
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;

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

    .line 15
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->append(C)Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;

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

    .line 15
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;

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

    .line 15
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .locals 0

    .line 184
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->flush()V

    return-void
.end method

.method public flush()V
    .locals 0

    .line 179
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->finishLastEvent()V

    return-void
.end method

.method public getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1

    .line 30
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0
.end method

.method public getCurrentEventNumber()J
    .locals 2

    .line 35
    iget-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->eventNumber:J

    return-wide v0
.end method

.method public getEventCount()I
    .locals 1

    .line 44
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->eventList:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    return v0
.end method

.method public getValueCount()I
    .locals 1

    .line 48
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueList:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    return v0
.end method

.method public isCurrentEventWritten()Z
    .locals 1

    .line 40
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->eventWritten:Z

    return v0
.end method

.method public reset()V
    .locals 1

    .line 169
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->eventList:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 170
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueList:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 171
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueWriter:Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-virtual {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;->reset()V

    const/4 v0, 0x0

    .line 173
    iput-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    const/4 v0, 0x0

    .line 174
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->eventWritten:Z

    return-void
.end method

.method public toEventList()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lat/stefl/commons/lwxml/LWXMLEvent;",
            ">;"
        }
    .end annotation

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->eventList:Ljava/util/LinkedList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public toValueList()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueList:Ljava/util/LinkedList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public write(I)V
    .locals 1

    .line 99
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->checkWrite()V

    .line 100
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueWriter:Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/io/DividedCharArrayWriter;->write(I)V

    return-void
.end method

.method public write(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    :goto_0
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 151
    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-ne v0, v1, :cond_0

    return-void

    .line 153
    :cond_0
    invoke-static {p1, p0}, Lat/stefl/commons/io/CharStreamUtil;->writeStreamBuffered(Ljava/io/Reader;Ljava/io/Writer;)I

    goto :goto_0
.end method

.method public write(Ljava/lang/String;)V
    .locals 1

    .line 117
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->checkWrite()V

    .line 118
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueWriter:Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/io/DividedCharArrayWriter;->write(Ljava/lang/String;)V

    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .locals 1

    .line 123
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->checkWrite()V

    .line 124
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueWriter:Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/commons/io/DividedCharArrayWriter;->write(Ljava/lang/String;II)V

    return-void
.end method

.method public write([C)V
    .locals 1

    .line 105
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->checkWrite()V

    .line 106
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueWriter:Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/io/DividedCharArrayWriter;->write([C)V

    return-void
.end method

.method public write([CII)V
    .locals 1

    .line 111
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->checkWrite()V

    .line 112
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueWriter:Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/commons/io/DividedCharArrayWriter;->write([CII)V

    return-void
.end method

.method public writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V
    .locals 4

    .line 72
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 73
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    const-string v1, ")"

    if-eq p1, v0, :cond_2

    .line 76
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->isFollowingEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "given event ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ") cannot follow last event ("

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 80
    :cond_1
    :goto_0
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->finishLastEvent()V

    .line 81
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->eventList:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 83
    iput-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 84
    iget-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->eventNumber:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->eventNumber:J

    .line 85
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->eventWritten:Z

    return-void

    .line 73
    :cond_2
    new-instance v0, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "cannot write event ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public writeTo(Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 158
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->finishLastEvent()V

    .line 160
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->valueList:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 162
    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventListWriter;->eventList:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 163
    invoke-virtual {p1, v2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 164
    invoke-virtual {v2}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method
