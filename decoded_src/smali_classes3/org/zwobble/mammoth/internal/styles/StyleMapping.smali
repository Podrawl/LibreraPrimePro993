.class public Lorg/zwobble/mammoth/internal/styles/StyleMapping;
.super Ljava/lang/Object;
.source "StyleMapping.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final htmlPath:Lorg/zwobble/mammoth/internal/styles/HtmlPath;

.field private final matcher:Lorg/zwobble/mammoth/internal/styles/DocumentElementMatcher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/zwobble/mammoth/internal/styles/DocumentElementMatcher<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/zwobble/mammoth/internal/styles/DocumentElementMatcher;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/DocumentElementMatcher<",
            "TT;>;",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ")V"
        }
    .end annotation

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapping;->matcher:Lorg/zwobble/mammoth/internal/styles/DocumentElementMatcher;

    .line 9
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapping;->htmlPath:Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    return-void
.end method


# virtual methods
.method public getHtmlPath()Lorg/zwobble/mammoth/internal/styles/HtmlPath;
    .locals 1

    .line 17
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapping;->htmlPath:Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    return-object v0
.end method

.method public matches(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 13
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapping;->matcher:Lorg/zwobble/mammoth/internal/styles/DocumentElementMatcher;

    invoke-interface {v0, p1}, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatcher;->matches(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
