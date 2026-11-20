.class public Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;
.super Lat/stefl/commons/lwxml/reader/LWXMLReader;
.source "LWXMLStreamReader.java"


# static fields
.field private static final CDATA_CHARS:[C

.field private static final DEFAULT_CHARSET:Ljava/lang/String; = "UTF-8"

.field private static final DOCTYPE_CHARS:[C

.field private static final PUSHBACK_BUFFER_SIZE:I = 0x1

.field private static final WHITESPACE_FILTER:Lat/stefl/commons/io/CharFilter;


# instance fields
.field private final attributeNameIn:Lat/stefl/commons/io/UntilCharReader;

.field private final attributeValueIn:Lat/stefl/commons/io/UntilCharReader;

.field private final cdataIn:Lat/stefl/commons/io/UntilCharSequenceReader;

.field private final characterIn:Lat/stefl/commons/io/UntilCharReader;

.field private closed:Z

.field private final commentIn:Lat/stefl/commons/io/UntilCharSequenceReader;

.field private final endElementIn:Lat/stefl/commons/io/UntilCharReader;

.field private eventNumber:J

.field private eventReader:Ljava/io/Reader;

.field private final fin:Lat/stefl/commons/io/FullyReader;

.field private handleAttributeList:Z

.field private handleEndEmptyElement:Z

.field private final in:Ljava/io/PushbackReader;

.field private lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

.field private final processingInstructionDataIn:Lat/stefl/commons/io/UntilCharSequenceReader;

.field private final processingInstructionTargetIn:Lat/stefl/commons/io/UntilFilterReader;

.field private final startElementFilter:Lat/stefl/commons/io/CharFilter;

.field private final startElementIn:Lat/stefl/commons/io/UntilFilterReader;


# direct methods
.method static bridge synthetic -$$Nest$fgetin(Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;)Ljava/io/PushbackReader;
    .locals 0

    iget-object p0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->in:Ljava/io/PushbackReader;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 32
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader$1;

    invoke-direct {v0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader$1;-><init>()V

    sput-object v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->WHITESPACE_FILTER:Lat/stefl/commons/io/CharFilter;

    .line 59
    const-string v0, "[CDATA["

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->CDATA_CHARS:[C

    .line 61
    const-string v0, "DOCTYPE"

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->DOCTYPE_CHARS:[C

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    .line 88
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    .locals 2

    .line 93
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p1, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-direct {p0, v0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/Reader;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 6

    .line 96
    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;-><init>()V

    .line 39
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader$2;

    invoke-direct {v0, p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader$2;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;)V

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->startElementFilter:Lat/stefl/commons/io/CharFilter;

    const-wide/16 v1, -0x1

    .line 79
    iput-wide v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventNumber:J

    .line 97
    new-instance v1, Ljava/io/PushbackReader;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, Ljava/io/PushbackReader;-><init>(Ljava/io/Reader;I)V

    iput-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->in:Ljava/io/PushbackReader;

    .line 98
    new-instance p1, Lat/stefl/commons/io/FullyReader;

    invoke-direct {p1, v1}, Lat/stefl/commons/io/FullyReader;-><init>(Ljava/io/Reader;)V

    iput-object p1, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->fin:Lat/stefl/commons/io/FullyReader;

    .line 100
    new-instance v2, Lat/stefl/commons/io/UntilCharReader;

    new-instance v3, Lat/stefl/commons/io/ApplyFilterReader;

    sget-object v4, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->WHITESPACE_FILTER:Lat/stefl/commons/io/CharFilter;

    invoke-direct {v3, p1, v4}, Lat/stefl/commons/io/ApplyFilterReader;-><init>(Ljava/io/Reader;Lat/stefl/commons/io/CharFilter;)V

    const/16 v5, 0x3e

    invoke-direct {v2, v3, v5}, Lat/stefl/commons/io/UntilCharReader;-><init>(Ljava/io/Reader;C)V

    iput-object v2, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->endElementIn:Lat/stefl/commons/io/UntilCharReader;

    .line 102
    new-instance v2, Lat/stefl/commons/io/UntilCharSequenceReader;

    const-string v3, "-->"

    invoke-direct {v2, p1, v3}, Lat/stefl/commons/io/UntilCharSequenceReader;-><init>(Ljava/io/Reader;Ljava/lang/CharSequence;)V

    iput-object v2, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->commentIn:Lat/stefl/commons/io/UntilCharSequenceReader;

    .line 103
    new-instance v2, Lat/stefl/commons/io/UntilCharSequenceReader;

    const-string v3, "]]>"

    invoke-direct {v2, p1, v3}, Lat/stefl/commons/io/UntilCharSequenceReader;-><init>(Ljava/io/Reader;Ljava/lang/CharSequence;)V

    iput-object v2, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->cdataIn:Lat/stefl/commons/io/UntilCharSequenceReader;

    .line 104
    new-instance v2, Lat/stefl/commons/io/UntilFilterReader;

    invoke-direct {v2, p1, v4}, Lat/stefl/commons/io/UntilFilterReader;-><init>(Ljava/io/Reader;Lat/stefl/commons/io/CharFilter;)V

    iput-object v2, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->processingInstructionTargetIn:Lat/stefl/commons/io/UntilFilterReader;

    .line 106
    new-instance v2, Lat/stefl/commons/io/UntilCharSequenceReader;

    const-string v3, "?>"

    invoke-direct {v2, p1, v3}, Lat/stefl/commons/io/UntilCharSequenceReader;-><init>(Ljava/io/Reader;Ljava/lang/CharSequence;)V

    iput-object v2, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->processingInstructionDataIn:Lat/stefl/commons/io/UntilCharSequenceReader;

    .line 107
    new-instance v2, Lat/stefl/commons/io/UntilFilterReader;

    invoke-direct {v2, p1, v0}, Lat/stefl/commons/io/UntilFilterReader;-><init>(Ljava/io/Reader;Lat/stefl/commons/io/CharFilter;)V

    iput-object v2, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->startElementIn:Lat/stefl/commons/io/UntilFilterReader;

    .line 108
    new-instance v0, Lat/stefl/commons/io/UntilCharReader;

    new-instance v2, Lat/stefl/commons/io/ApplyFilterReader;

    invoke-direct {v2, p1, v4}, Lat/stefl/commons/io/ApplyFilterReader;-><init>(Ljava/io/Reader;Lat/stefl/commons/io/CharFilter;)V

    const/16 v3, 0x3d

    invoke-direct {v0, v2, v3}, Lat/stefl/commons/io/UntilCharReader;-><init>(Ljava/io/Reader;C)V

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->attributeNameIn:Lat/stefl/commons/io/UntilCharReader;

    .line 110
    new-instance v0, Lat/stefl/commons/io/UntilCharReader;

    const/16 v2, 0x22

    invoke-direct {v0, p1, v2}, Lat/stefl/commons/io/UntilCharReader;-><init>(Ljava/io/Reader;C)V

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->attributeValueIn:Lat/stefl/commons/io/UntilCharReader;

    .line 111
    new-instance p1, Lat/stefl/commons/io/UntilCharReader;

    const/16 v0, 0x3c

    invoke-direct {p1, v1, v0}, Lat/stefl/commons/io/UntilCharReader;-><init>(Ljava/io/Reader;C)V

    iput-object p1, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->characterIn:Lat/stefl/commons/io/UntilCharReader;

    return-void
.end method

.method private handleAttributeList()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 263
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->in:Ljava/io/PushbackReader;

    sget-object v1, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->WHITESPACE_FILTER:Lat/stefl/commons/io/CharFilter;

    invoke-static {v0, v1}, Lat/stefl/commons/io/CharStreamUtil;->flushUntilFilter(Ljava/io/PushbackReader;Lat/stefl/commons/io/CharFilter;)V

    .line 264
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->fin:Lat/stefl/commons/io/FullyReader;

    invoke-virtual {v0}, Lat/stefl/commons/io/FullyReader;->read()I

    move-result v0

    const/16 v1, 0x2f

    const/16 v2, 0x3e

    if-eq v0, v1, :cond_0

    if-eq v0, v2, :cond_1

    .line 277
    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->in:Ljava/io/PushbackReader;

    invoke-virtual {v1, v0}, Ljava/io/PushbackReader;->unread(I)V

    .line 278
    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleAttributeName()V

    .line 279
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->ATTRIBUTE_NAME:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 269
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->fin:Lat/stefl/commons/io/FullyReader;

    invoke-virtual {v0}, Lat/stefl/commons/io/FullyReader;->read()I

    move-result v0

    if-ne v0, v2, :cond_2

    const/4 v0, 0x1

    .line 271
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleEndEmptyElement:Z

    :cond_1
    const/4 v0, 0x0

    .line 273
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleAttributeList:Z

    const/4 v0, 0x0

    .line 274
    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventReader:Ljava/io/Reader;

    .line 275
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_ATTRIBUTE_LIST:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 269
    :cond_2
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLReaderException;

    const-string v1, "malformed tag: expected \'>\'"

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/reader/LWXMLReaderException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private handleAttributeName()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 284
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->attributeNameIn:Lat/stefl/commons/io/UntilCharReader;

    invoke-virtual {v0}, Lat/stefl/commons/io/UntilCharReader;->reset()V

    .line 285
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->attributeNameIn:Lat/stefl/commons/io/UntilCharReader;

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventReader:Ljava/io/Reader;

    return-void
.end method

.method private handleAttributeValue()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 290
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->in:Ljava/io/PushbackReader;

    const/16 v1, 0x22

    invoke-static {v0, v1}, Lat/stefl/commons/io/CharStreamUtil;->flushUntilChar(Ljava/io/Reader;C)V

    .line 292
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->attributeValueIn:Lat/stefl/commons/io/UntilCharReader;

    invoke-virtual {v0}, Lat/stefl/commons/io/UntilCharReader;->reset()V

    .line 293
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->attributeValueIn:Lat/stefl/commons/io/UntilCharReader;

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventReader:Ljava/io/Reader;

    return-void
.end method

.method private handleCDATA()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 240
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->cdataIn:Lat/stefl/commons/io/UntilCharSequenceReader;

    invoke-virtual {v0}, Lat/stefl/commons/io/UntilCharSequenceReader;->reset()V

    .line 241
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->cdataIn:Lat/stefl/commons/io/UntilCharSequenceReader;

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventReader:Ljava/io/Reader;

    return-void
.end method

.method private handleCallsign()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 205
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->fin:Lat/stefl/commons/io/FullyReader;

    invoke-virtual {v0}, Lat/stefl/commons/io/FullyReader;->read()I

    move-result v0

    const/16 v1, 0x2d

    if-eq v0, v1, :cond_4

    const/16 v1, 0x44

    const/4 v2, 0x1

    if-eq v0, v1, :cond_2

    const/16 v1, 0x5b

    if-ne v0, v1, :cond_1

    .line 215
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->in:Ljava/io/PushbackReader;

    sget-object v1, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->CDATA_CHARS:[C

    invoke-static {v0, v1, v2}, Lat/stefl/commons/io/CharStreamUtil;->matchChars(Ljava/io/Reader;[CI)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 218
    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleCDATA()V

    .line 219
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->CDATA:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 215
    :cond_0
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLReaderException;

    const-string v1, "malformed tag: cdata was expected"

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/reader/LWXMLReaderException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 229
    :cond_1
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLReaderException;

    const-string v1, "malformed tag: comment or cdata was expected"

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/reader/LWXMLReaderException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 222
    :cond_2
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->in:Ljava/io/PushbackReader;

    sget-object v1, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->DOCTYPE_CHARS:[C

    invoke-static {v0, v1, v2}, Lat/stefl/commons/io/CharStreamUtil;->matchChars(Ljava/io/Reader;[CI)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 226
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->fin:Lat/stefl/commons/io/FullyReader;

    const/16 v1, 0x3e

    invoke-static {v0, v1}, Lat/stefl/commons/io/CharStreamUtil;->flushUntilChar(Ljava/io/Reader;C)V

    .line 227
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    return-object v0

    .line 222
    :cond_3
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLReaderException;

    const-string v1, "malformed tag: doctype expected"

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/reader/LWXMLReaderException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 209
    :cond_4
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->fin:Lat/stefl/commons/io/FullyReader;

    invoke-virtual {v0}, Lat/stefl/commons/io/FullyReader;->read()I

    move-result v0

    if-ne v0, v1, :cond_5

    .line 212
    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleComment()V

    .line 213
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->COMMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 209
    :cond_5
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLReaderException;

    const-string v1, "malformend tag: comment was expected"

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/reader/LWXMLReaderException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private handleCharacters()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 297
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->characterIn:Lat/stefl/commons/io/UntilCharReader;

    invoke-virtual {v0}, Lat/stefl/commons/io/UntilCharReader;->reset()V

    .line 298
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->characterIn:Lat/stefl/commons/io/UntilCharReader;

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventReader:Ljava/io/Reader;

    return-void
.end method

.method private handleComment()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 235
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->commentIn:Lat/stefl/commons/io/UntilCharSequenceReader;

    invoke-virtual {v0}, Lat/stefl/commons/io/UntilCharSequenceReader;->reset()V

    .line 236
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->commentIn:Lat/stefl/commons/io/UntilCharSequenceReader;

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventReader:Ljava/io/Reader;

    return-void
.end method

.method private handleElement()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->in:Ljava/io/PushbackReader;

    invoke-virtual {v0}, Ljava/io/PushbackReader;->read()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    const/16 v1, 0x21

    if-eq v0, v1, :cond_2

    const/16 v1, 0x2f

    if-eq v0, v1, :cond_1

    const/16 v1, 0x3f

    if-eq v0, v1, :cond_0

    .line 186
    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->in:Ljava/io/PushbackReader;

    invoke-virtual {v1, v0}, Ljava/io/PushbackReader;->unread(I)V

    .line 187
    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleStartElement()V

    .line 188
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->START_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 183
    :cond_0
    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleProcessingInstructionTarget()V

    .line 184
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->PROCESSING_INSTRUCTION_TARGET:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 178
    :cond_1
    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleEndElement()V

    .line 179
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 181
    :cond_2
    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleCallsign()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    return-object v0

    .line 175
    :cond_3
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->close()V

    .line 176
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0
.end method

.method private handleEndElement()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 194
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->endElementIn:Lat/stefl/commons/io/UntilCharReader;

    invoke-virtual {v0}, Lat/stefl/commons/io/UntilCharReader;->reset()V

    .line 195
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->endElementIn:Lat/stefl/commons/io/UntilCharReader;

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventReader:Ljava/io/Reader;

    return-void
.end method

.method private handleEndEmptyElement()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 199
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleEndEmptyElement:Z

    const/4 v0, 0x0

    .line 200
    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventReader:Ljava/io/Reader;

    return-void
.end method

.method private handleProcessingInstructionData()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 250
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->in:Ljava/io/PushbackReader;

    sget-object v1, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->WHITESPACE_FILTER:Lat/stefl/commons/io/CharFilter;

    invoke-static {v0, v1}, Lat/stefl/commons/io/CharStreamUtil;->flushUntilFilter(Ljava/io/PushbackReader;Lat/stefl/commons/io/CharFilter;)V

    .line 252
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->processingInstructionDataIn:Lat/stefl/commons/io/UntilCharSequenceReader;

    invoke-virtual {v0}, Lat/stefl/commons/io/UntilCharSequenceReader;->reset()V

    .line 253
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->processingInstructionDataIn:Lat/stefl/commons/io/UntilCharSequenceReader;

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventReader:Ljava/io/Reader;

    return-void
.end method

.method private handleProcessingInstructionTarget()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 245
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->processingInstructionTargetIn:Lat/stefl/commons/io/UntilFilterReader;

    invoke-virtual {v0}, Lat/stefl/commons/io/UntilFilterReader;->reset()V

    .line 246
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->processingInstructionTargetIn:Lat/stefl/commons/io/UntilFilterReader;

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventReader:Ljava/io/Reader;

    return-void
.end method

.method private handleStartElement()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 257
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleAttributeList:Z

    .line 258
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->startElementIn:Lat/stefl/commons/io/UntilFilterReader;

    invoke-virtual {v0}, Lat/stefl/commons/io/UntilFilterReader;->reset()V

    .line 259
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->startElementIn:Lat/stefl/commons/io/UntilFilterReader;

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventReader:Ljava/io/Reader;

    return-void
.end method

.method private readNextEventImpl()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 130
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->closed:Z

    if-eqz v0, :cond_0

    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 131
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventReader:Ljava/io/Reader;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lat/stefl/commons/io/CharStreamUtil;->flushCharwise(Ljava/io/Reader;)V

    .line 133
    :cond_1
    iget-wide v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventNumber:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventNumber:J

    .line 135
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eqz v0, :cond_5

    .line 136
    sget-object v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader$3;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {v1}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    goto :goto_0

    .line 144
    :cond_2
    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleElement()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    return-object v0

    .line 141
    :cond_3
    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleAttributeValue()V

    .line 142
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->ATTRIBUTE_VALUE:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 138
    :cond_4
    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleProcessingInstructionData()V

    .line 139
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->PROCESSING_INSTRUCTION_DATA:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 150
    :cond_5
    :goto_0
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleAttributeList:Z

    if-eqz v0, :cond_6

    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleAttributeList()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    return-object v0

    .line 151
    :cond_6
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleEndEmptyElement:Z

    if-eqz v0, :cond_7

    .line 152
    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleEndEmptyElement()V

    .line 153
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_EMPTY_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 156
    :cond_7
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->in:Ljava/io/PushbackReader;

    invoke-virtual {v0}, Ljava/io/PushbackReader;->read()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_9

    const/16 v1, 0x3c

    if-eq v0, v1, :cond_8

    .line 164
    iget-object v1, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->in:Ljava/io/PushbackReader;

    invoke-virtual {v1, v0}, Ljava/io/PushbackReader;->unread(I)V

    .line 165
    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleCharacters()V

    .line 166
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->CHARACTERS:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 162
    :cond_8
    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->handleElement()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    return-object v0

    .line 159
    :cond_9
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->close()V

    .line 160
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 309
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->closed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 311
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->closed:Z

    const/4 v0, 0x0

    .line 312
    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventReader:Ljava/io/Reader;

    .line 314
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->in:Ljava/io/PushbackReader;

    invoke-virtual {v0}, Ljava/io/PushbackReader;->close()V

    return-void
.end method

.method public getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1

    .line 116
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0
.end method

.method public getCurrentEventNumber()J
    .locals 2

    .line 121
    iget-wide v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventNumber:J

    return-wide v0
.end method

.method public read()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 303
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->eventReader:Ljava/io/Reader;

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 304
    :cond_0
    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    return v0
.end method

.method public readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->readNextEventImpl()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0
.end method
