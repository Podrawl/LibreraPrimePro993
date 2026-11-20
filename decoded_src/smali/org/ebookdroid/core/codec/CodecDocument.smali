.class public interface abstract Lorg/ebookdroid/core/codec/CodecDocument;
.super Ljava/lang/Object;
.source "CodecDocument.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ebookdroid/core/codec/CodecDocument$DocSearchNotSupported;
    }
.end annotation


# virtual methods
.method public abstract deleteAnnotation(JI)V
.end method

.method public abstract documentToHtml()Ljava/lang/String;
.end method

.method public abstract getBookAuthor()Ljava/lang/String;
.end method

.method public abstract getBookTitle()Ljava/lang/String;
.end method

.method public abstract getBookType()Lorg/ebookdroid/BookType;
.end method

.method public abstract getDocumentHandle()J
.end method

.method public abstract getEmbeddedThumbnail()Landroid/graphics/Bitmap;
.end method

.method public abstract getFootNotes()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getMediaAttachments()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getMeta(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getMetaKeys()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getOutline()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/OutlineLink;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getPage(I)Lorg/ebookdroid/core/codec/CodecPage;
.end method

.method public abstract getPageCount()I
.end method

.method public abstract getPageCount(III)I
.end method

.method public abstract getPageInfo(I)Lorg/ebookdroid/core/codec/CodecPageInfo;
.end method

.method public abstract getPageInner(I)Lorg/ebookdroid/core/codec/CodecPage;
.end method

.method public abstract getUnifiedPageInfo()Lorg/ebookdroid/core/codec/CodecPageInfo;
.end method

.method public abstract hasChanges()Z
.end method

.method public abstract isRecycled()Z
.end method

.method public abstract recycle()V
.end method

.method public abstract saveAnnotations(Ljava/lang/String;)V
.end method

.method public abstract searchText(ILjava/lang/String;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ebookdroid/core/codec/CodecDocument$DocSearchNotSupported;
        }
    .end annotation
.end method

.method public abstract setMeta(Ljava/lang/String;Ljava/lang/String;)V
.end method
