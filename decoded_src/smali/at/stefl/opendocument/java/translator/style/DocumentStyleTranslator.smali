.class public abstract Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;
.super Ljava/lang/Object;
.source "DocumentStyleTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lat/stefl/opendocument/java/translator/style/DocumentStyle;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final DOCUMENT_STYLE_ELEMENT_NAME:Ljava/lang/String; = "office:styles"

.field private static final GENERAL_STYLE_NAME:Ljava/lang/String; = "style:style"


# instance fields
.field private elementTranslatorMap:Lat/stefl/commons/io/StreamableStringMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/io/StreamableStringMap<",
            "Lat/stefl/opendocument/java/translator/style/StyleElementTranslator<",
            "-TT;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Lat/stefl/commons/io/StreamableStringMap;

    invoke-direct {v0}, Lat/stefl/commons/io/StreamableStringMap;-><init>()V

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;->elementTranslatorMap:Lat/stefl/commons/io/StreamableStringMap;

    .line 25
    new-instance v0, Lat/stefl/opendocument/java/translator/style/GeneralStyleElementTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/style/GeneralStyleElementTranslator;-><init>()V

    const-string v1, "style:style"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/opendocument/java/translator/style/StyleElementTranslator;)V

    return-void
.end method


# virtual methods
.method public addElementTranslator(Ljava/lang/String;Lat/stefl/opendocument/java/translator/style/StyleElementTranslator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lat/stefl/opendocument/java/translator/style/StyleElementTranslator<",
            "-TT;>;)V"
        }
    .end annotation

    .line 31
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;->elementTranslatorMap:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0, p1, p2}, Lat/stefl/commons/io/StreamableStringMap;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public abstract newDocumentStyle(Lat/stefl/opendocument/java/css/StyleSheetWriter;)Lat/stefl/opendocument/java/translator/style/DocumentStyle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/opendocument/java/css/StyleSheetWriter;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public removeElementTranslator(Ljava/lang/String;)V
    .locals 1

    .line 38
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;->elementTranslatorMap:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0, p1}, Lat/stefl/commons/io/StreamableStringMap;->remove(Ljava/lang/String;)Ljava/lang/Object;

    return-void
.end method

.method public translate(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/opendocument/java/translator/style/DocumentStyle;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLReader;",
            "TT;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;

    invoke-direct {v0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 61
    :cond_0
    :goto_0
    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object p1

    .line 63
    sget-object v1, Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result p1

    aget p1, v1, p1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    goto :goto_0

    :cond_1
    return-void

    .line 65
    :cond_2
    iget-object p1, p0, Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;->elementTranslatorMap:Lat/stefl/commons/io/StreamableStringMap;

    .line 66
    invoke-virtual {p1, v0}, Lat/stefl/commons/io/StreamableStringMap;->match(Ljava/io/Reader;)Lat/stefl/commons/util/collection/OrderedPair;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 69
    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->getElementReader()Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    move-result-object v1

    .line 72
    invoke-virtual {p1}, Lat/stefl/commons/util/collection/OrderedPair;->getElement2()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lat/stefl/opendocument/java/translator/style/StyleElementTranslator;

    .line 73
    invoke-virtual {p1, v1, p2}, Lat/stefl/opendocument/java/translator/style/StyleElementTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/opendocument/java/translator/style/DocumentStyle;)V

    goto :goto_0
.end method

.method public translate(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/opendocument/java/translator/style/DocumentStyle;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/opendocument/java/odf/OpenDocument;",
            "TT;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/OpenDocument;->getStyles()Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 48
    :try_start_0
    const-string p1, "office:styles"

    invoke-static {v0, p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushUntilStartElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)V

    .line 49
    invoke-virtual {p0, v0, p2}, Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/opendocument/java/translator/style/DocumentStyle;)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->close()V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->close()V

    .line 54
    throw p1

    .line 53
    :catch_0
    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->close()V

    return-void
.end method
