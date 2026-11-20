.class public Lcom/artifex/mupdf/fitz/DefaultColorSpaces;
.super Ljava/lang/Object;
.source "DefaultColorSpaces.java"


# instance fields
.field private pointer:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 28
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method private constructor <init>(J)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/DefaultColorSpaces;->pointer:J

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/DefaultColorSpaces;->finalize()V

    return-void
.end method

.method protected native finalize()V
.end method

.method public native getDefaultCMYK()Lcom/artifex/mupdf/fitz/ColorSpace;
.end method

.method public native getDefaultGray()Lcom/artifex/mupdf/fitz/ColorSpace;
.end method

.method public native getDefaultRGB()Lcom/artifex/mupdf/fitz/ColorSpace;
.end method

.method public native getOutputIntent()Lcom/artifex/mupdf/fitz/ColorSpace;
.end method

.method public native setDefaultCMYK(Lcom/artifex/mupdf/fitz/ColorSpace;)V
.end method

.method public native setDefaultGray(Lcom/artifex/mupdf/fitz/ColorSpace;)V
.end method

.method public native setDefaultRGB(Lcom/artifex/mupdf/fitz/ColorSpace;)V
.end method

.method public native setOutputIntent(Lcom/artifex/mupdf/fitz/ColorSpace;)V
.end method
