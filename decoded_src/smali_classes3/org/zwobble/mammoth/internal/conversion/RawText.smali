.class public Lorg/zwobble/mammoth/internal/conversion/RawText;
.super Ljava/lang/Object;
.source "RawText.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static extractRawText(Ljava/util/List;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 21
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/RawText$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/conversion/RawText$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/util/Iterables;->lazyMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/lang/Iterable;

    move-result-object p0

    const-string v0, ""

    invoke-static {v0, p0}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static extractRawText(Lorg/zwobble/mammoth/internal/documents/Document;)Ljava/lang/String;
    .locals 0

    .line 13
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/conversion/RawText;->extractRawTextOfChildren(Lorg/zwobble/mammoth/internal/documents/HasChildren;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static extractRawText(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Ljava/lang/String;
    .locals 2

    .line 25
    instance-of v0, p0, Lorg/zwobble/mammoth/internal/documents/Text;

    if-eqz v0, :cond_0

    .line 26
    check-cast p0, Lorg/zwobble/mammoth/internal/documents/Text;

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/documents/Text;->getValue()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 27
    :cond_0
    instance-of v0, p0, Lorg/zwobble/mammoth/internal/documents/Tab;

    if-eqz v0, :cond_1

    .line 28
    const-string p0, "\t"

    return-object p0

    .line 30
    :cond_1
    const-class v0, Lorg/zwobble/mammoth/internal/documents/HasChildren;

    invoke-static {v0, p0}, Lorg/zwobble/mammoth/internal/util/Casts;->tryCast(Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/conversion/RawText$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/zwobble/mammoth/internal/conversion/RawText$$ExternalSyntheticLambda1;-><init>()V

    .line 31
    invoke-virtual {v0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    .line 32
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 33
    const-class v1, Lorg/zwobble/mammoth/internal/documents/Paragraph;

    invoke-static {v1, p0}, Lorg/zwobble/mammoth/internal/util/Casts;->tryCast(Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    new-instance v1, Lorg/zwobble/mammoth/internal/conversion/RawText$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lorg/zwobble/mammoth/internal/conversion/RawText$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    const-string v1, ""

    invoke-virtual {p0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 34
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/conversion/RawText;->extractRawText(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static extractRawTextOfChildren(Lorg/zwobble/mammoth/internal/documents/HasChildren;)Ljava/lang/String;
    .locals 0

    .line 17
    invoke-interface {p0}, Lorg/zwobble/mammoth/internal/documents/HasChildren;->getChildren()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/conversion/RawText;->extractRawText(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$extractRawText$0(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Ljava/lang/String;
    .locals 0

    .line 21
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/conversion/RawText;->extractRawText(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$extractRawText$1(Lorg/zwobble/mammoth/internal/documents/Paragraph;)Ljava/lang/String;
    .locals 0

    .line 33
    const-string p0, "\n\n"

    return-object p0
.end method
