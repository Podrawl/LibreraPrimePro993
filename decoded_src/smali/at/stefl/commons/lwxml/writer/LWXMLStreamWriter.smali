.class public Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;
.super Lat/stefl/commons/lwxml/writer/LWXMLWriter;
.source "LWXMLStreamWriter.java"


# static fields
.field private static final DEFAULT_CHARSET:Ljava/lang/String; = "UTF-8"


# instance fields
.field private closed:Z

.field private eventNumber:J

.field private eventWritten:Z

.field private lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

.field private out:Ljava/io/Writer;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 1

    .line 28
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
    .locals 2

    .line 33
    new-instance v0, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/OutputStreamWriter;

    invoke-direct {v1, p1, p2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    invoke-direct {p0, v0}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;-><init>(Ljava/io/Writer;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Writer;)V
    .locals 2

    .line 36
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;-><init>()V

    const-wide/16 v0, -0x1

    .line 23
    iput-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->eventNumber:J

    .line 37
    iput-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    return-void
.end method

.method private checkWrite()V
    .locals 2

    .line 149
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->closed:Z

    if-nez v0, :cond_3

    .line 150
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eqz v0, :cond_2

    .line 152
    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 154
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->eventWritten:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;

    const-string v1, "value already written"

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 152
    :cond_1
    new-instance v0, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;

    const-string v1, "current event has no value"

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 150
    :cond_2
    new-instance v0, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;

    const-string v1, "no current event"

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 149
    :cond_3
    new-instance v0, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;

    const-string v1, "already closed"

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private finishLastEvent()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 56
    invoke-direct {p0, v0}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->finishLastEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    return-void
.end method

.method private finishLastEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-nez v0, :cond_0

    goto :goto_0

    .line 61
    :cond_0
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->eventWritten:Z

    if-eqz v0, :cond_1

    :goto_0
    return-void

    .line 63
    :cond_1
    sget-object v0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {v1}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const-string v1, ">"

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 82
    :pswitch_0
    iget-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    const-string v0, "]]>"

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    :pswitch_1
    if-eqz p1, :cond_2

    .line 77
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_EMPTY_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eq p1, v0, :cond_2

    .line 78
    iget-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    .line 79
    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 74
    :pswitch_2
    iget-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    const-string v0, "\""

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 71
    :pswitch_3
    iget-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 68
    :pswitch_4
    iget-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    const-string v0, "-->"

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 65
    :pswitch_5
    iget-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    const-string v0, "?>"

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :cond_2
    :goto_1
    const/4 p1, 0x1

    .line 88
    iput-boolean p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->eventWritten:Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public append(C)Lat/stefl/commons/lwxml/writer/LWXMLWriter;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 190
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->checkWrite()V

    .line 191
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLWriter;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 197
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->checkWrite()V

    .line 198
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLWriter;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 205
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->checkWrite()V

    .line 206
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;II)Ljava/io/Writer;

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

    .line 14
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->append(C)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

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

    .line 14
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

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

    .line 14
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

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

    .line 14
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->append(C)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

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

    .line 14
    invoke-virtual {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->append(Ljava/lang/CharSequence;)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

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

    .line 14
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->append(Ljava/lang/CharSequence;II)Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 219
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->closed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 222
    :try_start_0
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->finishLastEvent()V

    .line 223
    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    invoke-virtual {v1}, Ljava/io/Writer;->flush()V

    .line 224
    iget-object v1, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    invoke-virtual {v1}, Ljava/io/Writer;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 226
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->closed:Z

    return-void

    :catchall_0
    move-exception v1

    iput-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->closed:Z

    .line 227
    throw v1
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 212
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 214
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method public getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1

    .line 42
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0
.end method

.method public getCurrentEventNumber()J
    .locals 2

    .line 47
    iget-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->eventNumber:J

    return-wide v0
.end method

.method public isCurrentEventWritten()Z
    .locals 1

    .line 52
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->eventWritten:Z

    return v0
.end method

.method public write(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 160
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->checkWrite()V

    .line 161
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(I)V

    return-void
.end method

.method public write(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 178
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->checkWrite()V

    .line 179
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 184
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->checkWrite()V

    .line 185
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->write(Ljava/lang/String;II)V

    return-void
.end method

.method public write([C)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 166
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->checkWrite()V

    .line 167
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write([C)V

    return-void
.end method

.method public write([CII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 172
    invoke-direct {p0}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->checkWrite()V

    .line 173
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->write([CII)V

    return-void
.end method

.method public writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->closed:Z

    if-nez v0, :cond_3

    .line 95
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 96
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    const-string v1, ")"

    if-eq p1, v0, :cond_2

    .line 99
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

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

    iget-object v2, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 103
    :cond_1
    :goto_0
    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->finishLastEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    const/4 v0, 0x0

    .line 105
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->eventWritten:Z

    .line 107
    sget-object v0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const-string v1, " "

    packed-switch v0, :pswitch_data_0

    .line 141
    new-instance v0, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {v0, p1}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    throw v0

    .line 128
    :pswitch_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 121
    :pswitch_1
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    const-string v1, "/>"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 122
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->eventWritten:Z

    goto :goto_1

    .line 118
    :pswitch_2
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    const-string v1, "<"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 109
    :pswitch_3
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    const-string v1, "<?"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 138
    :pswitch_4
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    const-string v1, "<![CDATA["

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 131
    :pswitch_5
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    const-string v1, "=\""

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 125
    :pswitch_6
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    const-string v1, "</"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 115
    :pswitch_7
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    const-string v1, "<!--"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 112
    :pswitch_8
    iget-object v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 144
    :goto_1
    :pswitch_9
    iput-object p1, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->lastEvent:Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 145
    iget-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->eventNumber:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;->eventNumber:J

    return-void

    .line 96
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

    .line 93
    :cond_3
    new-instance p1, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;

    const-string v0, "already closed"

    invoke-direct {p1, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriterException;-><init>(Ljava/lang/String;)V

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_9
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_9
    .end packed-switch
.end method
