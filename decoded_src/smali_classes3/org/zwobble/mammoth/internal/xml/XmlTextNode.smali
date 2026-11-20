.class public Lorg/zwobble/mammoth/internal/xml/XmlTextNode;
.super Ljava/lang/Object;
.source "XmlTextNode.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/xml/XmlNode;


# instance fields
.field private final value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/XmlTextNode;->value:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public accept(Lorg/zwobble/mammoth/internal/xml/XmlNodeVisitor;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zwobble/mammoth/internal/xml/XmlNodeVisitor<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 21
    invoke-interface {p1, p0}, Lorg/zwobble/mammoth/internal/xml/XmlNodeVisitor;->visit(Lorg/zwobble/mammoth/internal/xml/XmlTextNode;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .line 11
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/XmlTextNode;->value:Ljava/lang/String;

    return-object v0
.end method

.method public innerText()Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/XmlTextNode;->value:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 26
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "XmlTextNode(value="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/xml/XmlTextNode;->value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
