.class Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSax$1;
.super Lorg/xml/sax/helpers/DefaultHandler;
.source "SimpleSax.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSax;->parseInputSource(Lorg/xml/sax/InputSource;Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$handler:Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;


# direct methods
.method constructor <init>(Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSax$1;->val$handler:Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;

    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    return-void
.end method

.method static synthetic lambda$startElement$0(Lorg/xml/sax/Attributes;Ljava/lang/Integer;)Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;
    .locals 2

    .line 43
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {p0, v1}, Lorg/xml/sax/Attributes;->getURI(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {p0, p1}, Lorg/xml/sax/Attributes;->getLocalName(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public characters([CII)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSax$1;->val$handler:Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-interface {v0, v1}, Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;->characters(Ljava/lang/String;)V

    return-void
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 51
    iget-object p1, p0, Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSax$1;->val$handler:Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;

    invoke-interface {p1}, Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;->endElement()V

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 39
    new-instance p3, Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;

    invoke-direct {p3, p1, p2}, Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 40
    invoke-interface {p4}, Lorg/xml/sax/Attributes;->getLength()I

    move-result p2

    invoke-static {p1, p2}, Ljava/util/stream/IntStream;->range(II)Ljava/util/stream/IntStream;

    move-result-object p1

    .line 41
    invoke-interface {p1}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSax$1$$ExternalSyntheticLambda0;

    invoke-direct {p2, p4}, Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSax$1$$ExternalSyntheticLambda0;-><init>(Lorg/xml/sax/Attributes;)V

    .line 44
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSax$1$$ExternalSyntheticLambda1;

    invoke-direct {v0, p4}, Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSax$1$$ExternalSyntheticLambda1;-><init>(Lorg/xml/sax/Attributes;)V

    .line 42
    invoke-static {p2, v0}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/util/stream/Collector;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    .line 46
    iget-object p2, p0, Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSax$1;->val$handler:Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;

    invoke-interface {p2, p3, p1}, Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;->startElement(Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;Ljava/util/Map;)V

    return-void
.end method
