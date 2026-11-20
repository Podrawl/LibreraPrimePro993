.class public Lorg/zwobble/mammoth/internal/documents/TableCell;
.super Ljava/lang/Object;
.source "TableCell.java"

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

.field private final colspan:I

.field private final rowspan:I


# direct methods
.method public constructor <init>(IILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput p1, p0, Lorg/zwobble/mammoth/internal/documents/TableCell;->rowspan:I

    .line 12
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/documents/TableCell;->children:Ljava/util/List;

    .line 13
    iput p2, p0, Lorg/zwobble/mammoth/internal/documents/TableCell;->colspan:I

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

    .line 31
    invoke-interface {p1, p0, p2}, Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/TableCell;Ljava/lang/Object;)Ljava/lang/Object;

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

    .line 26
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/TableCell;->children:Ljava/util/List;

    return-object v0
.end method

.method public getColspan()I
    .locals 1

    .line 17
    iget v0, p0, Lorg/zwobble/mammoth/internal/documents/TableCell;->colspan:I

    return v0
.end method

.method public getRowspan()I
    .locals 1

    .line 21
    iget v0, p0, Lorg/zwobble/mammoth/internal/documents/TableCell;->rowspan:I

    return v0
.end method
