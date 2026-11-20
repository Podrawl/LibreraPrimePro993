.class public interface abstract Lorg/zwobble/mammoth/internal/xml/XmlNodeVisitor;
.super Ljava/lang/Object;
.source "XmlNodeVisitor.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract visit(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ")TT;"
        }
    .end annotation
.end method

.method public abstract visit(Lorg/zwobble/mammoth/internal/xml/XmlTextNode;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlTextNode;",
            ")TT;"
        }
    .end annotation
.end method
