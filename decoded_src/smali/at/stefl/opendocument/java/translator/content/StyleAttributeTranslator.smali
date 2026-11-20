.class public Lat/stefl/opendocument/java/translator/content/StyleAttributeTranslator;
.super Ljava/lang/Object;
.source "StyleAttributeTranslator.java"

# interfaces
.implements Lat/stefl/commons/lwxml/translator/LWXMLComplexAttributeTranslator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lat/stefl/commons/lwxml/translator/LWXMLComplexAttributeTranslator<",
        "Lat/stefl/opendocument/java/translator/context/TranslationContext;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static translate(Ljava/lang/String;Lat/stefl/opendocument/java/translator/style/DocumentStyle;)Lat/stefl/commons/lwxml/LWXMLAttribute;
    .locals 1

    .line 17
    invoke-virtual {p1, p0}, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->getStyleReference(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 20
    :cond_0
    new-instance p1, Lat/stefl/commons/lwxml/LWXMLAttribute;

    const-string v0, "class"

    invoke-direct {p1, v0, p0}, Lat/stefl/commons/lwxml/LWXMLAttribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method


# virtual methods
.method public translate(Ljava/util/Map;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "Lat/stefl/opendocument/java/translator/context/TranslationContext;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 27
    :cond_0
    invoke-virtual {p3}, Lat/stefl/opendocument/java/translator/context/TranslationContext;->getStyle()Lat/stefl/opendocument/java/translator/style/DocumentStyle;

    move-result-object p3

    .line 29
    const-string v0, "class"

    const-string v1, ""

    invoke-virtual {p2, v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 33
    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 34
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p3, v0}, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->getStyleReference(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    .line 38
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 40
    :cond_2
    invoke-virtual {p2, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    .line 41
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_3

    :goto_1
    return-void

    .line 42
    :cond_3
    const-string v0, " "

    invoke-virtual {p2, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public bridge synthetic translate(Ljava/util/Map;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 13
    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/StyleAttributeTranslator;->translate(Ljava/util/Map;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
.end method
