.class public Lat/stefl/opendocument/java/translator/Retranslator;
.super Ljava/lang/Object;
.source "Retranslator.java"


# static fields
.field public static final EVENT_NUMBER_PREFIX:Ljava/lang/String; = "ODR "


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static flushValues(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eq v0, v1, :cond_0

    .line 39
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static flushValuesUntilEvent(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/LWXMLEvent;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 48
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 49
    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eq v0, v1, :cond_1

    if-ne v0, p1, :cond_0

    return-void

    .line 54
    :cond_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    goto :goto_0

    .line 50
    :cond_1
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0

    .line 45
    :cond_2
    new-instance p0, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    throw p0
.end method

.method public static flushValuesUntilEventNumber(Lat/stefl/commons/lwxml/reader/LWXMLReader;J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 62
    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eq v0, v1, :cond_1

    .line 64
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->getCurrentEventNumber()J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-ltz v0, :cond_0

    return-void

    .line 67
    :cond_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    goto :goto_0

    .line 63
    :cond_1
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static retranslate(Lat/stefl/opendocument/java/odf/OpenDocument;Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    new-instance v0, Lat/stefl/commons/io/CharStreamUtil;

    invoke-direct {v0}, Lat/stefl/commons/io/CharStreamUtil;-><init>()V

    .line 80
    new-instance v1, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v1, p2}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 81
    new-instance p2, Ljava/util/zip/ZipEntry;

    const-string v2, "content.xml"

    invoke-direct {p2, v2}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 83
    new-instance p2, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocument;->getContent()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {p2, v3}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 84
    new-instance v3, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-direct {v3, p1}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 85
    new-instance p1, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;

    new-instance v4, Lat/stefl/commons/io/CloseableOutputStream;

    invoke-direct {v4, v1}, Lat/stefl/commons/io/CloseableOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {p1, v4}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;-><init>(Ljava/io/OutputStream;)V

    .line 88
    new-instance v4, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;

    invoke-direct {v4, p2, p1}, Lat/stefl/commons/lwxml/reader/LWXMLTeeReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V

    .line 93
    :cond_0
    :goto_0
    :try_start_0
    sget-object v5, Lat/stefl/commons/lwxml/LWXMLEvent;->COMMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-static {v3, v5}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushUntilEvent(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 94
    const-string v5, "ODR "

    .line 95
    invoke-static {v3, v5}, Lat/stefl/commons/io/CharStreamUtil;->matchChars(Ljava/io/Reader;Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v5, :cond_0

    .line 101
    invoke-virtual {v3}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 102
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v7, v5, v6}, Ljava/io/PrintStream;->println(J)V

    .line 104
    invoke-virtual {v3}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v7

    sget-object v8, Lat/stefl/commons/lwxml/LWXMLEvent;->CHARACTERS:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-ne v7, v8, :cond_2

    .line 108
    invoke-static {v4, v5, v6}, Lat/stefl/opendocument/java/translator/Retranslator;->flushValuesUntilEventNumber(Lat/stefl/commons/lwxml/reader/LWXMLReader;J)V

    .line 110
    invoke-virtual {v4}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v5

    sget-object v6, Lat/stefl/commons/lwxml/LWXMLEvent;->CHARACTERS:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-ne v5, v6, :cond_1

    .line 113
    invoke-virtual {v0, p2}, Lat/stefl/commons/io/CharStreamUtil;->flush(Ljava/io/Reader;)V

    .line 116
    invoke-virtual {p1, v3}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/io/Reader;)I

    goto :goto_0

    .line 111
    :cond_1
    new-instance p0, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {p0, v4}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    throw p0

    .line 105
    :cond_2
    new-instance p0, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {p0, v3}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    throw p0

    .line 119
    :catch_0
    invoke-static {v4}, Lat/stefl/opendocument/java/translator/Retranslator;->flushValues(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 120
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->close()V

    .line 122
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocument;->getDocumentFile()Lat/stefl/opendocument/java/odf/OpenDocumentFile;

    move-result-object p0

    .line 124
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getFileNames()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 125
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    .line 128
    :cond_3
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p2}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 130
    invoke-virtual {p0, p2}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getFileStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p2

    .line 129
    invoke-static {p2, v1}, Lat/stefl/commons/io/ByteStreamUtil;->writeStreamBuffered(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    goto :goto_1

    .line 133
    :cond_4
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V

    return-void
.end method

.method public static retranslate(Lat/stefl/opendocument/java/odf/OpenDocument;[Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    new-instance v0, Lat/stefl/commons/io/JoinInputStream;

    invoke-direct {v0, p1}, Lat/stefl/commons/io/JoinInputStream;-><init>([Ljava/io/InputStream;)V

    invoke-static {p0, v0, p2}, Lat/stefl/opendocument/java/translator/Retranslator;->retranslate(Lat/stefl/opendocument/java/odf/OpenDocument;Ljava/io/InputStream;Ljava/io/OutputStream;)V

    return-void
.end method

.method public static writeEventNumber(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ODR "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 34
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->getCurrentEventNumber()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 33
    invoke-virtual {p1, p0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeComment(Ljava/lang/String;)V

    return-void
.end method
