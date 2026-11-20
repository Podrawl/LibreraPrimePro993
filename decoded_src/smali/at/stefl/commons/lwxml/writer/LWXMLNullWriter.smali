.class public Lat/stefl/commons/lwxml/writer/LWXMLNullWriter;
.super Lat/stefl/commons/lwxml/writer/LWXMLWriter;
.source "LWXMLNullWriter.java"


# static fields
.field public static final NULL:Lat/stefl/commons/lwxml/writer/LWXMLNullWriter;


# instance fields
.field private currentEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

.field private eventNumber:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 7
    new-instance v0, Lat/stefl/commons/lwxml/writer/LWXMLNullWriter;

    invoke-direct {v0}, Lat/stefl/commons/lwxml/writer/LWXMLNullWriter;-><init>()V

    sput-object v0, Lat/stefl/commons/lwxml/writer/LWXMLNullWriter;->NULL:Lat/stefl/commons/lwxml/writer/LWXMLNullWriter;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 12
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;-><init>()V

    const-wide/16 v0, -0x1

    .line 10
    iput-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLNullWriter;->eventNumber:J

    return-void
.end method


# virtual methods
.method public getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1

    .line 16
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLNullWriter;->currentEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0
.end method

.method public getCurrentEventNumber()J
    .locals 2

    .line 21
    iget-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLNullWriter;->eventNumber:J

    return-wide v0
.end method

.method public isCurrentEventWritten()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public write(I)V
    .locals 0

    return-void
.end method

.method public write([CII)V
    .locals 0

    return-void
.end method

.method public writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V
    .locals 4

    .line 31
    iput-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLNullWriter;->currentEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 32
    iget-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLNullWriter;->eventNumber:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLNullWriter;->eventNumber:J

    return-void
.end method
