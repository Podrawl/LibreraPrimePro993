.class public Lcom/artifex/mupdf/fitz/OutlineIterator$OutlineItem;
.super Ljava/lang/Object;
.source "OutlineIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/artifex/mupdf/fitz/OutlineIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "OutlineItem"
.end annotation


# instance fields
.field public is_open:Z

.field public title:Ljava/lang/String;

.field public uri:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Lcom/artifex/mupdf/fitz/OutlineIterator$OutlineItem;->title:Ljava/lang/String;

    .line 65
    iput-object p2, p0, Lcom/artifex/mupdf/fitz/OutlineIterator$OutlineItem;->uri:Ljava/lang/String;

    .line 66
    iput-boolean p3, p0, Lcom/artifex/mupdf/fitz/OutlineIterator$OutlineItem;->is_open:Z

    return-void
.end method
