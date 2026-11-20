.class public Lorg/zwobble/mammoth/internal/docx/NumberingXml;
.super Ljava/lang/Object;
.source "NumberingXml.java"


# direct methods
.method public static synthetic $r8$lambda$VZ8ifoX9HDTl5HLjKRVuGOojWrg(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;
    .locals 0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/NumberingXml;->readNum(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$feW61ue0gHWI_rnJq9ibBbuA17A(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;
    .locals 0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/NumberingXml;->readAbstractNumLevel(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ol7iyMtzoulpJmTnXtYU8xqiUyM(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;
    .locals 0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/NumberingXml;->readAbstractNum(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static readAbstractNum(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ")",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;",
            ">;"
        }
    .end annotation

    .line 25
    const-string v0, "w:abstractNumId"

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 26
    new-instance v1, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;

    .line 27
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/NumberingXml;->readAbstractNumLevels(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map;

    move-result-object v2

    const-string v3, "w:numStyleLink"

    .line 28
    invoke-virtual {p0, v3}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object p0

    const-string v3, "w:val"

    invoke-interface {p0, v3}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    invoke-direct {v1, v2, p0}, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;-><init>(Ljava/util/Map;Ljava/util/Optional;)V

    .line 30
    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Maps;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method private static readAbstractNumLevel(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ")",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;",
            ">;"
        }
    .end annotation

    .line 38
    const-string v0, "w:ilvl"

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 39
    const-string v1, "w:numFmt"

    invoke-virtual {p0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object v1

    const-string v2, "w:val"

    invoke-interface {v1, v2}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v1

    .line 40
    const-string v3, "bullet"

    invoke-static {v3}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/Optional;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 41
    const-string v3, "w:pStyle"

    invoke-virtual {p0, v3}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object p0

    invoke-interface {p0, v2}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    .line 42
    new-instance v2, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;

    invoke-direct {v2, v0, v1, p0}, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;-><init>(Ljava/lang/String;ZLjava/util/Optional;)V

    invoke-static {v0, v2}, Lorg/zwobble/mammoth/internal/util/Maps;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method private static readAbstractNumLevels(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;",
            ">;"
        }
    .end annotation

    .line 34
    const-string v0, "w:lvl"

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildren(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementList;

    move-result-object p0

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/NumberingXml$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/NumberingXml$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/util/Maps;->toMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private static readAbstractNums(Lorg/zwobble/mammoth/internal/xml/XmlElementList;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElementList;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;",
            ">;"
        }
    .end annotation

    .line 20
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/NumberingXml$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/NumberingXml$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/util/Maps;->toMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private static readNum(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ")",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/docx/Numbering$Num;",
            ">;"
        }
    .end annotation

    .line 51
    const-string v0, "w:numId"

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 52
    const-string v1, "w:abstractNumId"

    invoke-virtual {p0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object p0

    const-string v1, "w:val"

    invoke-interface {p0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    .line 53
    new-instance v1, Lorg/zwobble/mammoth/internal/docx/Numbering$Num;

    invoke-direct {v1, p0}, Lorg/zwobble/mammoth/internal/docx/Numbering$Num;-><init>(Ljava/util/Optional;)V

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Maps;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public static readNumberingXmlElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;Lorg/zwobble/mammoth/internal/docx/Styles;)Lorg/zwobble/mammoth/internal/docx/Numbering;
    .locals 2

    .line 14
    const-string v0, "w:abstractNum"

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildren(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementList;

    move-result-object v0

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/docx/NumberingXml;->readAbstractNums(Lorg/zwobble/mammoth/internal/xml/XmlElementList;)Ljava/util/Map;

    move-result-object v0

    .line 15
    const-string v1, "w:num"

    invoke-virtual {p0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildren(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementList;

    move-result-object p0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/NumberingXml;->readNums(Lorg/zwobble/mammoth/internal/xml/XmlElementList;)Ljava/util/Map;

    move-result-object p0

    .line 16
    new-instance v1, Lorg/zwobble/mammoth/internal/docx/Numbering;

    invoke-direct {v1, v0, p0, p1}, Lorg/zwobble/mammoth/internal/docx/Numbering;-><init>(Ljava/util/Map;Ljava/util/Map;Lorg/zwobble/mammoth/internal/docx/Styles;)V

    return-object v1
.end method

.method private static readNums(Lorg/zwobble/mammoth/internal/xml/XmlElementList;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElementList;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/docx/Numbering$Num;",
            ">;"
        }
    .end annotation

    .line 46
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/NumberingXml$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/NumberingXml$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/util/Maps;->toMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method
