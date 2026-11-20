.class public Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;
.super Ljava/lang/Object;
.source "DocumentToHtmlOptions.java"


# static fields
.field public static final DEFAULT:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;


# instance fields
.field private final disableDefaultStyleMap:Z

.field private final disableEmbeddedStyleMap:Z

.field private final embeddedStyleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

.field private final idPrefix:Ljava/lang/String;

.field private final imageConverter:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

.field private final preserveEmptyParagraphs:Z

.field private final styleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 12
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    sget-object v3, Lorg/zwobble/mammoth/internal/styles/StyleMap;->EMPTY:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    sget-object v4, Lorg/zwobble/mammoth/internal/styles/StyleMap;->EMPTY:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    new-instance v1, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions$$ExternalSyntheticLambda0;-><init>()V

    .line 19
    invoke-static {v1}, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;->imgElement(Lorg/zwobble/mammoth/images/ImageConverter$ImgElement;)Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    move-result-object v7

    const-string v1, ""

    const/4 v2, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v7}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;-><init>(Ljava/lang/String;ZLorg/zwobble/mammoth/internal/styles/StyleMap;Lorg/zwobble/mammoth/internal/styles/StyleMap;ZZLorg/zwobble/mammoth/internal/conversion/InternalImageConverter;)V

    sput-object v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->DEFAULT:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZLorg/zwobble/mammoth/internal/styles/StyleMap;Lorg/zwobble/mammoth/internal/styles/StyleMap;ZZLorg/zwobble/mammoth/internal/conversion/InternalImageConverter;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->idPrefix:Ljava/lang/String;

    .line 45
    iput-boolean p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->preserveEmptyParagraphs:Z

    .line 46
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->styleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    .line 47
    iput-object p4, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->embeddedStyleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    .line 48
    iput-boolean p5, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableDefaultStyleMap:Z

    .line 49
    iput-boolean p6, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableEmbeddedStyleMap:Z

    .line 50
    iput-object p7, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->imageConverter:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    return-void
.end method

.method static synthetic lambda$static$0(Lorg/zwobble/mammoth/images/Image;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions$$ExternalSyntheticLambda1;-><init>(Lorg/zwobble/mammoth/images/Image;)V

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/Base64Encoding;->streamToBase64(Lorg/zwobble/mammoth/internal/util/SupplierWithException;)Ljava/lang/String;

    move-result-object v0

    .line 21
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "data:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0}, Lorg/zwobble/mammoth/images/Image;->getContentType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ";base64,"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 22
    const-string v0, "src"

    invoke-static {v0, p0}, Lorg/zwobble/mammoth/internal/util/Maps;->map(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public addEmbeddedStyleMap(Lorg/zwobble/mammoth/internal/styles/StyleMap;)Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;
    .locals 8

    .line 78
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->idPrefix:Ljava/lang/String;

    iget-boolean v2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->preserveEmptyParagraphs:Z

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->styleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    iget-boolean v5, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableDefaultStyleMap:Z

    iget-boolean v6, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableEmbeddedStyleMap:Z

    iget-object v7, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->imageConverter:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    move-object v4, p1

    invoke-direct/range {v0 .. v7}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;-><init>(Ljava/lang/String;ZLorg/zwobble/mammoth/internal/styles/StyleMap;Lorg/zwobble/mammoth/internal/styles/StyleMap;ZZLorg/zwobble/mammoth/internal/conversion/InternalImageConverter;)V

    return-object v0
.end method

.method public addStyleMap(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;
    .locals 0

    .line 62
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/styles/parsing/StyleMapParser;->parse(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->addStyleMap(Lorg/zwobble/mammoth/internal/styles/StyleMap;)Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    move-result-object p1

    return-object p1
.end method

.method public addStyleMap(Lorg/zwobble/mammoth/internal/styles/StyleMap;)Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;
    .locals 8

    .line 66
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->idPrefix:Ljava/lang/String;

    iget-boolean v2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->preserveEmptyParagraphs:Z

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->styleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    invoke-virtual {v3, p1}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->update(Lorg/zwobble/mammoth/internal/styles/StyleMap;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object v3

    iget-object v4, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->embeddedStyleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    iget-boolean v5, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableDefaultStyleMap:Z

    iget-boolean v6, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableEmbeddedStyleMap:Z

    iget-object v7, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->imageConverter:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    invoke-direct/range {v0 .. v7}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;-><init>(Ljava/lang/String;ZLorg/zwobble/mammoth/internal/styles/StyleMap;Lorg/zwobble/mammoth/internal/styles/StyleMap;ZZLorg/zwobble/mammoth/internal/conversion/InternalImageConverter;)V

    return-object v0
.end method

.method public disableDefaultStyleMap()Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;
    .locals 8

    .line 70
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->idPrefix:Ljava/lang/String;

    iget-boolean v2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->preserveEmptyParagraphs:Z

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->styleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    iget-object v4, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->embeddedStyleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    iget-boolean v6, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableEmbeddedStyleMap:Z

    iget-object v7, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->imageConverter:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    const/4 v5, 0x1

    invoke-direct/range {v0 .. v7}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;-><init>(Ljava/lang/String;ZLorg/zwobble/mammoth/internal/styles/StyleMap;Lorg/zwobble/mammoth/internal/styles/StyleMap;ZZLorg/zwobble/mammoth/internal/conversion/InternalImageConverter;)V

    return-object v0
.end method

.method public disableEmbeddedStyleMap()Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;
    .locals 8

    .line 74
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->idPrefix:Ljava/lang/String;

    iget-boolean v2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->preserveEmptyParagraphs:Z

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->styleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    iget-object v4, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->embeddedStyleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    iget-boolean v5, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableDefaultStyleMap:Z

    const/4 v6, 0x1

    iget-object v7, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->imageConverter:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    invoke-direct/range {v0 .. v7}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;-><init>(Ljava/lang/String;ZLorg/zwobble/mammoth/internal/styles/StyleMap;Lorg/zwobble/mammoth/internal/styles/StyleMap;ZZLorg/zwobble/mammoth/internal/conversion/InternalImageConverter;)V

    return-object v0
.end method

.method public idPrefix()Ljava/lang/String;
    .locals 1

    .line 94
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->idPrefix:Ljava/lang/String;

    return-object v0
.end method

.method public idPrefix(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;
    .locals 8

    .line 54
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    iget-boolean v2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->preserveEmptyParagraphs:Z

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->styleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    iget-object v4, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->embeddedStyleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    iget-boolean v5, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableDefaultStyleMap:Z

    iget-boolean v6, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableEmbeddedStyleMap:Z

    iget-object v7, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->imageConverter:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;-><init>(Ljava/lang/String;ZLorg/zwobble/mammoth/internal/styles/StyleMap;Lorg/zwobble/mammoth/internal/styles/StyleMap;ZZLorg/zwobble/mammoth/internal/conversion/InternalImageConverter;)V

    return-object v0
.end method

.method public imageConverter(Lorg/zwobble/mammoth/images/ImageConverter$ImgElement;)Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;
    .locals 8

    .line 82
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->idPrefix:Ljava/lang/String;

    iget-boolean v2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->preserveEmptyParagraphs:Z

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->styleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    iget-object v4, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->embeddedStyleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    iget-boolean v5, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableDefaultStyleMap:Z

    iget-boolean v6, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableEmbeddedStyleMap:Z

    .line 89
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;->imgElement(Lorg/zwobble/mammoth/images/ImageConverter$ImgElement;)Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    move-result-object v7

    invoke-direct/range {v0 .. v7}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;-><init>(Ljava/lang/String;ZLorg/zwobble/mammoth/internal/styles/StyleMap;Lorg/zwobble/mammoth/internal/styles/StyleMap;ZZLorg/zwobble/mammoth/internal/conversion/InternalImageConverter;)V

    return-object v0
.end method

.method public imageConverter()Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;
    .locals 1

    .line 114
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->imageConverter:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    return-object v0
.end method

.method public preserveEmptyParagraphs()Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;
    .locals 8

    .line 58
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->idPrefix:Ljava/lang/String;

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->styleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    iget-object v4, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->embeddedStyleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    iget-boolean v5, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableDefaultStyleMap:Z

    iget-boolean v6, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableEmbeddedStyleMap:Z

    iget-object v7, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->imageConverter:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    const/4 v2, 0x1

    invoke-direct/range {v0 .. v7}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;-><init>(Ljava/lang/String;ZLorg/zwobble/mammoth/internal/styles/StyleMap;Lorg/zwobble/mammoth/internal/styles/StyleMap;ZZLorg/zwobble/mammoth/internal/conversion/InternalImageConverter;)V

    return-object v0
.end method

.method public shouldPreserveEmptyParagraphs()Z
    .locals 1

    .line 98
    iget-boolean v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->preserveEmptyParagraphs:Z

    return v0
.end method

.method public styleMap()Lorg/zwobble/mammoth/internal/styles/StyleMap;
    .locals 2

    .line 102
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->EMPTY:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    .line 103
    iget-boolean v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableDefaultStyleMap:Z

    if-nez v1, :cond_0

    .line 104
    sget-object v1, Lorg/zwobble/mammoth/internal/styles/DefaultStyles;->DEFAULT_STYLE_MAP:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    invoke-virtual {v0, v1}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->update(Lorg/zwobble/mammoth/internal/styles/StyleMap;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object v0

    .line 106
    :cond_0
    iget-boolean v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableEmbeddedStyleMap:Z

    if-nez v1, :cond_1

    .line 107
    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->embeddedStyleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    invoke-virtual {v0, v1}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->update(Lorg/zwobble/mammoth/internal/styles/StyleMap;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object v0

    .line 109
    :cond_1
    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->styleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    invoke-virtual {v0, v1}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->update(Lorg/zwobble/mammoth/internal/styles/StyleMap;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object v0

    return-object v0
.end method
