.class public Lorg/zwobble/mammoth/internal/documents/Paragraph;
.super Ljava/lang/Object;
.source "Paragraph.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/documents/DocumentElement;
.implements Lorg/zwobble/mammoth/internal/documents/HasChildren;


# instance fields
.field private final children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;"
        }
    .end annotation
.end field

.field private final indent:Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;

.field private final numbering:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/NumberingLevel;",
            ">;"
        }
    .end annotation
.end field

.field private final style:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Optional;Ljava/util/Optional;Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/NumberingLevel;",
            ">;",
            "Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/documents/Paragraph;->style:Ljava/util/Optional;

    .line 19
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/documents/Paragraph;->numbering:Ljava/util/Optional;

    .line 20
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/documents/Paragraph;->indent:Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;

    .line 21
    iput-object p4, p0, Lorg/zwobble/mammoth/internal/documents/Paragraph;->children:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public accept(Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "U:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor<",
            "TT;TU;>;TU;)TT;"
        }
    .end annotation

    .line 42
    invoke-interface {p1, p0, p2}, Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/Paragraph;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getChildren()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;"
        }
    .end annotation

    .line 37
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Paragraph;->children:Ljava/util/List;

    return-object v0
.end method

.method public getIndent()Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;
    .locals 1

    .line 33
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Paragraph;->indent:Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;

    return-object v0
.end method

.method public getNumbering()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/NumberingLevel;",
            ">;"
        }
    .end annotation

    .line 29
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Paragraph;->numbering:Ljava/util/Optional;

    return-object v0
.end method

.method public getStyle()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;"
        }
    .end annotation

    .line 25
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Paragraph;->style:Ljava/util/Optional;

    return-object v0
.end method
