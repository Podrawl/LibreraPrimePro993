.class public Lcom/artifex/mupdf/fitz/PDFObject$PDFObjectIterator;
.super Ljava/lang/Object;
.source "PDFObject.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/artifex/mupdf/fitz/PDFObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "PDFObjectIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/artifex/mupdf/fitz/PDFObject;",
        ">;"
    }
.end annotation


# instance fields
.field private isarray:Z

.field private object:Lcom/artifex/mupdf/fitz/PDFObject;

.field private position:I


# direct methods
.method public constructor <init>(Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/PDFObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 294
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 295
    iput-object p2, p0, Lcom/artifex/mupdf/fitz/PDFObject$PDFObjectIterator;->object:Lcom/artifex/mupdf/fitz/PDFObject;

    if-eqz p2, :cond_0

    .line 296
    invoke-virtual {p2}, Lcom/artifex/mupdf/fitz/PDFObject;->isArray()Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/artifex/mupdf/fitz/PDFObject$PDFObjectIterator;->isarray:Z

    const/4 p1, -0x1

    .line 297
    iput p1, p0, Lcom/artifex/mupdf/fitz/PDFObject$PDFObjectIterator;->position:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 3

    .line 301
    iget-object v0, p0, Lcom/artifex/mupdf/fitz/PDFObject$PDFObjectIterator;->object:Lcom/artifex/mupdf/fitz/PDFObject;

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/artifex/mupdf/fitz/PDFObject$PDFObjectIterator;->position:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-virtual {v0}, Lcom/artifex/mupdf/fitz/PDFObject;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    return v2

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public next()Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 2

    .line 305
    iget-object v0, p0, Lcom/artifex/mupdf/fitz/PDFObject$PDFObjectIterator;->object:Lcom/artifex/mupdf/fitz/PDFObject;

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/artifex/mupdf/fitz/PDFObject$PDFObjectIterator;->position:I

    invoke-virtual {v0}, Lcom/artifex/mupdf/fitz/PDFObject;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    .line 308
    iget v0, p0, Lcom/artifex/mupdf/fitz/PDFObject$PDFObjectIterator;->position:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/artifex/mupdf/fitz/PDFObject$PDFObjectIterator;->position:I

    .line 309
    iget-boolean v1, p0, Lcom/artifex/mupdf/fitz/PDFObject$PDFObjectIterator;->isarray:Z

    if-eqz v1, :cond_0

    .line 310
    iget-object v1, p0, Lcom/artifex/mupdf/fitz/PDFObject$PDFObjectIterator;->object:Lcom/artifex/mupdf/fitz/PDFObject;

    invoke-virtual {v1, v0}, Lcom/artifex/mupdf/fitz/PDFObject;->get(I)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object v0

    return-object v0

    .line 312
    :cond_0
    iget-object v1, p0, Lcom/artifex/mupdf/fitz/PDFObject$PDFObjectIterator;->object:Lcom/artifex/mupdf/fitz/PDFObject;

    invoke-static {v1, v0}, Lcom/artifex/mupdf/fitz/PDFObject;->-$$Nest$mgetDictionaryKey(Lcom/artifex/mupdf/fitz/PDFObject;I)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object v0

    return-object v0

    .line 306
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "Object has no more elements"

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 289
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFObject$PDFObjectIterator;->next()Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 1

    .line 316
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
