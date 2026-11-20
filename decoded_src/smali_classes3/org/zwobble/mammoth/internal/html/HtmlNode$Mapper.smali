.class public interface abstract Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper;
.super Ljava/lang/Object;
.source "HtmlNode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/html/HtmlNode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Mapper"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract visit(Lorg/zwobble/mammoth/internal/html/HtmlElement;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/html/HtmlElement;",
            ")TT;"
        }
    .end annotation
.end method

.method public abstract visit(Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;",
            ")TT;"
        }
    .end annotation
.end method

.method public abstract visit(Lorg/zwobble/mammoth/internal/html/HtmlTextNode;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/html/HtmlTextNode;",
            ")TT;"
        }
    .end annotation
.end method
