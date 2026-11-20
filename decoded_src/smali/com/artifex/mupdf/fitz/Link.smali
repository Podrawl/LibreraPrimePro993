.class public Lcom/artifex/mupdf/fitz/Link;
.super Ljava/lang/Object;
.source "Link.java"


# instance fields
.field private pointer:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 28
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method protected constructor <init>(J)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/Link;->pointer:J

    return-void
.end method

.method public static isExternal(Ljava/lang/String;)Z
    .locals 9

    const/4 v0, 0x0

    .line 54
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x5a

    const/16 v3, 0x7a

    const/16 v4, 0x41

    const/16 v5, 0x61

    if-lt v1, v5, :cond_0

    if-le v1, v3, :cond_1

    :cond_0
    if-lt v1, v4, :cond_8

    if-le v1, v2, :cond_1

    goto :goto_2

    :cond_1
    const/4 v1, 0x1

    move v6, v1

    .line 58
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v6, v7, :cond_8

    .line 60
    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v5, :cond_2

    if-le v7, v3, :cond_7

    :cond_2
    if-lt v7, v4, :cond_3

    if-le v7, v2, :cond_7

    :cond_3
    const/16 v8, 0x30

    if-lt v7, v8, :cond_4

    const/16 v8, 0x39

    if-le v7, v8, :cond_7

    :cond_4
    const/16 v8, 0x2b

    if-eq v7, v8, :cond_7

    const/16 v8, 0x2d

    if-eq v7, v8, :cond_7

    const/16 v8, 0x2e

    if-ne v7, v8, :cond_5

    goto :goto_1

    :cond_5
    const/16 p0, 0x3a

    if-ne v7, p0, :cond_6

    return v1

    :cond_6
    return v0

    :cond_7
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_8
    :goto_2
    return v0
.end method


# virtual methods
.method public destroy()V
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Link;->finalize()V

    return-void
.end method

.method protected native finalize()V
.end method

.method public native getBounds()Lcom/artifex/mupdf/fitz/Rect;
.end method

.method public native getURI()Ljava/lang/String;
.end method

.method public isExternal()Z
    .locals 1

    .line 50
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Link;->getURI()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/artifex/mupdf/fitz/Link;->isExternal(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public native setBounds(Lcom/artifex/mupdf/fitz/Rect;)V
.end method

.method public native setURI(Ljava/lang/String;)V
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Link(bounds="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Link;->getBounds()Lcom/artifex/mupdf/fitz/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Link;->getURI()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
