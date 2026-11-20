.class public Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;
.super Ljava/lang/Object;
.source "InternalImageConverter.java"


# instance fields
.field private final imgElement:Lorg/zwobble/mammoth/images/ImageConverter$ImgElement;


# direct methods
.method private constructor <init>(Lorg/zwobble/mammoth/images/ImageConverter$ImgElement;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;->imgElement:Lorg/zwobble/mammoth/images/ImageConverter$ImgElement;

    return-void
.end method

.method public static imgElement(Lorg/zwobble/mammoth/images/ImageConverter$ImgElement;)Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;
    .locals 1

    .line 22
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;-><init>(Lorg/zwobble/mammoth/images/ImageConverter$ImgElement;)V

    return-object v0
.end method

.method static synthetic lambda$convert$0(Ljava/util/Map;Ljava/lang/String;)V
    .locals 1

    .line 52
    const-string v0, "alt"

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public convert(Lorg/zwobble/mammoth/internal/documents/Image;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Image;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda3;-><init>(Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;Lorg/zwobble/mammoth/internal/documents/Image;)V

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/PassThroughException;->unwrap(Lorg/zwobble/mammoth/internal/util/SupplierWithException;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method synthetic lambda$convert$1$org-zwobble-mammoth-internal-conversion-InternalImageConverter(Lorg/zwobble/mammoth/images/Image;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;->imgElement:Lorg/zwobble/mammoth/images/ImageConverter$ImgElement;

    invoke-interface {v0, p1}, Lorg/zwobble/mammoth/images/ImageConverter$ImgElement;->convert(Lorg/zwobble/mammoth/images/Image;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$convert$2$org-zwobble-mammoth-internal-conversion-InternalImageConverter(Lorg/zwobble/mammoth/internal/documents/Image;Ljava/lang/String;)Ljava/util/List;
    .locals 2

    .line 34
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$1;

    invoke-direct {v0, p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$1;-><init>(Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;Lorg/zwobble/mammoth/internal/documents/Image;Ljava/lang/String;)V

    .line 51
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 52
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Image;->getAltText()Ljava/util/Optional;

    move-result-object p1

    new-instance v1, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2}, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda0;-><init>(Ljava/util/Map;)V

    invoke-virtual {p1, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 53
    new-instance p1, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0, v0}, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda1;-><init>(Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;Lorg/zwobble/mammoth/images/Image;)V

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/PassThroughException;->wrap(Lorg/zwobble/mammoth/internal/util/SupplierWithException;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 54
    const-string p1, "img"

    invoke-static {p1, p2}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/Map;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$convert$3$org-zwobble-mammoth-internal-conversion-InternalImageConverter(Lorg/zwobble/mammoth/internal/documents/Image;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Image;->getContentType()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda2;-><init>(Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;Lorg/zwobble/mammoth/internal/documents/Image;)V

    .line 33
    invoke-virtual {v0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    .line 56
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method
