.class public Lcom/artifex/mupdf/fitz/PDFWidget$TextWidgetLayout;
.super Ljava/lang/Object;
.source "PDFWidget.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/artifex/mupdf/fitz/PDFWidget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TextWidgetLayout"
.end annotation


# instance fields
.field public invMatrix:Lcom/artifex/mupdf/fitz/Matrix;

.field public lines:[Lcom/artifex/mupdf/fitz/PDFWidget$TextWidgetLineLayout;

.field public matrix:Lcom/artifex/mupdf/fitz/Matrix;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 250
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
