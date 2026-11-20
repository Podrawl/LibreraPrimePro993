.class public Lorg/zwobble/mammoth/internal/html/HtmlTextNode;
.super Ljava/lang/Object;
.source "HtmlTextNode.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/html/HtmlNode;


# instance fields
.field private final value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/html/HtmlTextNode;->value:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public accept(Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 21
    invoke-interface {p1, p0}, Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper;->visit(Lorg/zwobble/mammoth/internal/html/HtmlTextNode;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public accept(Lorg/zwobble/mammoth/internal/html/HtmlNode$Visitor;)V
    .locals 0

    .line 16
    invoke-interface {p1, p0}, Lorg/zwobble/mammoth/internal/html/HtmlNode$Visitor;->visit(Lorg/zwobble/mammoth/internal/html/HtmlTextNode;)V

    return-void
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .line 11
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/html/HtmlTextNode;->value:Ljava/lang/String;

    return-object v0
.end method
