.class public Lorg/zwobble/mammoth/internal/docx/OfficeXml;
.super Ljava/lang/Object;
.source "OfficeXml.java"


# static fields
.field private static final XML_NAMESPACES:Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 13
    invoke-static {}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;->builder()Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;

    move-result-object v0

    const-string v1, "w"

    const-string v2, "http://schemas.openxmlformats.org/wordprocessingml/2006/main"

    .line 14
    invoke-virtual {v0, v1, v2}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->put(Ljava/lang/String;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;

    move-result-object v0

    const-string v1, "wp"

    const-string v2, "http://schemas.openxmlformats.org/drawingml/2006/wordprocessingDrawing"

    .line 15
    invoke-virtual {v0, v1, v2}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->put(Ljava/lang/String;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;

    move-result-object v0

    const-string v1, "a"

    const-string v2, "http://schemas.openxmlformats.org/drawingml/2006/main"

    .line 16
    invoke-virtual {v0, v1, v2}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->put(Ljava/lang/String;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;

    move-result-object v0

    const-string v1, "pic"

    const-string v2, "http://schemas.openxmlformats.org/drawingml/2006/picture"

    .line 17
    invoke-virtual {v0, v1, v2}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->put(Ljava/lang/String;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;

    move-result-object v0

    const-string v1, "content-types"

    const-string v2, "http://schemas.openxmlformats.org/package/2006/content-types"

    .line 18
    invoke-virtual {v0, v1, v2}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->put(Ljava/lang/String;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;

    move-result-object v0

    const-string v1, "r"

    const-string v2, "http://schemas.openxmlformats.org/officeDocument/2006/relationships"

    .line 19
    invoke-virtual {v0, v1, v2}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->put(Ljava/lang/String;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;

    move-result-object v0

    const-string v1, "relationships"

    const-string v2, "http://schemas.openxmlformats.org/package/2006/relationships"

    .line 20
    invoke-virtual {v0, v1, v2}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->put(Ljava/lang/String;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;

    move-result-object v0

    const-string v1, "v"

    const-string v2, "urn:schemas-microsoft-com:vml"

    .line 21
    invoke-virtual {v0, v1, v2}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->put(Ljava/lang/String;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;

    move-result-object v0

    const-string v1, "mc"

    const-string v2, "http://schemas.openxmlformats.org/markup-compatibility/2006"

    .line 22
    invoke-virtual {v0, v1, v2}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->put(Ljava/lang/String;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;

    move-result-object v0

    const-string v1, "office-word"

    const-string v2, "urn:schemas-microsoft-com:office:word"

    .line 23
    invoke-virtual {v0, v1, v2}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->put(Ljava/lang/String;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;

    move-result-object v0

    .line 24
    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->build()Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

    move-result-object v0

    sput-object v0, Lorg/zwobble/mammoth/internal/docx/OfficeXml;->XML_NAMESPACES:Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lorg/zwobble/mammoth/internal/xml/XmlNode;)Ljava/util/List;
    .locals 0

    .line 12
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/OfficeXml;->collapseAlternateContent(Lorg/zwobble/mammoth/internal/xml/XmlNode;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static collapseAlternateContent(Lorg/zwobble/mammoth/internal/xml/XmlNode;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlNode;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/xml/XmlNode;",
            ">;"
        }
    .end annotation

    .line 32
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/OfficeXml$1;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/OfficeXml$1;-><init>()V

    invoke-interface {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlNode;->accept(Lorg/zwobble/mammoth/internal/xml/XmlNodeVisitor;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static parseXml(Ljava/io/InputStream;)Lorg/zwobble/mammoth/internal/xml/XmlElement;
    .locals 2

    .line 27
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;

    sget-object v1, Lorg/zwobble/mammoth/internal/docx/OfficeXml;->XML_NAMESPACES:Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;-><init>(Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;)V

    .line 28
    invoke-virtual {v0, p0}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;->parseStream(Ljava/io/InputStream;)Lorg/zwobble/mammoth/internal/xml/XmlElement;

    move-result-object p0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/OfficeXml;->collapseAlternateContent(Lorg/zwobble/mammoth/internal/xml/XmlNode;)Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/zwobble/mammoth/internal/xml/XmlElement;

    return-object p0
.end method
