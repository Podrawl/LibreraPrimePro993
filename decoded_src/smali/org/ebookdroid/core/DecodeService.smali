.class public interface abstract Lorg/ebookdroid/core/DecodeService;
.super Ljava/lang/Object;
.source "DecodeService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ebookdroid/core/DecodeService$DecodeCallback;
    }
.end annotation


# virtual methods
.method public abstract addAnnotation(Ljava/util/Map;IFFLcom/foobnix/android/utils/ResultResponse;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Landroid/graphics/PointF;",
            ">;>;IFF",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;>;>;)V"
        }
    .end annotation
.end method

.method public abstract decodePage(Lorg/ebookdroid/core/ViewState;Lorg/ebookdroid/core/PageTreeNode;)V
.end method

.method public abstract deleteAnnotation(JIILcom/foobnix/android/utils/ResultResponse;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JII",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;>;)V"
        }
    .end annotation
.end method

.method public abstract getAttachemnts()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getBitmapConfig()Landroid/graphics/Bitmap$Config;
.end method

.method public abstract getCodecDocument()Lorg/ebookdroid/core/codec/CodecDocument;
.end method

.method public abstract getFooterNote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getLinksForPage(I)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getOutline(Lcom/foobnix/android/utils/ResultResponse;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/OutlineLink;",
            ">;>;)V"
        }
    .end annotation
.end method

.method public abstract getPageCount()I
.end method

.method public abstract getPageHTML(I)Ljava/lang/String;
.end method

.method public abstract getPageInfo(I)Lorg/ebookdroid/core/codec/CodecPageInfo;
.end method

.method public abstract getPages()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/ebookdroid/core/codec/CodecPageHolder;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getPixelFormat()I
.end method

.method public abstract getTextForPage(I)[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;
.end method

.method public abstract getUnifiedPageInfo()Lorg/ebookdroid/core/codec/CodecPageInfo;
.end method

.method public abstract hasAnnotationChanges()Z
.end method

.method public abstract isPageSizeCacheable()Z
.end method

.method public abstract open(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract processTextForPages([Lorg/ebookdroid/core/Page;)V
.end method

.method public abstract recycle()V
.end method

.method public abstract restore()V
.end method

.method public abstract saveAnnotations(Ljava/lang/String;Ljava/lang/Runnable;)V
.end method

.method public abstract searchText(Ljava/lang/String;[Lorg/ebookdroid/core/Page;Lcom/foobnix/android/utils/ResultResponse;Ljava/lang/Runnable;II)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Lorg/ebookdroid/core/Page;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/Runnable;",
            "II)V"
        }
    .end annotation
.end method

.method public abstract shutdown()V
.end method

.method public abstract stopDecoding(Lorg/ebookdroid/core/PageTreeNode;Ljava/lang/String;)V
.end method

.method public abstract underlineText(I[Landroid/graphics/PointF;ILcom/foobnix/pdf/info/model/AnnotationType;Lcom/foobnix/android/utils/ResultResponse;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Landroid/graphics/PointF;",
            "I",
            "Lcom/foobnix/pdf/info/model/AnnotationType;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;>;)V"
        }
    .end annotation
.end method

.method public abstract updateAnnotation(I[F[[Landroid/graphics/PointF;FF)V
.end method

.method public abstract updateViewState(Lorg/ebookdroid/core/ViewState;)V
.end method
