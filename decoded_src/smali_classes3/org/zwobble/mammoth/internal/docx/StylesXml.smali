.class public Lorg/zwobble/mammoth/internal/docx/StylesXml;
.super Ljava/lang/Object;
.source "StylesXml.java"


# direct methods
.method public static synthetic $r8$lambda$40XIREACpUITUiG4-uND9V5zi3c(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;
    .locals 0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/StylesXml;->readStyle(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$dmzz2OSRTCAai2gz7Y6BugjR7-k(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;
    .locals 0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/StylesXml;->readNumberingStyle(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static isStyleType(Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/lang/String;)Z
    .locals 1

    .line 65
    const-string v0, "w:type"

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$styleElementsOfType$0(Ljava/lang/String;Lorg/zwobble/mammoth/internal/xml/XmlElement;)Z
    .locals 0

    .line 61
    invoke-static {p1, p0}, Lorg/zwobble/mammoth/internal/docx/StylesXml;->isStyleType(Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static readNumberingStyle(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ")",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/documents/NumberingStyle;",
            ">;"
        }
    .end annotation

    .line 47
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/StylesXml;->readStyleId(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/lang/String;

    move-result-object v0

    .line 48
    const-string v1, "w:pPr"

    .line 49
    invoke-virtual {p0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object p0

    const-string v1, "w:numPr"

    .line 50
    invoke-interface {p0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object p0

    const-string v1, "w:numId"

    .line 51
    invoke-interface {p0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object p0

    const-string v1, "w:val"

    .line 52
    invoke-interface {p0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    .line 53
    new-instance v1, Lorg/zwobble/mammoth/internal/documents/NumberingStyle;

    invoke-direct {v1, p0}, Lorg/zwobble/mammoth/internal/documents/NumberingStyle;-><init>(Ljava/util/Optional;)V

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Maps;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method private static readNumberingStyles(Lorg/zwobble/mammoth/internal/xml/XmlElementList;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElementList;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/documents/NumberingStyle;",
            ">;"
        }
    .end annotation

    .line 40
    const-string v0, "numbering"

    .line 41
    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/docx/StylesXml;->styleElementsOfType(Lorg/zwobble/mammoth/internal/xml/XmlElementList;Ljava/lang/String;)Ljava/lang/Iterable;

    move-result-object p0

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StylesXml$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/StylesXml$$ExternalSyntheticLambda1;-><init>()V

    .line 40
    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/util/Maps;->toMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private static readStyle(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ")",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;"
        }
    .end annotation

    .line 34
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/StylesXml;->readStyleId(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/lang/String;

    move-result-object v0

    .line 35
    const-string v1, "w:name"

    invoke-virtual {p0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object p0

    const-string v1, "w:val"

    invoke-interface {p0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    .line 36
    new-instance v1, Lorg/zwobble/mammoth/internal/documents/Style;

    invoke-direct {v1, v0, p0}, Lorg/zwobble/mammoth/internal/documents/Style;-><init>(Ljava/lang/String;Ljava/util/Optional;)V

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Maps;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method private static readStyleId(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/lang/String;
    .locals 1

    .line 57
    const-string v0, "w:styleId"

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readStyles(Lorg/zwobble/mammoth/internal/xml/XmlElementList;Ljava/lang/String;)Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElementList;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;"
        }
    .end annotation

    .line 28
    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StylesXml;->styleElementsOfType(Lorg/zwobble/mammoth/internal/xml/XmlElementList;Ljava/lang/String;)Ljava/lang/Iterable;

    move-result-object p0

    new-instance p1, Lorg/zwobble/mammoth/internal/docx/StylesXml$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lorg/zwobble/mammoth/internal/docx/StylesXml$$ExternalSyntheticLambda0;-><init>()V

    .line 27
    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->toMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static readStylesXmlElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/Styles;
    .locals 4

    .line 17
    const-string v0, "w:style"

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildren(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementList;

    move-result-object p0

    .line 18
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Styles;

    const-string v1, "paragraph"

    .line 19
    invoke-static {p0, v1}, Lorg/zwobble/mammoth/internal/docx/StylesXml;->readStyles(Lorg/zwobble/mammoth/internal/xml/XmlElementList;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "character"

    .line 20
    invoke-static {p0, v2}, Lorg/zwobble/mammoth/internal/docx/StylesXml;->readStyles(Lorg/zwobble/mammoth/internal/xml/XmlElementList;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    const-string v3, "table"

    .line 21
    invoke-static {p0, v3}, Lorg/zwobble/mammoth/internal/docx/StylesXml;->readStyles(Lorg/zwobble/mammoth/internal/xml/XmlElementList;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    .line 22
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/StylesXml;->readNumberingStyles(Lorg/zwobble/mammoth/internal/xml/XmlElementList;)Ljava/util/Map;

    move-result-object p0

    invoke-direct {v0, v1, v2, v3, p0}, Lorg/zwobble/mammoth/internal/docx/Styles;-><init>(Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)V

    return-object v0
.end method

.method private static styleElementsOfType(Lorg/zwobble/mammoth/internal/xml/XmlElementList;Ljava/lang/String;)Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElementList;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Iterable<",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ">;"
        }
    .end annotation

    .line 61
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StylesXml$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/internal/docx/StylesXml$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/util/Iterables;->lazyFilter(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method
