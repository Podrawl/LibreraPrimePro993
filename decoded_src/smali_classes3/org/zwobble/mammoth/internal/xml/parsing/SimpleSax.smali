.class Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSax;
.super Ljava/lang/Object;
.source "SimpleSax.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static parseInputSource(Lorg/xml/sax/InputSource;Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;)V
    .locals 2

    .line 31
    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    const/4 v1, 0x1

    .line 32
    invoke-virtual {v0, v1}, Ljavax/xml/parsers/SAXParserFactory;->setNamespaceAware(Z)V

    .line 34
    :try_start_0
    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v0

    .line 35
    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParser;->getXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v0

    .line 36
    new-instance v1, Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSax$1;

    invoke-direct {v1, p1}, Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSax$1;-><init>(Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;)V

    invoke-interface {v0, v1}, Lorg/xml/sax/XMLReader;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    .line 59
    invoke-interface {v0, p0}, Lorg/xml/sax/XMLReader;->parse(Lorg/xml/sax/InputSource;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 63
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_1
    move-exception p0

    .line 61
    new-instance p1, Lorg/zwobble/mammoth/internal/util/PassThroughException;

    invoke-direct {p1, p0}, Lorg/zwobble/mammoth/internal/util/PassThroughException;-><init>(Ljava/io/IOException;)V

    throw p1
.end method

.method static parseStream(Ljava/io/InputStream;Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;)V
    .locals 1

    .line 23
    new-instance v0, Lorg/xml/sax/InputSource;

    invoke-direct {v0, p0}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/InputStream;)V

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSax;->parseInputSource(Lorg/xml/sax/InputSource;Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;)V

    return-void
.end method

.method static parseString(Ljava/lang/String;Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;)V
    .locals 2

    .line 27
    new-instance v0, Lorg/xml/sax/InputSource;

    new-instance v1, Ljava/io/StringReader;

    invoke-direct {v1, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/Reader;)V

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSax;->parseInputSource(Lorg/xml/sax/InputSource;Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;)V

    return-void
.end method
