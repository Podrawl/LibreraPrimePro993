.class Lorg/zwobble/mammoth/internal/html/Html$2;
.super Ljava/lang/Object;
.source "Html.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zwobble/mammoth/internal/html/Html;->collapse(Lorg/zwobble/mammoth/internal/html/HtmlNode;)Lorg/zwobble/mammoth/internal/html/HtmlNode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper<",
        "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/html/HtmlElement;)Ljava/lang/Object;
    .locals 0

    .line 114
    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/html/Html$2;->visit(Lorg/zwobble/mammoth/internal/html/HtmlElement;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;)Ljava/lang/Object;
    .locals 0

    .line 114
    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/html/Html$2;->visit(Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/html/HtmlTextNode;)Ljava/lang/Object;
    .locals 0

    .line 114
    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/html/Html$2;->visit(Lorg/zwobble/mammoth/internal/html/HtmlTextNode;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/html/HtmlElement;)Lorg/zwobble/mammoth/internal/html/HtmlNode;
    .locals 2

    .line 117
    new-instance v0, Lorg/zwobble/mammoth/internal/html/HtmlElement;

    .line 118
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getTag()Lorg/zwobble/mammoth/internal/html/HtmlTag;

    move-result-object v1

    .line 119
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/html/Html;->collapse(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lorg/zwobble/mammoth/internal/html/HtmlElement;-><init>(Lorg/zwobble/mammoth/internal/html/HtmlTag;Ljava/util/List;)V

    return-object v0
.end method

.method public visit(Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;)Lorg/zwobble/mammoth/internal/html/HtmlNode;
    .locals 0

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/html/HtmlTextNode;)Lorg/zwobble/mammoth/internal/html/HtmlNode;
    .locals 0

    return-object p1
.end method
