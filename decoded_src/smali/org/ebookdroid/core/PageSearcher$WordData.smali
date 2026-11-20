.class public Lorg/ebookdroid/core/PageSearcher$WordData;
.super Ljava/lang/Object;
.source "PageSearcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/core/PageSearcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "WordData"
.end annotation


# instance fields
.field data:Ljava/lang/Object;

.field word:Lorg/ebookdroid/droids/mupdf/codec/TextWord;

.field wordText:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/ebookdroid/droids/mupdf/codec/TextWord;Ljava/lang/Object;)V
    .locals 1

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-object p1, p0, Lorg/ebookdroid/core/PageSearcher$WordData;->word:Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    .line 89
    iput-object p2, p0, Lorg/ebookdroid/core/PageSearcher$WordData;->data:Ljava/lang/Object;

    .line 90
    iget-object p1, p1, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "\\W"

    const-string v0, ""

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/core/PageSearcher$WordData;->wordText:Ljava/lang/String;

    return-void
.end method
