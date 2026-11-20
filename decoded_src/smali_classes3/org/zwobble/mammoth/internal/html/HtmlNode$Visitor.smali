.class public interface abstract Lorg/zwobble/mammoth/internal/html/HtmlNode$Visitor;
.super Ljava/lang/Object;
.source "HtmlNode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/html/HtmlNode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Visitor"
.end annotation


# virtual methods
.method public abstract visit(Lorg/zwobble/mammoth/internal/html/HtmlElement;)V
.end method

.method public abstract visit(Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;)V
.end method

.method public abstract visit(Lorg/zwobble/mammoth/internal/html/HtmlTextNode;)V
.end method
