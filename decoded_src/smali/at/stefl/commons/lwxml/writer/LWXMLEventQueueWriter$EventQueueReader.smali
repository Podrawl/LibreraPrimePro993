.class Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;
.super Lat/stefl/commons/lwxml/reader/LWXMLReader;
.source "LWXMLEventQueueWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EventQueueReader"
.end annotation


# instance fields
.field private event:Lat/stefl/commons/lwxml/LWXMLEvent;

.field private eventNumber:J

.field private position:I

.field private reader:Ljava/io/Reader;

.field private final revision:I

.field final synthetic this$0:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;


# direct methods
.method public constructor <init>(Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 27
    iput-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->this$0:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;-><init>()V

    const-wide/16 v0, -0x1

    .line 22
    iput-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->eventNumber:J

    .line 28
    invoke-static {p1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->-$$Nest$fgetrevision(Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)I

    move-result p1

    iput p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->revision:I

    return-void
.end method

.method private checkRevision()V
    .locals 2

    .line 32
    iget v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->revision:I

    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->this$0:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-static {v1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->-$$Nest$fgetrevision(Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)I

    move-result v1

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "stream was reset"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1

    .line 38
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->event:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0
.end method

.method public getCurrentEventNumber()J
    .locals 2

    .line 43
    iget-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->eventNumber:J

    return-wide v0
.end method

.method public read()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->checkRevision()V

    .line 72
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->reader:Ljava/io/Reader;

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 73
    :cond_0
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

    .line 92
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->checkRevision()V

    .line 93
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->reader:Ljava/io/Reader;

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 94
    :cond_0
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

    .line 78
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->checkRevision()V

    .line 79
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->reader:Ljava/io/Reader;

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 80
    :cond_0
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

    .line 85
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->checkRevision()V

    .line 86
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->reader:Ljava/io/Reader;

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 87
    :cond_0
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

    .line 48
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->checkRevision()V

    .line 50
    iget v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->position:I

    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->this$0:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-static {v1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->-$$Nest$fgeteventCount(Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)I

    move-result v1

    if-lt v0, v1, :cond_0

    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0

    .line 51
    :cond_0
    iget v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->position:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->position:I

    .line 53
    invoke-static {}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->-$$Nest$sfgetEVENT_ARRAY()[Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->this$0:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-static {v1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->-$$Nest$fgeteventArray(Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)[I

    move-result-object v1

    iget v2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->position:I

    aget v1, v1, v2

    aget-object v0, v0, v1

    iput-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->event:Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 54
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->this$0:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-static {v0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->-$$Nest$fgetvalueArray(Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)[I

    move-result-object v0

    iget v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->position:I

    aget v0, v0, v1

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 56
    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->this$0:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-static {v1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->-$$Nest$fgetoffsetArray(Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)[I

    move-result-object v1

    aget v1, v1, v0

    .line 57
    iget-object v2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->this$0:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-static {v2}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->-$$Nest$fgetlengthArray(Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)[I

    move-result-object v2

    aget v0, v2, v0

    .line 58
    new-instance v2, Ljava/io/CharArrayReader;

    iget-object v3, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->this$0:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-static {v3}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->-$$Nest$fgetcharArray(Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)[C

    move-result-object v3

    invoke-direct {v2, v3, v1, v0}, Ljava/io/CharArrayReader;-><init>([CII)V

    iput-object v2, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->reader:Ljava/io/Reader;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 61
    iput-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->reader:Ljava/io/Reader;

    .line 64
    :goto_0
    iget-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->eventNumber:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->eventNumber:J

    .line 66
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter$EventQueueReader;->event:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0
.end method
