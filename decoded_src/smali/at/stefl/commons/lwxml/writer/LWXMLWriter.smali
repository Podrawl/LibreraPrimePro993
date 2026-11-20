.class public abstract Lat/stefl/commons/lwxml/writer/LWXMLWriter;
.super Ljava/io/Writer;
.source "LWXMLWriter.java"


# instance fields
.field protected final streamUtil:Lat/stefl/commons/io/CharStreamUtil;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/io/Writer;-><init>()V

    .line 14
    new-instance v0, Lat/stefl/commons/io/CharStreamUtil;

    invoke-direct {v0}, Lat/stefl/commons/io/CharStreamUtil;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->streamUtil:Lat/stefl/commons/io/CharStreamUtil;

    return-void
.end method

.method private checkEndAttributeList()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 25
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 27
    :cond_0
    sget-object v0, Lat/stefl/commons/lwxml/writer/LWXMLWriter$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v1

    invoke-virtual {v1}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    :goto_0
    return-void

    .line 30
    :cond_1
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_ATTRIBUTE_LIST:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p0, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    return-void
.end method


# virtual methods
.method public append(C)Lat/stefl/commons/lwxml/writer/LWXMLWriter;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 160
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(I)V

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLWriter;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 166
    invoke-static {p0, p1}, Lat/stefl/commons/io/CharStreamUtil;->appendCharwise(Ljava/io/Writer;Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLWriter;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 173
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/io/CharStreamUtil;->appendCharwise(Ljava/io/Writer;Ljava/lang/CharSequence;II)V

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

    .line 12
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->append(C)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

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

    .line 12
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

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

    .line 12
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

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

    .line 12
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->append(C)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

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

    .line 12
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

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

    .line 12
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public flush()V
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

.method public abstract isCurrentEventWritten()Z
.end method

.method public write(Ljava/io/Reader;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 155
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->streamUtil:Lat/stefl/commons/io/CharStreamUtil;

    invoke-virtual {v0, p1, p0}, Lat/stefl/commons/io/CharStreamUtil;->writeStream(Ljava/io/Reader;Ljava/io/Writer;)I

    move-result p1

    return p1
.end method

.method public abstract write(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public write(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    invoke-static {p0, p1}, Lat/stefl/commons/io/CharStreamUtil;->writeCharwise(Ljava/io/Writer;Ljava/lang/String;)V

    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 151
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/io/CharStreamUtil;->writeCharwise(Ljava/io/Writer;Ljava/lang/String;II)V

    return-void
.end method

.method public write([C)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 137
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write([CII)V

    return-void
.end method

.method public abstract write([CII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public writeAttribute(Lat/stefl/commons/lwxml/LWXMLAttribute;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 71
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLAttribute;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLAttribute;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public writeAttribute(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 76
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 78
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->ATTRIBUTE_NAME:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p0, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 79
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    .line 80
    sget-object p1, Lat/stefl/commons/lwxml/LWXMLEvent;->ATTRIBUTE_VALUE:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 81
    invoke-virtual {p0, p2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    return-void
.end method

.method public writeCDATA(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 117
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->checkEndAttributeList()V

    .line 119
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->CDATA:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p0, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 120
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    return-void
.end method

.method public writeCharacters(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 108
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->checkEndAttributeList()V

    .line 110
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->CHARACTERS:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p0, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 111
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    return-void
.end method

.method public writeComment(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 126
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->checkEndAttributeList()V

    .line 128
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->COMMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p0, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 129
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    return-void
.end method

.method public writeEmptyElement(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEmptyStartElement(Ljava/lang/String;)V

    .line 65
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndEmptyElement()V

    return-void
.end method

.method public writeEmptyStartElement(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 60
    sget-object p1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_ATTRIBUTE_LIST:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    return-void
.end method

.method public writeEndElement(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->checkEndAttributeList()V

    .line 97
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_ATTRIBUTE_LIST:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-ne v0, v1, :cond_0

    .line 98
    sget-object p1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_EMPTY_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    return-void

    .line 100
    :cond_0
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p0, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 101
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    return-void
.end method

.method public writeEndEmptyElement()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->checkEndAttributeList()V

    .line 87
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_ATTRIBUTE_LIST:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-ne v0, v1, :cond_0

    .line 89
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_EMPTY_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p0, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    return-void

    .line 87
    :cond_0
    new-instance v0, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_EMPTY_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    throw v0
.end method

.method public abstract writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public writeProcessingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->checkEndAttributeList()V

    .line 43
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->PROCESSING_INSTRUCTION_TARGET:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p0, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 44
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    .line 45
    sget-object p1, Lat/stefl/commons/lwxml/LWXMLEvent;->PROCESSING_INSTRUCTION_DATA:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 46
    invoke-virtual {p0, p2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    return-void
.end method

.method public writeStartElement(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 52
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->checkEndAttributeList()V

    .line 54
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->START_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p0, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 55
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    return-void
.end method
