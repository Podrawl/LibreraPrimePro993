.class Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;
.super Ljava/lang/Object;
.source "DocumentReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/docx/DocumentReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PartWithBodyReader"
.end annotation


# instance fields
.field private final contentTypes:Lorg/zwobble/mammoth/internal/docx/ContentTypes;

.field private final fileReader:Lorg/zwobble/mammoth/internal/docx/FileReader;

.field private final numbering:Lorg/zwobble/mammoth/internal/docx/Numbering;

.field private final styles:Lorg/zwobble/mammoth/internal/docx/Styles;

.field private final zipFile:Lorg/zwobble/mammoth/internal/archives/Archive;


# direct methods
.method public constructor <init>(Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/ContentTypes;Lorg/zwobble/mammoth/internal/docx/FileReader;Lorg/zwobble/mammoth/internal/docx/Numbering;Lorg/zwobble/mammoth/internal/docx/Styles;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->zipFile:Lorg/zwobble/mammoth/internal/archives/Archive;

    .line 59
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->contentTypes:Lorg/zwobble/mammoth/internal/docx/ContentTypes;

    .line 60
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->fileReader:Lorg/zwobble/mammoth/internal/docx/FileReader;

    .line 61
    iput-object p4, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->numbering:Lorg/zwobble/mammoth/internal/docx/Numbering;

    .line 62
    iput-object p5, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->styles:Lorg/zwobble/mammoth/internal/docx/Styles;

    return-void
.end method

.method static synthetic lambda$readPart$0(Ljava/util/function/BiFunction;Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/lang/Object;
    .locals 0

    .line 70
    invoke-interface {p0, p2, p1}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method readPart(Ljava/lang/String;Ljava/util/function/BiFunction;Ljava/util/Optional;)Ljava/lang/Object;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/util/function/BiFunction<",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            "Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;",
            "TT;>;",
            "Ljava/util/Optional<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->zipFile:Lorg/zwobble/mammoth/internal/archives/Archive;

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->access$100(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/Relationships;

    move-result-object v5

    .line 67
    new-instance v2, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->styles:Lorg/zwobble/mammoth/internal/docx/Styles;

    iget-object v4, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->numbering:Lorg/zwobble/mammoth/internal/docx/Numbering;

    iget-object v6, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->contentTypes:Lorg/zwobble/mammoth/internal/docx/ContentTypes;

    iget-object v7, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->zipFile:Lorg/zwobble/mammoth/internal/archives/Archive;

    iget-object v8, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->fileReader:Lorg/zwobble/mammoth/internal/docx/FileReader;

    invoke-direct/range {v2 .. v8}, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;-><init>(Lorg/zwobble/mammoth/internal/docx/Styles;Lorg/zwobble/mammoth/internal/docx/Numbering;Lorg/zwobble/mammoth/internal/docx/Relationships;Lorg/zwobble/mammoth/internal/docx/ContentTypes;Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/FileReader;)V

    .line 68
    invoke-virtual {p3}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 69
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->zipFile:Lorg/zwobble/mammoth/internal/archives/Archive;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->access$200(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2, v2}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/BiFunction;Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;)V

    .line 70
    invoke-virtual {p1, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    .line 71
    invoke-virtual {p3}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 73
    :cond_0
    iget-object p3, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->zipFile:Lorg/zwobble/mammoth/internal/archives/Archive;

    invoke-static {p3, p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->access$300(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElement;

    move-result-object p1

    invoke-interface {p2, p1, v2}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
