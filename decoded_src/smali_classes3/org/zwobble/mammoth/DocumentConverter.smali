.class public Lorg/zwobble/mammoth/DocumentConverter;
.super Ljava/lang/Object;
.source "DocumentConverter.java"


# instance fields
.field private final options:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    sget-object v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->DEFAULT:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    invoke-direct {p0, v0}, Lorg/zwobble/mammoth/DocumentConverter;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)V

    return-void
.end method

.method private constructor <init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lorg/zwobble/mammoth/DocumentConverter;->options:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    return-void
.end method


# virtual methods
.method public addStyleMap(Ljava/lang/String;)Lorg/zwobble/mammoth/DocumentConverter;
    .locals 2

    .line 44
    new-instance v0, Lorg/zwobble/mammoth/DocumentConverter;

    iget-object v1, p0, Lorg/zwobble/mammoth/DocumentConverter;->options:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    invoke-virtual {v1, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->addStyleMap(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/DocumentConverter;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)V

    return-object v0
.end method

.method public convertToHtml(Ljava/io/File;)Lorg/zwobble/mammoth/Result;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Lorg/zwobble/mammoth/Result<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    new-instance v0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;

    iget-object v1, p0, Lorg/zwobble/mammoth/DocumentConverter;->options:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)V

    invoke-virtual {v0, p1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->convertToHtml(Ljava/io/File;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/results/InternalResult;->toResult()Lorg/zwobble/mammoth/Result;

    move-result-object p1

    return-object p1
.end method

.method public convertToHtml(Ljava/io/InputStream;)Lorg/zwobble/mammoth/Result;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")",
            "Lorg/zwobble/mammoth/Result<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    new-instance v0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;

    iget-object v1, p0, Lorg/zwobble/mammoth/DocumentConverter;->options:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)V

    invoke-virtual {v0, p1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->convertToHtml(Ljava/io/InputStream;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/results/InternalResult;->toResult()Lorg/zwobble/mammoth/Result;

    move-result-object p1

    return-object p1
.end method

.method public disableDefaultStyleMap()Lorg/zwobble/mammoth/DocumentConverter;
    .locals 2

    .line 52
    new-instance v0, Lorg/zwobble/mammoth/DocumentConverter;

    iget-object v1, p0, Lorg/zwobble/mammoth/DocumentConverter;->options:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    invoke-virtual {v1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableDefaultStyleMap()Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/DocumentConverter;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)V

    return-object v0
.end method

.method public disableEmbeddedStyleMap()Lorg/zwobble/mammoth/DocumentConverter;
    .locals 2

    .line 60
    new-instance v0, Lorg/zwobble/mammoth/DocumentConverter;

    iget-object v1, p0, Lorg/zwobble/mammoth/DocumentConverter;->options:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    invoke-virtual {v1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->disableEmbeddedStyleMap()Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/DocumentConverter;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)V

    return-object v0
.end method

.method public extractRawText(Ljava/io/File;)Lorg/zwobble/mammoth/Result;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Lorg/zwobble/mammoth/Result<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    new-instance v0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;

    iget-object v1, p0, Lorg/zwobble/mammoth/DocumentConverter;->options:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)V

    invoke-virtual {v0, p1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->extractRawText(Ljava/io/File;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/results/InternalResult;->toResult()Lorg/zwobble/mammoth/Result;

    move-result-object p1

    return-object p1
.end method

.method public extractRawText(Ljava/io/InputStream;)Lorg/zwobble/mammoth/Result;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")",
            "Lorg/zwobble/mammoth/Result<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    new-instance v0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;

    iget-object v1, p0, Lorg/zwobble/mammoth/DocumentConverter;->options:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)V

    invoke-virtual {v0, p1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->extractRawText(Ljava/io/InputStream;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/results/InternalResult;->toResult()Lorg/zwobble/mammoth/Result;

    move-result-object p1

    return-object p1
.end method

.method public idPrefix(Ljava/lang/String;)Lorg/zwobble/mammoth/DocumentConverter;
    .locals 2

    .line 28
    new-instance v0, Lorg/zwobble/mammoth/DocumentConverter;

    iget-object v1, p0, Lorg/zwobble/mammoth/DocumentConverter;->options:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    invoke-virtual {v1, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->idPrefix(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/DocumentConverter;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)V

    return-object v0
.end method

.method public imageConverter(Lorg/zwobble/mammoth/images/ImageConverter$ImgElement;)Lorg/zwobble/mammoth/DocumentConverter;
    .locals 2

    .line 68
    new-instance v0, Lorg/zwobble/mammoth/DocumentConverter;

    iget-object v1, p0, Lorg/zwobble/mammoth/DocumentConverter;->options:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    invoke-virtual {v1, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->imageConverter(Lorg/zwobble/mammoth/images/ImageConverter$ImgElement;)Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/DocumentConverter;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)V

    return-object v0
.end method

.method public preserveEmptyParagraphs()Lorg/zwobble/mammoth/DocumentConverter;
    .locals 2

    .line 36
    new-instance v0, Lorg/zwobble/mammoth/DocumentConverter;

    iget-object v1, p0, Lorg/zwobble/mammoth/DocumentConverter;->options:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    invoke-virtual {v1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->preserveEmptyParagraphs()Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/DocumentConverter;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)V

    return-object v0
.end method
