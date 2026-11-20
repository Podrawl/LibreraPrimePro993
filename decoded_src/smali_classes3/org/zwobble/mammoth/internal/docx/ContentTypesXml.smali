.class public Lorg/zwobble/mammoth/internal/docx/ContentTypesXml;
.super Ljava/lang/Object;
.source "ContentTypesXml.java"


# direct methods
.method public static synthetic $r8$lambda$fJVTlUdEw6TSjed3xqWzkfCB4jE(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;
    .locals 0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/ContentTypesXml;->readOverride(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$zd9QqxWIfPRP8eD3zuB4Bn_csf4(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;
    .locals 0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/ContentTypesXml;->readDefault(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static readContentTypesXmlElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ContentTypes;
    .locals 3

    .line 14
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/ContentTypes;

    const-string v1, "content-types:Default"

    .line 15
    invoke-virtual {p0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildren(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementList;

    move-result-object v1

    invoke-static {v1}, Lorg/zwobble/mammoth/internal/docx/ContentTypesXml;->readDefaults(Lorg/zwobble/mammoth/internal/xml/XmlElementList;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "content-types:Override"

    .line 16
    invoke-virtual {p0, v2}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildren(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementList;

    move-result-object p0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/ContentTypesXml;->readOverrides(Lorg/zwobble/mammoth/internal/xml/XmlElementList;)Ljava/util/Map;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lorg/zwobble/mammoth/internal/docx/ContentTypes;-><init>(Ljava/util/Map;Ljava/util/Map;)V

    return-object v0
.end method

.method private static readDefault(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ")",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 24
    const-string v0, "Extension"

    .line 25
    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ContentType"

    .line 26
    invoke-virtual {p0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 24
    invoke-static {v0, p0}, Lorg/zwobble/mammoth/internal/util/Maps;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method private static readDefaults(Lorg/zwobble/mammoth/internal/xml/XmlElementList;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElementList;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 20
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/ContentTypesXml$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/ContentTypesXml$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/util/Maps;->toMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private static readOverride(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ")",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 34
    const-string v0, "PartName"

    .line 35
    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2f

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Strings;->trimLeft(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ContentType"

    .line 36
    invoke-virtual {p0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 34
    invoke-static {v0, p0}, Lorg/zwobble/mammoth/internal/util/Maps;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method private static readOverrides(Lorg/zwobble/mammoth/internal/xml/XmlElementList;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElementList;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 30
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/ContentTypesXml$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/ContentTypesXml$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/util/Maps;->toMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method
