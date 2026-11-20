.class public Lcom/artifex/mupdf/fitz/StructuredText$TextLine;
.super Ljava/lang/Object;
.source "StructuredText.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/artifex/mupdf/fitz/StructuredText;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TextLine"
.end annotation


# instance fields
.field public bbox:Lcom/artifex/mupdf/fitz/Rect;

.field public chars:[Lcom/artifex/mupdf/fitz/StructuredText$TextChar;

.field public dir:Lcom/artifex/mupdf/fitz/Point;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
