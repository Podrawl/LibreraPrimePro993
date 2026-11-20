.class public Lorg/commonmark/node/ThematicBreak;
.super Lorg/commonmark/node/Block;
.source "ThematicBreak.java"


# instance fields
.field private literal:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Lorg/commonmark/node/Block;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Lorg/commonmark/node/Visitor;)V
    .locals 0

    .line 21
    invoke-interface {p1, p0}, Lorg/commonmark/node/Visitor;->visit(Lorg/commonmark/node/ThematicBreak;)V

    return-void
.end method

.method public getLiteral()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lorg/commonmark/node/ThematicBreak;->literal:Ljava/lang/String;

    return-object v0
.end method

.method public setLiteral(Ljava/lang/String;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lorg/commonmark/node/ThematicBreak;->literal:Ljava/lang/String;

    return-void
.end method
