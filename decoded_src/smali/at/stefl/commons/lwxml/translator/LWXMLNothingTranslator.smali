.class public Lat/stefl/commons/lwxml/translator/LWXMLNothingTranslator;
.super Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;
.source "LWXMLNothingTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator<",
        "TC;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;-><init>()V

    return-void
.end method


# virtual methods
.method public translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public bridge synthetic translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 10
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLNothingTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public bridge synthetic translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 10
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLNothingTranslator;->translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public translateEndAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public bridge synthetic translateEndAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 10
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLNothingTranslator;->translateEndAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    new-instance p2, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {p2, p1}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    throw p2
.end method

.method public bridge synthetic translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 10
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLNothingTranslator;->translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 15
    invoke-static {p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    return-void
.end method

.method public bridge synthetic translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 10
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLNothingTranslator;->translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method
