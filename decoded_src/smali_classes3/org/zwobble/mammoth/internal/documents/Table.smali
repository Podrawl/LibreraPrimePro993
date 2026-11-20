.class public Lorg/zwobble/mammoth/internal/documents/Table;
.super Ljava/lang/Object;
.source "Table.java"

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
.method public constructor <init>(Ljava/util/Optional;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/documents/Table;->style:Ljava/util/Optional;

    .line 12
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/documents/Table;->children:Ljava/util/List;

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

    .line 26
    invoke-interface {p1, p0, p2}, Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/Table;Ljava/lang/Object;)Ljava/lang/Object;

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

    .line 21
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Table;->children:Ljava/util/List;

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

    .line 16
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Table;->style:Ljava/util/Optional;

    return-object v0
.end method
