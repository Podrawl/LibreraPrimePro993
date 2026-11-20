.class public Lorg/ebookdroid/droids/mupdf/codec/PdfContext;
.super Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;
.source "PdfContext.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;-><init>()V

    return-void
.end method


# virtual methods
.method public openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 2

    .line 9
    new-instance v0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, p1, p2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;-><init>(Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;ILjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
