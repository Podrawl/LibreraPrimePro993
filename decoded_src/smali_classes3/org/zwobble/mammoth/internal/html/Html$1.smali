.class Lorg/zwobble/mammoth/internal/html/Html$1;
.super Ljava/lang/Object;
.source "Html.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zwobble/mammoth/internal/html/Html;->stripEmpty(Lorg/zwobble/mammoth/internal/html/HtmlNode;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper<",
        "Ljava/util/List<",
        "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
        ">;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/html/HtmlElement;)Ljava/lang/Object;
    .locals 0

    .line 69
    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/html/Html$1;->visit(Lorg/zwobble/mammoth/internal/html/HtmlElement;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;)Ljava/lang/Object;
    .locals 0

    .line 69
    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/html/Html$1;->visit(Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/html/HtmlTextNode;)Ljava/lang/Object;
    .locals 0

    .line 69
    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/html/Html$1;->visit(Lorg/zwobble/mammoth/internal/html/HtmlTextNode;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/html/HtmlElement;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/html/HtmlElement;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 72
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getChildren()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/html/Html;->stripEmpty(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 73
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->isVoid()Z

    move-result v1

    if-nez v1, :cond_0

    .line 74
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 76
    :cond_0
    new-instance v1, Lorg/zwobble/mammoth/internal/html/HtmlElement;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getTag()Lorg/zwobble/mammoth/internal/html/HtmlTag;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Lorg/zwobble/mammoth/internal/html/HtmlElement;-><init>(Lorg/zwobble/mammoth/internal/html/HtmlTag;Ljava/util/List;)V

    invoke-static {v1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 91
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/html/HtmlTextNode;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/html/HtmlTextNode;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 82
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/html/HtmlTextNode;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 83
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 85
    :cond_0
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
