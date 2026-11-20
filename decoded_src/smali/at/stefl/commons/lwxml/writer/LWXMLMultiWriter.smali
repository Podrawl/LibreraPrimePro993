.class public Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;
.super Lat/stefl/commons/lwxml/writer/LWXMLWriter;
.source "LWXMLMultiWriter.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
        "Ljava/lang/Iterable<",
        "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
        ">;"
    }
.end annotation


# instance fields
.field private final outs:[Lat/stefl/commons/lwxml/writer/LWXMLWriter;


# direct methods
.method public constructor <init>([Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V
    .locals 3

    .line 14
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;-><init>()V

    .line 15
    array-length v0, p1

    if-eqz v0, :cond_0

    .line 18
    new-array v1, v0, [Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    iput-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;->outs:[Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const/4 v2, 0x0

    .line 19
    invoke-static {p1, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    .line 16
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "empty array"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public close()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 72
    :goto_0
    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;->outs:[Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 73
    aget-object v1, v1, v0

    invoke-virtual {v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->close()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public flush()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 65
    :goto_0
    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;->outs:[Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 66
    aget-object v1, v1, v0

    invoke-virtual {v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 2

    .line 29
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;->outs:[Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentEventNumber()J
    .locals 2

    .line 34
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;->outs:[Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->getCurrentEventNumber()J

    move-result-wide v0

    return-wide v0
.end method

.method public isCurrentEventWritten()Z
    .locals 2

    .line 39
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;->outs:[Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->isCurrentEventWritten()Z

    move-result v0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            ">;"
        }
    .end annotation

    .line 24
    new-instance v0, Lat/stefl/commons/util/iterator/ArrayIterator;

    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;->outs:[Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-direct {v0, v1}, Lat/stefl/commons/util/iterator/ArrayIterator;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public write(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 51
    :goto_0
    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;->outs:[Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 52
    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public write([CII)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 58
    :goto_0
    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;->outs:[Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 59
    aget-object v1, v1, v0

    invoke-virtual {v1, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write([CII)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 44
    :goto_0
    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;->outs:[Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 45
    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
