.class public Lorg/zwobble/mammoth/internal/documents/Run;
.super Ljava/lang/Object;
.source "Run.java"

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

.field private final isAllCaps:Z

.field private final isBold:Z

.field private final isItalic:Z

.field private final isSmallCaps:Z

.field private final isStrikethrough:Z

.field private final isUnderline:Z

.field private final style:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;"
        }
    .end annotation
.end field

.field private final verticalAlignment:Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;


# direct methods
.method public constructor <init>(ZZZZZZLorg/zwobble/mammoth/internal/documents/VerticalAlignment;Ljava/util/Optional;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZZZZZ",
            "Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-boolean p1, p0, Lorg/zwobble/mammoth/internal/documents/Run;->isBold:Z

    .line 29
    iput-boolean p2, p0, Lorg/zwobble/mammoth/internal/documents/Run;->isItalic:Z

    .line 30
    iput-boolean p3, p0, Lorg/zwobble/mammoth/internal/documents/Run;->isUnderline:Z

    .line 31
    iput-boolean p4, p0, Lorg/zwobble/mammoth/internal/documents/Run;->isStrikethrough:Z

    .line 32
    iput-boolean p5, p0, Lorg/zwobble/mammoth/internal/documents/Run;->isAllCaps:Z

    .line 33
    iput-boolean p6, p0, Lorg/zwobble/mammoth/internal/documents/Run;->isSmallCaps:Z

    .line 34
    iput-object p7, p0, Lorg/zwobble/mammoth/internal/documents/Run;->verticalAlignment:Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    .line 35
    iput-object p8, p0, Lorg/zwobble/mammoth/internal/documents/Run;->style:Ljava/util/Optional;

    .line 36
    iput-object p9, p0, Lorg/zwobble/mammoth/internal/documents/Run;->children:Ljava/util/List;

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

    .line 77
    invoke-interface {p1, p0, p2}, Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/Run;Ljava/lang/Object;)Ljava/lang/Object;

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

    .line 72
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Run;->children:Ljava/util/List;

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

    .line 68
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Run;->style:Ljava/util/Optional;

    return-object v0
.end method

.method public getVerticalAlignment()Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;
    .locals 1

    .line 64
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Run;->verticalAlignment:Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    return-object v0
.end method

.method public isAllCaps()Z
    .locals 1

    .line 56
    iget-boolean v0, p0, Lorg/zwobble/mammoth/internal/documents/Run;->isAllCaps:Z

    return v0
.end method

.method public isBold()Z
    .locals 1

    .line 40
    iget-boolean v0, p0, Lorg/zwobble/mammoth/internal/documents/Run;->isBold:Z

    return v0
.end method

.method public isItalic()Z
    .locals 1

    .line 44
    iget-boolean v0, p0, Lorg/zwobble/mammoth/internal/documents/Run;->isItalic:Z

    return v0
.end method

.method public isSmallCaps()Z
    .locals 1

    .line 60
    iget-boolean v0, p0, Lorg/zwobble/mammoth/internal/documents/Run;->isSmallCaps:Z

    return v0
.end method

.method public isStrikethrough()Z
    .locals 1

    .line 52
    iget-boolean v0, p0, Lorg/zwobble/mammoth/internal/documents/Run;->isStrikethrough:Z

    return v0
.end method

.method public isUnderline()Z
    .locals 1

    .line 48
    iget-boolean v0, p0, Lorg/zwobble/mammoth/internal/documents/Run;->isUnderline:Z

    return v0
.end method
