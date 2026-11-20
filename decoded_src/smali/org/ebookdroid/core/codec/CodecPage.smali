.class public interface abstract Lorg/ebookdroid/core/codec/CodecPage;
.super Ljava/lang/Object;
.source "CodecPage.java"


# virtual methods
.method public abstract addAnnotation([F[[Landroid/graphics/PointF;FF)V
.end method

.method public abstract addMarkupAnnotation([Landroid/graphics/PointF;Lcom/foobnix/pdf/info/model/AnnotationType;[F)V
.end method

.method public abstract getAnnotations()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getAnnotationsImpl()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getCharCount()I
.end method

.method public abstract getHeight()I
.end method

.method public abstract getPageHTML()Ljava/lang/String;
.end method

.method public abstract getPageHTMLWithImages()Ljava/lang/String;
.end method

.method public abstract getPageHandle()J
.end method

.method public abstract getPageLinks()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getText()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;
.end method

.method public abstract getWidth()I
.end method

.method public abstract isRecycled()Z
.end method

.method public abstract recycle()V
.end method

.method public abstract renderBitmap(IILandroid/graphics/RectF;Z)Lorg/ebookdroid/common/bitmaps/BitmapRef;
.end method

.method public abstract renderBitmapSimple(IILandroid/graphics/RectF;)Lorg/ebookdroid/common/bitmaps/BitmapRef;
.end method

.method public abstract renderThumbnail(I)Landroid/graphics/Bitmap;
.end method

.method public abstract renderThumbnail(III)Landroid/graphics/Bitmap;
.end method
