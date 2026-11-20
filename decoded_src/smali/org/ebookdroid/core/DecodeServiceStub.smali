.class public Lorg/ebookdroid/core/DecodeServiceStub;
.super Ljava/lang/Object;
.source "DecodeServiceStub.java"

# interfaces
.implements Lorg/ebookdroid/core/DecodeService;


# static fields
.field private static final DEFAULT:Lorg/ebookdroid/core/codec/CodecPageInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 34
    new-instance v0, Lorg/ebookdroid/core/codec/CodecPageInfo;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lorg/ebookdroid/core/codec/CodecPageInfo;-><init>(II)V

    sput-object v0, Lorg/ebookdroid/core/DecodeServiceStub;->DEFAULT:Lorg/ebookdroid/core/codec/CodecPageInfo;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addAnnotation(Ljava/util/Map;IFFLcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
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

    return-void
.end method

.method public decodePage(Lorg/ebookdroid/core/ViewState;Lorg/ebookdroid/core/PageTreeNode;)V
    .locals 0

    return-void
.end method

.method public deleteAnnotation(JIILcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JII",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;>;)V"
        }
    .end annotation

    return-void
.end method

.method public getAttachemnts()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getBitmapConfig()Landroid/graphics/Bitmap$Config;
    .locals 1

    .line 210
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    return-object v0
.end method

.method public getCodecDocument()Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getFooterNote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 226
    const-string p1, ""

    return-object p1
.end method

.method public getLinksForPage(I)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public getOutline(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/OutlineLink;",
            ">;>;)V"
        }
    .end annotation

    return-void
.end method

.method public getPageCount()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getPageHTML(I)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getPageInfo(I)Lorg/ebookdroid/core/codec/CodecPageInfo;
    .locals 0

    .line 162
    sget-object p1, Lorg/ebookdroid/core/DecodeServiceStub;->DEFAULT:Lorg/ebookdroid/core/codec/CodecPageInfo;

    return-object p1
.end method

.method public getPages()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/ebookdroid/core/codec/CodecPageHolder;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPixelFormat()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public getTextForPage(I)[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getUnifiedPageInfo()Lorg/ebookdroid/core/codec/CodecPageInfo;
    .locals 1

    .line 152
    sget-object v0, Lorg/ebookdroid/core/DecodeServiceStub;->DEFAULT:Lorg/ebookdroid/core/codec/CodecPageInfo;

    return-object v0
.end method

.method public hasAnnotationChanges()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isPageSizeCacheable()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public open(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public processTextForPages([Lorg/ebookdroid/core/Page;)V
    .locals 0

    return-void
.end method

.method public recycle()V
    .locals 0

    return-void
.end method

.method public restore()V
    .locals 0

    return-void
.end method

.method public saveAnnotations(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    return-void
.end method

.method public searchText(Ljava/lang/String;[Lorg/ebookdroid/core/Page;Lcom/foobnix/android/utils/ResultResponse;Ljava/lang/Runnable;II)V
    .locals 0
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

    return-void
.end method

.method public shutdown()V
    .locals 0

    return-void
.end method

.method public stopDecoding(Lorg/ebookdroid/core/PageTreeNode;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public underlineText(I[Landroid/graphics/PointF;ILcom/foobnix/pdf/info/model/AnnotationType;Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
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

    return-void
.end method

.method public updateAnnotation(I[F[[Landroid/graphics/PointF;FF)V
    .locals 0

    return-void
.end method

.method public updateViewState(Lorg/ebookdroid/core/ViewState;)V
    .locals 0

    return-void
.end method
