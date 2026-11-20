.class public Lcom/artifex/mupdf/fitz/OutlineIterator;
.super Ljava/lang/Object;
.source "OutlineIterator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/artifex/mupdf/fitz/OutlineIterator$OutlineItem;
    }
.end annotation


# instance fields
.field protected pointer:J


# direct methods
.method protected constructor <init>(J)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/OutlineIterator;->pointer:J

    return-void
.end method


# virtual methods
.method public native delete()I
.end method

.method public destroy()V
    .locals 0

    .line 32
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/OutlineIterator;->finalize()V

    return-void
.end method

.method public native down()I
.end method

.method protected native finalize()V
.end method

.method public insert(Lcom/artifex/mupdf/fitz/OutlineIterator$OutlineItem;)I
    .locals 2

    .line 46
    iget-object v0, p1, Lcom/artifex/mupdf/fitz/OutlineIterator$OutlineItem;->title:Ljava/lang/String;

    iget-object v1, p1, Lcom/artifex/mupdf/fitz/OutlineIterator$OutlineItem;->uri:Ljava/lang/String;

    iget-boolean p1, p1, Lcom/artifex/mupdf/fitz/OutlineIterator$OutlineItem;->is_open:Z

    invoke-virtual {p0, v0, v1, p1}, Lcom/artifex/mupdf/fitz/OutlineIterator;->insert(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p1

    return p1
.end method

.method public native insert(Ljava/lang/String;Ljava/lang/String;Z)I
.end method

.method public native item()Lcom/artifex/mupdf/fitz/OutlineIterator$OutlineItem;
.end method

.method public native next()I
.end method

.method public native prev()I
.end method

.method public native up()I
.end method

.method public update(Lcom/artifex/mupdf/fitz/OutlineIterator$OutlineItem;)V
    .locals 2

    .line 51
    iget-object v0, p1, Lcom/artifex/mupdf/fitz/OutlineIterator$OutlineItem;->title:Ljava/lang/String;

    iget-object v1, p1, Lcom/artifex/mupdf/fitz/OutlineIterator$OutlineItem;->uri:Ljava/lang/String;

    iget-boolean p1, p1, Lcom/artifex/mupdf/fitz/OutlineIterator$OutlineItem;->is_open:Z

    invoke-virtual {p0, v0, v1, p1}, Lcom/artifex/mupdf/fitz/OutlineIterator;->update(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public native update(Ljava/lang/String;Ljava/lang/String;Z)V
.end method
