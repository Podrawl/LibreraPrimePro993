.class public Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;
.super Lat/stefl/commons/lwxml/writer/LWXMLWriter;
.source "LWXMLEventQueueWriter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;
    }
.end annotation


# static fields
.field public static final DEFAULT_CHARS_ON_VALUE:D = 6.0

.field public static final DEFAULT_INITIAL_EVENT_CAPACITY:I = 0xa

.field public static final DEFAULT_VALUES_ON_EVENT:D = 0.9

.field private static final EVENT_ARRAY:[Lat/stefl/commons/lwxml/LWXMLEvent;


# instance fields
.field private charArray:[C

.field private charCount:I

.field private final charsOnValue:D

.field private eventArray:[I

.field private eventCount:I

.field private eventNumber:J

.field private eventWritten:Z

.field private lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

.field private lengthArray:[I

.field private offsetArray:[I

.field private revision:I

.field private valueArray:[I

.field private valueCount:I

.field private final valuesOnEvent:D


# direct methods
.method static bridge synthetic -$$Nest$fgetcharArray(Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)[C
    .locals 0

    iget-object p0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charArray:[C

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgeteventArray(Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)[I
    .locals 0

    iget-object p0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventArray:[I

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgeteventCount(Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)I
    .locals 0

    iget p0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetlengthArray(Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)[I
    .locals 0

    iget-object p0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->lengthArray:[I

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetoffsetArray(Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)[I
    .locals 0

    iget-object p0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->offsetArray:[I

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrevision(Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)I
    .locals 0

    iget p0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->revision:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetvalueArray(Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)[I
    .locals 0

    iget-object p0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->valueArray:[I

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetEVENT_ARRAY()[Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1

    sget-object v0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->EVENT_ARRAY:[Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 17
    invoke-static {}, Lat/stefl/commons/lwxml/LWXMLEvent;->values()[Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    sput-object v0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->EVENT_ARRAY:[Lat/stefl/commons/lwxml/LWXMLEvent;

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    const-wide/high16 v2, 0x4018000000000000L    # 6.0

    const-wide v4, 0x3feccccccccccccdL    # 0.9

    const/16 v1, 0xa

    move-object v0, p0

    .line 122
    invoke-direct/range {v0 .. v5}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;-><init>(IDD)V

    return-void
.end method

.method public constructor <init>(IDD)V
    .locals 2

    .line 127
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;-><init>()V

    const-wide/16 v0, -0x1

    .line 116
    iput-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventNumber:J

    .line 128
    iput-wide p2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->valuesOnEvent:D

    .line 129
    iput-wide p4, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charsOnValue:D

    .line 131
    new-array v0, p1, [I

    iput-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventArray:[I

    .line 132
    new-array v0, p1, [I

    iput-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->valueArray:[I

    int-to-double v0, p1

    mul-double/2addr v0, p2

    double-to-int p1, v0

    .line 135
    new-array p2, p1, [I

    iput-object p2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->offsetArray:[I

    .line 136
    new-array p2, p1, [I

    iput-object p2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->lengthArray:[I

    int-to-double p1, p1

    mul-double/2addr p1, p4

    double-to-int p1, p1

    .line 139
    new-array p1, p1, [C

    iput-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charArray:[C

    return-void
.end method

.method private checkWrite(I)V
    .locals 1

    .line 232
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eqz v0, :cond_2

    .line 234
    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 236
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventWritten:Z

    if-nez v0, :cond_0

    .line 239
    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->ensureCharCapacity(I)V

    return-void

    .line 236
    :cond_0
    new-instance p1, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;

    const-string v0, "value is already written"

    invoke-direct {p1, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 234
    :cond_1
    new-instance p1, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;

    const-string v0, "current event has no value"

    invoke-direct {p1, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 232
    :cond_2
    new-instance p1, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;

    const-string v0, "no current event"

    invoke-direct {p1, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private ensureCharCapacity(I)V
    .locals 5

    .line 156
    iget v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charCount:I

    add-int/2addr v0, p1

    iget p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->valueCount:I

    int-to-double v1, p1

    iget-wide v3, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charsOnValue:D

    mul-double/2addr v1, v3

    double-to-int p1, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 158
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charArray:[C

    const/4 v1, 0x2

    invoke-static {v0, p1, v1}, Lat/stefl/commons/util/array/ArrayUtil;->growGeometric(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [C

    iput-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charArray:[C

    return-void
.end method

.method private ensureEventCapacity(I)V
    .locals 2

    .line 143
    iget v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventCount:I

    add-int/2addr v0, p1

    .line 144
    iget-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventArray:[I

    const/4 v1, 0x2

    invoke-static {p1, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->growGeometric(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventArray:[I

    .line 145
    iget-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->valueArray:[I

    invoke-static {p1, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->growGeometric(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->valueArray:[I

    return-void
.end method

.method private ensureValueCapacity(I)V
    .locals 5

    .line 149
    iget v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->valueCount:I

    add-int/2addr v0, p1

    iget p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventCount:I

    int-to-double v1, p1

    iget-wide v3, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->valuesOnEvent:D

    mul-double/2addr v1, v3

    double-to-int p1, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 151
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->offsetArray:[I

    const/4 v1, 0x2

    invoke-static {v0, p1, v1}, Lat/stefl/commons/util/array/ArrayUtil;->growGeometric(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->offsetArray:[I

    .line 152
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->lengthArray:[I

    invoke-static {v0, p1, v1}, Lat/stefl/commons/util/array/ArrayUtil;->growGeometric(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->lengthArray:[I

    return-void
.end method

.method private finishLastEvent()V
    .locals 5

    .line 193
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-nez v0, :cond_0

    goto :goto_0

    .line 194
    :cond_0
    iget-boolean v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventWritten:Z

    if-eqz v1, :cond_1

    :goto_0
    return-void

    .line 196
    :cond_1
    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 197
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->lengthArray:[I

    iget v2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->valueCount:I

    iget v3, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charCount:I

    iget-object v4, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->offsetArray:[I

    aget v4, v4, v2

    sub-int/2addr v3, v4

    aput v3, v0, v2

    add-int/2addr v2, v1

    .line 198
    iput v2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->valueCount:I

    .line 201
    :cond_2
    iget v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventCount:I

    add-int/2addr v0, v1

    iput v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventCount:I

    .line 202
    iput-boolean v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventWritten:Z

    return-void
.end method


# virtual methods
.method public append(C)Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;
    .locals 0

    .line 275
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->write(I)V

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;
    .locals 2

    const/4 v0, 0x0

    .line 281
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;
    .locals 2

    sub-int v0, p3, p2

    .line 287
    invoke-direct {p0, v0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->checkWrite(I)V

    .line 288
    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charArray:[C

    invoke-static {p1, v1, p2, p3}, Lat/stefl/commons/util/string/CharSequenceUtil;->copy(Ljava/lang/CharSequence;[CII)V

    .line 289
    iget p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charCount:I

    add-int/2addr p1, v0

    iput p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charCount:I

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
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->append(C)Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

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
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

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
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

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
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->append(C)Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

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
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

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
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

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
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->append(C)Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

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
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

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
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .locals 0

    .line 337
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->flush()V

    return-void
.end method

.method public flush()V
    .locals 0

    .line 332
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->finishLastEvent()V

    return-void
.end method

.method public getCharCount()I
    .locals 1

    .line 185
    iget v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charCount:I

    return v0
.end method

.method public getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1

    .line 163
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0
.end method

.method public getCurrentEventNumber()J
    .locals 2

    .line 168
    iget-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventNumber:J

    return-wide v0
.end method

.method public getEventCount()I
    .locals 1

    .line 177
    iget v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventCount:I

    return v0
.end method

.method public getReader()Lat/stefl/commons/lwxml/reader/LWXMLReader;
    .locals 1

    .line 189
    new-instance v0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;

    invoke-direct {v0, p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;-><init>(Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)V

    return-object v0
.end method

.method public getValueCount()I
    .locals 1

    .line 181
    iget v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->valueCount:I

    return v0
.end method

.method public isCurrentEventWritten()Z
    .locals 1

    .line 173
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventWritten:Z

    return v0
.end method

.method public reset()V
    .locals 2

    const/4 v0, 0x0

    .line 320
    iput v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventCount:I

    .line 321
    iput v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->valueCount:I

    .line 322
    iput v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charCount:I

    const/4 v1, 0x0

    .line 324
    iput-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 325
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventWritten:Z

    .line 327
    iget v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->revision:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->revision:I

    return-void
.end method

.method public write(I)V
    .locals 3

    const/4 v0, 0x1

    .line 244
    invoke-direct {p0, v0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->checkWrite(I)V

    .line 245
    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charArray:[C

    iget v2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charCount:I

    int-to-char p1, p1

    aput-char p1, v1, v2

    add-int/2addr v2, v0

    .line 246
    iput v2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charCount:I

    return-void
.end method

.method public write(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 294
    new-instance v0, Lat/stefl/commons/io/CharStreamUtil;

    invoke-direct {v0}, Lat/stefl/commons/io/CharStreamUtil;-><init>()V

    .line 297
    :goto_0
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v1

    .line 298
    sget-object v2, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-ne v1, v2, :cond_0

    return-void

    .line 300
    :cond_0
    invoke-virtual {p0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 301
    invoke-virtual {v0, p1, p0}, Lat/stefl/commons/io/CharStreamUtil;->writeStream(Ljava/io/Reader;Ljava/io/Writer;)I

    goto :goto_0
.end method

.method public write(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 263
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->write(Ljava/lang/String;II)V

    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .locals 3

    .line 268
    invoke-direct {p0, p3}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->checkWrite(I)V

    add-int v0, p2, p3

    .line 269
    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charArray:[C

    iget v2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charCount:I

    invoke-virtual {p1, p2, v0, v1, v2}, Ljava/lang/String;->getChars(II[CI)V

    .line 270
    iget p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charCount:I

    add-int/2addr p1, p3

    iput p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charCount:I

    return-void
.end method

.method public write([C)V
    .locals 2

    const/4 v0, 0x0

    .line 251
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->write([CII)V

    return-void
.end method

.method public write([CII)V
    .locals 2

    .line 256
    invoke-direct {p0, p3}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->checkWrite(I)V

    .line 257
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charArray:[C

    iget v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charCount:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 258
    iget p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charCount:I

    add-int/2addr p1, p3

    iput p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charCount:I

    return-void
.end method

.method public writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V
    .locals 4

    .line 207
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 208
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    const-string v1, ")"

    if-eq p1, v0, :cond_4

    .line 211
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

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

    iget-object v2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 215
    :cond_1
    :goto_0
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->finishLastEvent()V

    const/4 v0, 0x1

    .line 217
    invoke-direct {p0, v0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->ensureEventCapacity(I)V

    .line 218
    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventArray:[I

    iget v2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventCount:I

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v3

    aput v3, v1, v2

    .line 219
    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->valueArray:[I

    iget v2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventCount:I

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue()Z

    move-result v3

    if-eqz v3, :cond_2

    iget v3, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->valueCount:I

    goto :goto_1

    :cond_2
    const/4 v3, -0x1

    :goto_1
    aput v3, v1, v2

    .line 221
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 222
    invoke-direct {p0, v0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->ensureValueCapacity(I)V

    .line 223
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->offsetArray:[I

    iget v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->valueCount:I

    iget v2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charCount:I

    aput v2, v0, v1

    .line 226
    :cond_3
    iput-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 227
    iget-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventNumber:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventNumber:J

    const/4 p1, 0x0

    .line 228
    iput-boolean p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventWritten:Z

    return-void

    .line 208
    :cond_4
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
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 306
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->finishLastEvent()V

    const/4 v0, 0x0

    .line 308
    :goto_0
    iget v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventCount:I

    if-ge v0, v1, :cond_1

    .line 309
    sget-object v1, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->EVENT_ARRAY:[Lat/stefl/commons/lwxml/LWXMLEvent;

    iget-object v2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->eventArray:[I

    aget v2, v2, v0

    aget-object v1, v1, v2

    .line 310
    invoke-virtual {p1, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 312
    invoke-virtual {v1}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 313
    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->valueArray:[I

    aget v1, v1, v0

    .line 314
    iget-object v2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->charArray:[C

    iget-object v3, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->offsetArray:[I

    aget v3, v3, v1

    iget-object v4, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->lengthArray:[I

    aget v1, v4, v1

    invoke-virtual {p1, v2, v3, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write([CII)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
