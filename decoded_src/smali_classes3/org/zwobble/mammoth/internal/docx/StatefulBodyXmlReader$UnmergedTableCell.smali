.class Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;
.super Ljava/lang/Object;
.source "StatefulBodyXmlReader.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/documents/DocumentElement;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "UnmergedTableCell"
.end annotation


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

.field private final vmerge:Z


# direct methods
.method private constructor <init>(ZILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZI",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;)V"
        }
    .end annotation

    .line 519
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 520
    iput-boolean p1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;->vmerge:Z

    .line 521
    iput p2, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;->colspan:I

    .line 522
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;->children:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(ZILjava/util/List;Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$1;)V
    .locals 0

    .line 514
    invoke-direct {p0, p1, p2, p3}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;-><init>(ZILjava/util/List;)V

    return-void
.end method

.method static synthetic access$100(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;)Z
    .locals 0

    .line 514
    iget-boolean p0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;->vmerge:Z

    return p0
.end method

.method static synthetic access$200(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;)I
    .locals 0

    .line 514
    iget p0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;->colspan:I

    return p0
.end method

.method static synthetic access$400(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;)Ljava/util/List;
    .locals 0

    .line 514
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;->children:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public accept(Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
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

    .line 527
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/TableCell;

    iget v1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;->colspan:I

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;->children:Ljava/util/List;

    const/4 v3, 0x1

    invoke-direct {v0, v3, v1, v2}, Lorg/zwobble/mammoth/internal/documents/TableCell;-><init>(IILjava/util/List;)V

    invoke-interface {p1, v0, p2}, Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/TableCell;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
