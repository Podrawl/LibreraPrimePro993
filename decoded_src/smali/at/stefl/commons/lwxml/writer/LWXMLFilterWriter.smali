.class public abstract Lat/stefl/commons/lwxml/writer/LWXMLFilterWriter;
.super Lat/stefl/commons/lwxml/writer/LWXMLWriter;
.source "LWXMLFilterWriter.java"


# instance fields
.field protected final out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;


# direct methods
.method public constructor <init>(Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;-><init>()V

    .line 12
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    iput-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLFilterWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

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

    .line 39
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLFilterWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->close()V

    return-void
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLFilterWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

    return-void
.end method

.method public getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1

    .line 19
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLFilterWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentEventNumber()J
    .locals 2

    .line 24
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLFilterWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->getCurrentEventNumber()J

    move-result-wide v0

    return-wide v0
.end method

.method public isCurrentEventWritten()Z
    .locals 1

    .line 29
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLFilterWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->isCurrentEventWritten()Z

    move-result v0

    return v0
.end method
