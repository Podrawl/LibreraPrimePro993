.class public Lorg/commonmark/node/Text;
.super Lorg/commonmark/node/Node;
.source "Text.java"


# instance fields
.field private literal:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lorg/commonmark/node/Node;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lorg/commonmark/node/Node;-><init>()V

    .line 21
    iput-object p1, p0, Lorg/commonmark/node/Text;->literal:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public accept(Lorg/commonmark/node/Visitor;)V
    .locals 0

    .line 26
    invoke-interface {p1, p0}, Lorg/commonmark/node/Visitor;->visit(Lorg/commonmark/node/Text;)V

    return-void
.end method

.method public getLiteral()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lorg/commonmark/node/Text;->literal:Ljava/lang/String;

    return-object v0
.end method

.method public setLiteral(Ljava/lang/String;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lorg/commonmark/node/Text;->literal:Ljava/lang/String;

    return-void
.end method

.method protected toStringAttributes()Ljava/lang/String;
    .locals 3

    .line 39
    iget-object v0, p0, Lorg/commonmark/node/Text;->literal:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "literal="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
