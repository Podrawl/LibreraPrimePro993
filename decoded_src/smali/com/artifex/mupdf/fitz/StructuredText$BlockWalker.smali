.class Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;
.super Ljava/lang/Object;
.source "StructuredText.java"

# interfaces
.implements Lcom/artifex/mupdf/fitz/StructuredTextWalker;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/artifex/mupdf/fitz/StructuredText;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BlockWalker"
.end annotation


# instance fields
.field blockBbox:Lcom/artifex/mupdf/fitz/Rect;

.field blocks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/artifex/mupdf/fitz/StructuredText$TextBlock;",
            ">;"
        }
    .end annotation
.end field

.field chrs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/artifex/mupdf/fitz/StructuredText$TextChar;",
            ">;"
        }
    .end annotation
.end field

.field lineBbox:Lcom/artifex/mupdf/fitz/Rect;

.field lineDir:Lcom/artifex/mupdf/fitz/Point;

.field lines:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/artifex/mupdf/fitz/StructuredText$TextLine;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/artifex/mupdf/fitz/StructuredText;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;->blocks:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public beginLine(Lcom/artifex/mupdf/fitz/Rect;ILcom/artifex/mupdf/fitz/Point;)V
    .locals 0

    .line 90
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;->chrs:Ljava/util/ArrayList;

    .line 91
    iput-object p1, p0, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;->lineBbox:Lcom/artifex/mupdf/fitz/Rect;

    .line 92
    iput-object p3, p0, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;->lineDir:Lcom/artifex/mupdf/fitz/Point;

    return-void
.end method

.method public beginTextBlock(Lcom/artifex/mupdf/fitz/Rect;)V
    .locals 1

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;->lines:Ljava/util/ArrayList;

    .line 79
    iput-object p1, p0, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;->blockBbox:Lcom/artifex/mupdf/fitz/Rect;

    return-void
.end method

.method public endLine()V
    .locals 3

    .line 96
    new-instance v0, Lcom/artifex/mupdf/fitz/StructuredText$TextLine;

    invoke-direct {v0}, Lcom/artifex/mupdf/fitz/StructuredText$TextLine;-><init>()V

    .line 97
    iget-object v1, p0, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;->lineBbox:Lcom/artifex/mupdf/fitz/Rect;

    iput-object v1, v0, Lcom/artifex/mupdf/fitz/StructuredText$TextLine;->bbox:Lcom/artifex/mupdf/fitz/Rect;

    .line 98
    iget-object v1, p0, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;->lineDir:Lcom/artifex/mupdf/fitz/Point;

    iput-object v1, v0, Lcom/artifex/mupdf/fitz/StructuredText$TextLine;->dir:Lcom/artifex/mupdf/fitz/Point;

    .line 99
    iget-object v1, p0, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;->chrs:Ljava/util/ArrayList;

    const/4 v2, 0x0

    new-array v2, v2, [Lcom/artifex/mupdf/fitz/StructuredText$TextChar;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/artifex/mupdf/fitz/StructuredText$TextChar;

    iput-object v1, v0, Lcom/artifex/mupdf/fitz/StructuredText$TextLine;->chars:[Lcom/artifex/mupdf/fitz/StructuredText$TextChar;

    .line 100
    iget-object v1, p0, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;->lines:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public endTextBlock()V
    .locals 3

    .line 83
    new-instance v0, Lcom/artifex/mupdf/fitz/StructuredText$TextBlock;

    invoke-direct {v0}, Lcom/artifex/mupdf/fitz/StructuredText$TextBlock;-><init>()V

    .line 84
    iget-object v1, p0, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;->blockBbox:Lcom/artifex/mupdf/fitz/Rect;

    iput-object v1, v0, Lcom/artifex/mupdf/fitz/StructuredText$TextBlock;->bbox:Lcom/artifex/mupdf/fitz/Rect;

    .line 85
    iget-object v1, p0, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;->lines:Ljava/util/ArrayList;

    const/4 v2, 0x0

    new-array v2, v2, [Lcom/artifex/mupdf/fitz/StructuredText$TextLine;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/artifex/mupdf/fitz/StructuredText$TextLine;

    iput-object v1, v0, Lcom/artifex/mupdf/fitz/StructuredText$TextBlock;->lines:[Lcom/artifex/mupdf/fitz/StructuredText$TextLine;

    .line 86
    iget-object v1, p0, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;->blocks:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method getBlocks()[Lcom/artifex/mupdf/fitz/StructuredText$TextBlock;
    .locals 2

    .line 112
    iget-object v0, p0, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;->blocks:Ljava/util/ArrayList;

    const/4 v1, 0x0

    new-array v1, v1, [Lcom/artifex/mupdf/fitz/StructuredText$TextBlock;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/artifex/mupdf/fitz/StructuredText$TextBlock;

    return-object v0
.end method

.method public onChar(ILcom/artifex/mupdf/fitz/Point;Lcom/artifex/mupdf/fitz/Font;FLcom/artifex/mupdf/fitz/Quad;)V
    .locals 0

    .line 104
    new-instance p3, Lcom/artifex/mupdf/fitz/StructuredText$TextChar;

    invoke-direct {p3}, Lcom/artifex/mupdf/fitz/StructuredText$TextChar;-><init>()V

    .line 105
    iput p1, p3, Lcom/artifex/mupdf/fitz/StructuredText$TextChar;->c:I

    .line 106
    iput-object p5, p3, Lcom/artifex/mupdf/fitz/StructuredText$TextChar;->quad:Lcom/artifex/mupdf/fitz/Quad;

    .line 107
    iput-object p2, p3, Lcom/artifex/mupdf/fitz/StructuredText$TextChar;->origin:Lcom/artifex/mupdf/fitz/Point;

    .line 108
    iget-object p1, p0, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;->chrs:Ljava/util/ArrayList;

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onImageBlock(Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/Image;)V
    .locals 0

    return-void
.end method
