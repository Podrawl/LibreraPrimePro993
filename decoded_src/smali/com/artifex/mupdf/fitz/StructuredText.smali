.class public Lcom/artifex/mupdf/fitz/StructuredText;
.super Ljava/lang/Object;
.source "StructuredText.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;,
        Lcom/artifex/mupdf/fitz/StructuredText$TextBlock;,
        Lcom/artifex/mupdf/fitz/StructuredText$TextChar;,
        Lcom/artifex/mupdf/fitz/StructuredText$TextLine;
    }
.end annotation


# static fields
.field public static final SELECT_CHARS:I = 0x0

.field public static final SELECT_LINES:I = 0x2

.field public static final SELECT_WORDS:I = 0x1


# instance fields
.field private pointer:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 30
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method private constructor <init>(J)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/StructuredText;->pointer:J

    return-void
.end method


# virtual methods
.method public native copy(Lcom/artifex/mupdf/fitz/Point;Lcom/artifex/mupdf/fitz/Point;)Ljava/lang/String;
.end method

.method public destroy()V
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/StructuredText;->finalize()V

    return-void
.end method

.method protected native finalize()V
.end method

.method public getBlocks()[Lcom/artifex/mupdf/fitz/StructuredText$TextBlock;
    .locals 1

    .line 57
    new-instance v0, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;

    invoke-direct {v0, p0}, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;-><init>(Lcom/artifex/mupdf/fitz/StructuredText;)V

    .line 58
    invoke-virtual {p0, v0}, Lcom/artifex/mupdf/fitz/StructuredText;->walk(Lcom/artifex/mupdf/fitz/StructuredTextWalker;)V

    .line 59
    invoke-virtual {v0}, Lcom/artifex/mupdf/fitz/StructuredText$BlockWalker;->getBlocks()[Lcom/artifex/mupdf/fitz/StructuredText$TextBlock;

    move-result-object v0

    return-object v0
.end method

.method public native highlight(Lcom/artifex/mupdf/fitz/Point;Lcom/artifex/mupdf/fitz/Point;)[Lcom/artifex/mupdf/fitz/Quad;
.end method

.method public native search(Ljava/lang/String;)[[Lcom/artifex/mupdf/fitz/Quad;
.end method

.method public native snapSelection(Lcom/artifex/mupdf/fitz/Point;Lcom/artifex/mupdf/fitz/Point;I)Lcom/artifex/mupdf/fitz/Quad;
.end method

.method public native walk(Lcom/artifex/mupdf/fitz/StructuredTextWalker;)V
.end method
