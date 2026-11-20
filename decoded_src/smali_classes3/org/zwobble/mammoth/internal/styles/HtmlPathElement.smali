.class public Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;
.super Ljava/lang/Object;
.source "HtmlPathElement.java"


# instance fields
.field private final tag:Lorg/zwobble/mammoth/internal/html/HtmlTag;


# direct methods
.method public constructor <init>(Lorg/zwobble/mammoth/internal/html/HtmlTag;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;->tag:Lorg/zwobble/mammoth/internal/html/HtmlTag;

    return-void
.end method

.method private wrapNodes(Ljava/util/List;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 24
    new-instance v0, Lorg/zwobble/mammoth/internal/html/HtmlElement;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;->tag:Lorg/zwobble/mammoth/internal/html/HtmlTag;

    invoke-direct {v0, v1, p1}, Lorg/zwobble/mammoth/internal/html/HtmlElement;-><init>(Lorg/zwobble/mammoth/internal/html/HtmlTag;Ljava/util/List;)V

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method synthetic lambda$wrap$0$org-zwobble-mammoth-internal-styles-HtmlPathElement(Ljava/util/function/Supplier;)Ljava/util/List;
    .locals 0

    .line 20
    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;->wrapNodes(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Supplier<",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;>;)",
            "Ljava/util/function/Supplier<",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;>;"
        }
    .end annotation

    .line 20
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement$$ExternalSyntheticLambda0;-><init>(Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;Ljava/util/function/Supplier;)V

    return-object v0
.end method
