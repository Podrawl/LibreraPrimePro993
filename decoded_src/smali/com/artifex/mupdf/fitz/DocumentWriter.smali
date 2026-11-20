.class public Lcom/artifex/mupdf/fitz/DocumentWriter;
.super Ljava/lang/Object;
.source "DocumentWriter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/artifex/mupdf/fitz/DocumentWriter$OCRListener;
    }
.end annotation


# instance fields
.field private ocrlistener:J

.field private pointer:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 28
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method public constructor <init>(Lcom/artifex/mupdf/fitz/SeekableOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    invoke-static {p1, p2, p3}, Lcom/artifex/mupdf/fitz/DocumentWriter;->newNativeDocumentWriterWithSeekableOutputStream(Lcom/artifex/mupdf/fitz/SeekableOutputStream;Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/DocumentWriter;->pointer:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    invoke-static {p1, p2, p3}, Lcom/artifex/mupdf/fitz/DocumentWriter;->newNativeDocumentWriter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/DocumentWriter;->pointer:J

    return-void
.end method

.method private static native newNativeDocumentWriter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)J
.end method

.method private static native newNativeDocumentWriterWithSeekableOutputStream(Lcom/artifex/mupdf/fitz/SeekableOutputStream;Ljava/lang/String;Ljava/lang/String;)J
.end method


# virtual methods
.method public native addOCRListener(Lcom/artifex/mupdf/fitz/DocumentWriter$OCRListener;)V
.end method

.method public native beginPage(Lcom/artifex/mupdf/fitz/Rect;)Lcom/artifex/mupdf/fitz/Device;
.end method

.method public native close()V
.end method

.method public destroy()V
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/DocumentWriter;->finalize()V

    return-void
.end method

.method public native endPage()V
.end method

.method protected native finalize()V
.end method
