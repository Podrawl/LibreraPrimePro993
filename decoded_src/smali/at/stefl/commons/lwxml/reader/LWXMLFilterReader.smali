.class public abstract Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;
.super Lat/stefl/commons/lwxml/reader/LWXMLReader;
.source "LWXMLFilterReader.java"


# instance fields
.field protected final in:Lat/stefl/commons/lwxml/reader/LWXMLReader;


# direct methods
.method public constructor <init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;-><init>()V

    .line 13
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    iput-object p1, p0, Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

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

    .line 35
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->close()V

    return-void
.end method

.method public getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1

    .line 20
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentEventNumber()J
    .locals 2

    .line 25
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->getCurrentEventNumber()J

    move-result-wide v0

    return-wide v0
.end method

.method public ready()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLFilterReader;->in:Lat/stefl/commons/lwxml/reader/LWXMLReader;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->ready()Z

    move-result v0

    return v0
.end method
