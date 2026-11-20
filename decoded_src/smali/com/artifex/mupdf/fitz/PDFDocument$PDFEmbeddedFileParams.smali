.class public Lcom/artifex/mupdf/fitz/PDFDocument$PDFEmbeddedFileParams;
.super Ljava/lang/Object;
.source "PDFDocument.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/artifex/mupdf/fitz/PDFDocument;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PDFEmbeddedFileParams"
.end annotation


# instance fields
.field public final creationDate:Ljava/util/Date;

.field public final filename:Ljava/lang/String;

.field public final mimetype:Ljava/lang/String;

.field public final modificationDate:Ljava/util/Date;

.field public final size:I


# direct methods
.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;IJJ)V
    .locals 0

    .line 267
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 268
    iput-object p1, p0, Lcom/artifex/mupdf/fitz/PDFDocument$PDFEmbeddedFileParams;->filename:Ljava/lang/String;

    .line 269
    iput-object p2, p0, Lcom/artifex/mupdf/fitz/PDFDocument$PDFEmbeddedFileParams;->mimetype:Ljava/lang/String;

    .line 270
    iput p3, p0, Lcom/artifex/mupdf/fitz/PDFDocument$PDFEmbeddedFileParams;->size:I

    .line 271
    new-instance p1, Ljava/util/Date;

    invoke-direct {p1, p4, p5}, Ljava/util/Date;-><init>(J)V

    iput-object p1, p0, Lcom/artifex/mupdf/fitz/PDFDocument$PDFEmbeddedFileParams;->creationDate:Ljava/util/Date;

    .line 272
    new-instance p1, Ljava/util/Date;

    invoke-direct {p1, p6, p7}, Ljava/util/Date;-><init>(J)V

    iput-object p1, p0, Lcom/artifex/mupdf/fitz/PDFDocument$PDFEmbeddedFileParams;->modificationDate:Ljava/util/Date;

    return-void
.end method
