.class public interface abstract Lorg/zwobble/mammoth/internal/html/HtmlNode;
.super Ljava/lang/Object;
.source "HtmlNode.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper;,
        Lorg/zwobble/mammoth/internal/html/HtmlNode$Visitor;
    }
.end annotation


# virtual methods
.method public abstract accept(Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper<",
            "TT;>;)TT;"
        }
    .end annotation
.end method

.method public abstract accept(Lorg/zwobble/mammoth/internal/html/HtmlNode$Visitor;)V
.end method
