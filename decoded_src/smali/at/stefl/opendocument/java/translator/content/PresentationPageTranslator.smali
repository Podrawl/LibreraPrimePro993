.class public Lat/stefl/opendocument/java/translator/content/PresentationPageTranslator;
.super Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator;
.source "PresentationPageTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator<",
        "Lat/stefl/opendocument/java/translator/context/PresentationTranslationContext;",
        ">;"
    }
.end annotation


# static fields
.field private static final CLASS_ATTRIBUTE:Ljava/lang/String; = "class"

.field private static final MASTER_PAGE_ATTRIBUTE:Ljava/lang/String;

.field private static final STYLE_ATTRIBUTE:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    sget-object v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->DRAW:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    invoke-virtual {v0}, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lat/stefl/opendocument/java/translator/content/PresentationPageTranslator;->STYLE_ATTRIBUTE:Ljava/lang/String;

    .line 17
    sget-object v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->MASTER_PAGE:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    .line 18
    invoke-virtual {v0}, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lat/stefl/opendocument/java/translator/content/PresentationPageTranslator;->MASTER_PAGE_ATTRIBUTE:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 23
    const-string v0, "div"

    invoke-direct {p0, v0}, Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator;-><init>(Ljava/lang/String;)V

    .line 25
    sget-object v0, Lat/stefl/opendocument/java/translator/content/PresentationPageTranslator;->STYLE_ATTRIBUTE:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/content/PresentationPageTranslator;->addParseAttribute(Ljava/lang/String;)V

    .line 26
    sget-object v0, Lat/stefl/opendocument/java/translator/content/PresentationPageTranslator;->MASTER_PAGE_ATTRIBUTE:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/content/PresentationPageTranslator;->addParseAttribute(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public addAttributeTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLSimpleAttributeTranslator;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lat/stefl/commons/lwxml/translator/LWXMLSimpleAttributeTranslator<",
            "-",
            "Lat/stefl/opendocument/java/translator/context/PresentationTranslationContext;",
            ">;)Z"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/PresentationTranslationContext;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    invoke-super {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 41
    invoke-virtual {p3}, Lat/stefl/opendocument/java/translator/context/PresentationTranslationContext;->getStyle()Lat/stefl/opendocument/java/translator/style/DocumentStyle;

    move-result-object p1

    .line 42
    sget-object p3, Lat/stefl/opendocument/java/translator/content/PresentationPageTranslator;->STYLE_ATTRIBUTE:Ljava/lang/String;

    invoke-virtual {p0, p3}, Lat/stefl/opendocument/java/translator/content/PresentationPageTranslator;->getCurrentParsedAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 43
    sget-object v0, Lat/stefl/opendocument/java/translator/content/PresentationPageTranslator;->MASTER_PAGE_ATTRIBUTE:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/content/PresentationPageTranslator;->getCurrentParsedAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    .line 45
    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 46
    invoke-virtual {p1, v0}, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->getStyleReference(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    .line 47
    invoke-virtual {p1, p3}, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->getStyleReference(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v0

    .line 45
    const-string p1, " "

    invoke-static {p1, v1}, Lat/stefl/commons/util/string/StringUtil;->concateNotNull(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 48
    const-string p3, "class"

    invoke-virtual {p2, p3, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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
    check-cast p3, Lat/stefl/opendocument/java/translator/context/PresentationTranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/PresentationPageTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/PresentationTranslationContext;)V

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

    .line 13
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    check-cast p3, Lat/stefl/opendocument/java/translator/context/PresentationTranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/PresentationPageTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/PresentationTranslationContext;)V

    return-void
.end method
