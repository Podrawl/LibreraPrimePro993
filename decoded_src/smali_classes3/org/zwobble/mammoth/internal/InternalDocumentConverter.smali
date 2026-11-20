.class public Lorg/zwobble/mammoth/internal/InternalDocumentConverter;
.super Ljava/lang/Object;
.source "InternalDocumentConverter.java"


# instance fields
.field private final options:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;


# direct methods
.method public constructor <init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->options:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    return-void
.end method

.method private convertToHtml(Ljava/util/Optional;Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Ljava/nio/file/Path;",
            ">;",
            "Lorg/zwobble/mammoth/internal/archives/Archive;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 45
    invoke-direct {p0, p2}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->readEmbeddedStyleMap(Lorg/zwobble/mammoth/internal/archives/Archive;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda15;

    invoke-direct {v1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda15;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    .line 46
    iget-object v1, p0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->options:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda1;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)V

    invoke-virtual {v0, v2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->options:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;

    .line 48
    invoke-static {p1, p2}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->readDocument(Ljava/util/Optional;Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    new-instance p2, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda2;

    invoke-direct {p2, v0}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda2;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)V

    .line 49
    invoke-virtual {p1, p2}, Lorg/zwobble/mammoth/internal/results/InternalResult;->flatMap(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    new-instance p2, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda3;

    invoke-direct {p2}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda3;-><init>()V

    .line 50
    invoke-virtual {p1, p2}, Lorg/zwobble/mammoth/internal/results/InternalResult;->map(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    new-instance p2, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda4;

    invoke-direct {p2}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda4;-><init>()V

    .line 51
    invoke-virtual {p1, p2}, Lorg/zwobble/mammoth/internal/results/InternalResult;->map(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    new-instance p2, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda5;

    invoke-direct {p2}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda5;-><init>()V

    .line 52
    invoke-virtual {p1, p2}, Lorg/zwobble/mammoth/internal/results/InternalResult;->map(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method

.method private extractRawText(Ljava/util/Optional;Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Ljava/nio/file/Path;",
            ">;",
            "Lorg/zwobble/mammoth/internal/archives/Archive;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 72
    invoke-static {p1, p2}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->readDocument(Ljava/util/Optional;Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    new-instance p2, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda6;

    invoke-direct {p2}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda6;-><init>()V

    .line 73
    invoke-virtual {p1, p2}, Lorg/zwobble/mammoth/internal/results/InternalResult;->map(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$convertToHtml$4(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;Lorg/zwobble/mammoth/internal/documents/Document;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 0

    .line 49
    invoke-static {p1, p0}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->convertToHtml(Lorg/zwobble/mammoth/internal/documents/Document;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$readEmbeddedStyleMap$5(Lorg/zwobble/mammoth/internal/archives/Archive;)Ljava/util/Optional;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/EmbeddedStyleMap;->readStyleMap(Lorg/zwobble/mammoth/internal/archives/Archive;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method private readEmbeddedStyleMap(Lorg/zwobble/mammoth/internal/archives/Archive;)Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/archives/Archive;",
            ")",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 56
    new-instance v0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda0;-><init>(Lorg/zwobble/mammoth/internal/archives/Archive;)V

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/PassThroughException;->wrap(Lorg/zwobble/mammoth/internal/util/SupplierWithException;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Optional;

    return-object p1
.end method

.method private static withDocxFile(Ljava/io/File;Ljava/util/function/Function;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/File;",
            "Ljava/util/function/Function<",
            "Lorg/zwobble/mammoth/internal/archives/Archive;",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    new-instance v0, Lorg/zwobble/mammoth/internal/archives/ZippedArchive;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/archives/ZippedArchive;-><init>(Ljava/io/File;)V

    .line 78
    :try_start_0
    invoke-interface {p1, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 79
    invoke-interface {v0}, Lorg/zwobble/mammoth/internal/archives/Archive;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 77
    :try_start_1
    invoke-interface {v0}, Lorg/zwobble/mammoth/internal/archives/Archive;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method private static withDocxFile(Ljava/io/InputStream;Ljava/util/function/Function;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/InputStream;",
            "Ljava/util/function/Function<",
            "Lorg/zwobble/mammoth/internal/archives/Archive;",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;->fromStream(Ljava/io/InputStream;)Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;

    move-result-object p0

    .line 84
    :try_start_0
    invoke-interface {p1, p0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    .line 85
    invoke-interface {p0}, Lorg/zwobble/mammoth/internal/archives/Archive;->close()V

    :cond_0
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_1

    .line 83
    :try_start_1
    invoke-interface {p0}, Lorg/zwobble/mammoth/internal/archives/Archive;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1
.end method


# virtual methods
.method public convertToHtml(Ljava/io/File;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    new-instance v0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0, p1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda13;-><init>(Lorg/zwobble/mammoth/internal/InternalDocumentConverter;Ljava/io/File;)V

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/PassThroughException;->unwrap(Lorg/zwobble/mammoth/internal/util/SupplierWithException;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/results/InternalResult;

    return-object p1
.end method

.method public convertToHtml(Ljava/io/InputStream;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    new-instance v0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0, p1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda14;-><init>(Lorg/zwobble/mammoth/internal/InternalDocumentConverter;Ljava/io/InputStream;)V

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/PassThroughException;->unwrap(Lorg/zwobble/mammoth/internal/util/SupplierWithException;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/results/InternalResult;

    return-object p1
.end method

.method public extractRawText(Ljava/io/File;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    new-instance v0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda7;-><init>(Lorg/zwobble/mammoth/internal/InternalDocumentConverter;Ljava/io/File;)V

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/PassThroughException;->unwrap(Lorg/zwobble/mammoth/internal/util/SupplierWithException;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/results/InternalResult;

    return-object p1
.end method

.method public extractRawText(Ljava/io/InputStream;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    new-instance v0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda11;-><init>(Lorg/zwobble/mammoth/internal/InternalDocumentConverter;Ljava/io/InputStream;)V

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/PassThroughException;->unwrap(Lorg/zwobble/mammoth/internal/util/SupplierWithException;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/results/InternalResult;

    return-object p1
.end method

.method synthetic lambda$convertToHtml$0$org-zwobble-mammoth-internal-InternalDocumentConverter(Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 1

    .line 35
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->convertToHtml(Ljava/util/Optional;Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$convertToHtml$1$org-zwobble-mammoth-internal-InternalDocumentConverter(Ljava/io/InputStream;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    new-instance v0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda10;-><init>(Lorg/zwobble/mammoth/internal/InternalDocumentConverter;)V

    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->withDocxFile(Ljava/io/InputStream;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/results/InternalResult;

    return-object p1
.end method

.method synthetic lambda$convertToHtml$2$org-zwobble-mammoth-internal-InternalDocumentConverter(Ljava/io/File;Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 0

    .line 41
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->convertToHtml(Ljava/util/Optional;Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$convertToHtml$3$org-zwobble-mammoth-internal-InternalDocumentConverter(Ljava/io/File;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    new-instance v0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda12;-><init>(Lorg/zwobble/mammoth/internal/InternalDocumentConverter;Ljava/io/File;)V

    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->withDocxFile(Ljava/io/File;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/results/InternalResult;

    return-object p1
.end method

.method synthetic lambda$extractRawText$6$org-zwobble-mammoth-internal-InternalDocumentConverter(Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 1

    .line 62
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->extractRawText(Ljava/util/Optional;Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$extractRawText$7$org-zwobble-mammoth-internal-InternalDocumentConverter(Ljava/io/InputStream;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    new-instance v0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda9;-><init>(Lorg/zwobble/mammoth/internal/InternalDocumentConverter;)V

    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->withDocxFile(Ljava/io/InputStream;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/results/InternalResult;

    return-object p1
.end method

.method synthetic lambda$extractRawText$8$org-zwobble-mammoth-internal-InternalDocumentConverter(Ljava/io/File;Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 0

    .line 68
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->extractRawText(Ljava/util/Optional;Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$extractRawText$9$org-zwobble-mammoth-internal-InternalDocumentConverter(Ljava/io/File;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    new-instance v0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda8;-><init>(Lorg/zwobble/mammoth/internal/InternalDocumentConverter;Ljava/io/File;)V

    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->withDocxFile(Ljava/io/File;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/results/InternalResult;

    return-object p1
.end method
