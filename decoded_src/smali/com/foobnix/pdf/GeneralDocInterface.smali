.class public interface abstract Lcom/foobnix/pdf/GeneralDocInterface;
.super Ljava/lang/Object;
.source "GeneralDocInterface.java"


# virtual methods
.method public abstract addToRecent(Landroid/content/Context;Landroid/net/Uri;)V
.end method

.method public abstract getCurrentPage(Ljava/lang/String;)I
.end method

.method public abstract getFooterNote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getLinksForPage(Ljava/lang/String;I)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getMediaAttachments(Ljava/lang/String;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getOutline(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getPageCount(Ljava/lang/String;Ljava/lang/String;III)I
.end method

.method public abstract getPageHTML(Ljava/lang/String;I)Ljava/lang/String;
.end method

.method public abstract getPageText(Ljava/lang/String;I)[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;
.end method

.method public abstract recyleDoc(Ljava/lang/String;)V
.end method

.method public abstract recylePage(Ljava/lang/String;I)V
.end method
