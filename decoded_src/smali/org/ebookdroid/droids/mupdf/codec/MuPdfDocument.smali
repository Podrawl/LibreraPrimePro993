.class public Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;
.super Lorg/ebookdroid/core/codec/AbstractCodecDocument;
.source "MuPdfDocument.java"


# static fields
.field public static final FORMAT_PDF:I = 0x0

.field public static final META_INFO_AUTHOR:Ljava/lang/String; = "info:Author"

.field public static final META_INFO_CREATIONDATE:Ljava/lang/String; = "info:CreationDate"

.field public static final META_INFO_CREATOR:Ljava/lang/String; = "info:Creator"

.field public static final META_INFO_KEYWORDS:Ljava/lang/String; = "info:Keywords"

.field public static final META_INFO_MODIFICATIONDATE:Ljava/lang/String; = "info:ModDate"

.field public static final META_INFO_PRODUCER:Ljava/lang/String; = "info:Producer"

.field public static final META_INFO_SUBJECT:Ljava/lang/String; = "info:Subject"

.field public static final META_INFO_TITLE:Ljava/lang/String; = "info:Title"

.field private static cacheCount:I

.field private static cacheHandle:J

.field private static cacheSize:J

.field private static cacheWH:I


# instance fields
.field bookType:Lorg/ebookdroid/BookType;

.field private fname:Ljava/lang/String;

.field private volatile footNotes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field h:I

.field private isEpub:Z

.field isHasChanges:Z

.field private volatile mediaAttachment:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private pagesCount:I

.field w:I


# direct methods
.method static bridge synthetic -$$Nest$smgetMeta(JLjava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getMeta(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;ILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 52
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    .line 53
    invoke-virtual {v0, p3}, Lcom/foobnix/pdf/info/model/BookCSS;->toCssString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 52
    invoke-static {p2, p3, p4, v0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->openFile(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Lorg/ebookdroid/core/codec/AbstractCodecDocument;-><init>(Lorg/ebookdroid/core/codec/CodecContext;J)V

    const/4 p1, 0x0

    .line 45
    iput-boolean p1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->isEpub:Z

    const/4 p2, -0x1

    .line 48
    iput p2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->pagesCount:I

    .line 344
    iput-boolean p1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->isHasChanges:Z

    .line 54
    iput-object p3, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->fname:Ljava/lang/String;

    .line 55
    invoke-static {p3}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->isEpub:Z

    .line 56
    invoke-static {p3}, Lorg/ebookdroid/BookType;->getByUri(Ljava/lang/String;)Lorg/ebookdroid/BookType;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->bookType:Lorg/ebookdroid/BookType;

    return-void
.end method

.method static synthetic access$000(Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;)J
    .locals 2

    .line 27
    iget-wide v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->documentHandle:J

    return-wide v0
.end method

.method private native deleteAnnotationInternal(JJI)V
.end method

.method private static native free(J)V
.end method

.method public static native getFzVersion()Ljava/lang/String;
.end method

.method private static native getMeta(JLjava/lang/String;)Ljava/lang/String;
.end method

.method private static native getPageCount(JIII)I
.end method

.method private getPageCountSafe(JIII)I
    .locals 4

    .line 152
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getPageCountSafe w h size"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 154
    sget-wide v0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->cacheHandle:J

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    int-to-long v0, p5

    sget-wide v2, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->cacheSize:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    add-int v0, p3, p4

    sget v1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->cacheWH:I

    if-ne v0, v1, :cond_0

    .line 155
    sget p1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->cacheCount:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "getPageCount from cache"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 156
    sget p1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->cacheCount:I

    return p1

    .line 158
    :cond_0
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 160
    :try_start_0
    sput-wide p1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->cacheHandle:J

    int-to-long v0, p5

    .line 161
    sput-wide v0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->cacheSize:J

    add-int v0, p3, p4

    .line 162
    sput v0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->cacheWH:I

    .line 163
    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 164
    const-string p1, "getPageCount"

    const-string p2, "getPageCount isRecycled"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 173
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    const/4 p1, 0x0

    return p1

    .line 167
    :cond_1
    :try_start_1
    invoke-static {p1, p2, p3, p4, p5}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getPageCount(JIII)I

    move-result p1

    sput p1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->cacheCount:I

    .line 168
    const-string p2, "getPageCount put to  cache"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 169
    sget p1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->cacheCount:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 173
    sget-object p2, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return p1

    :catchall_0
    move-exception p1

    sget-object p2, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 174
    throw p1

    .line 173
    :catch_0
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    const/4 p1, -0x1

    return p1
.end method

.method private getPageCountWithException(JIII)I
    .locals 6

    .line 143
    invoke-static {p5}, Lcom/foobnix/android/utils/Dips;->spToPx(I)I

    move-result v5

    move-object v0, p0

    move-wide v1, p1

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getPageCountSafe(JIII)I

    move-result p1

    return p1
.end method

.method static native getPageInfo(JILorg/ebookdroid/core/codec/CodecPageInfo;)I
.end method

.method private native hasChangesInternal(J)Z
.end method

.method static normalizeLinkTargetRect(JILandroid/graphics/RectF;I)V
    .locals 1

    and-int/lit8 p4, p4, 0xf

    if-nez p4, :cond_0

    const/4 p0, 0x0

    .line 63
    iput p0, p3, Landroid/graphics/RectF;->left:F

    iput p0, p3, Landroid/graphics/RectF;->right:F

    .line 64
    iput p0, p3, Landroid/graphics/RectF;->top:F

    iput p0, p3, Landroid/graphics/RectF;->bottom:F

    return-void

    .line 68
    :cond_0
    new-instance p4, Lorg/ebookdroid/core/codec/CodecPageInfo;

    invoke-direct {p4}, Lorg/ebookdroid/core/codec/CodecPageInfo;-><init>()V

    .line 69
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 71
    :try_start_0
    invoke-static {p0, p1, p2, p4}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getPageInfo(JILorg/ebookdroid/core/codec/CodecPageInfo;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
    sget-object p0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 76
    iget p0, p3, Landroid/graphics/RectF;->left:F

    .line 77
    iget p1, p3, Landroid/graphics/RectF;->top:F

    .line 79
    iget p2, p4, Lorg/ebookdroid/core/codec/CodecPageInfo;->rotation:I

    div-int/lit8 p2, p2, 0x5a

    rem-int/lit8 p2, p2, 0x2

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p2, :cond_1

    .line 80
    iget p2, p4, Lorg/ebookdroid/core/codec/CodecPageInfo;->height:I

    int-to-float p2, p2

    div-float/2addr p0, p2

    iput p0, p3, Landroid/graphics/RectF;->left:F

    iput p0, p3, Landroid/graphics/RectF;->right:F

    .line 81
    iget p0, p4, Lorg/ebookdroid/core/codec/CodecPageInfo;->width:I

    int-to-float p0, p0

    div-float/2addr p1, p0

    sub-float/2addr v0, p1

    iput v0, p3, Landroid/graphics/RectF;->top:F

    iput v0, p3, Landroid/graphics/RectF;->bottom:F

    return-void

    .line 83
    :cond_1
    iget p2, p4, Lorg/ebookdroid/core/codec/CodecPageInfo;->width:I

    int-to-float p2, p2

    div-float/2addr p0, p2

    iput p0, p3, Landroid/graphics/RectF;->left:F

    iput p0, p3, Landroid/graphics/RectF;->right:F

    .line 84
    iget p0, p4, Lorg/ebookdroid/core/codec/CodecPageInfo;->height:I

    int-to-float p0, p0

    div-float/2addr p1, p0

    sub-float/2addr v0, p1

    iput v0, p3, Landroid/graphics/RectF;->top:F

    iput v0, p3, Landroid/graphics/RectF;->bottom:F

    return-void

    :catchall_0
    move-exception p0

    .line 73
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 74
    throw p0
.end method

.method private static native open(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IFILjava/lang/String;I)J
.end method

.method private static openFile(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)J
    .locals 12

    .line 103
    const-string v10, "TEST"

    .line 0
    const-string v11, "Open document "

    const-string v0, " MB "

    .line 103
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 105
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->allocatedMemorySize:I

    const/high16 v3, 0x100000

    mul-int/2addr v1, v3

    .line 107
    const-string v3, "allocatedMemory"

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->allocatedMemorySize:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v4, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 108
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v9, v0, Lcom/foobnix/model/AppState;->enableImageScale:Z

    .line 110
    const-string v0, "accel cache1"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v3, Lorg/ebookdroid/droids/EpubContext;

    invoke-direct {v3}, Lorg/ebookdroid/droids/EpubContext;-><init>()V

    invoke-virtual {v3, p1}, Lorg/ebookdroid/droids/EpubContext;->getCacheFileName(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 112
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "+accel"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 113
    sget-object v3, Lcom/foobnix/ext/CacheZipUtils;->CACHE_BOOK_DIR:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/foobnix/ext/CacheZipUtils;->CACHE_TEMP:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    .line 114
    const-string v0, "accel cache2"

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v8, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 117
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->documentStyle:I

    sget v3, Lcom/foobnix/pdf/info/model/BookCSS;->STYLES_ONLY_USER:I

    if-ne v0, v3, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    move v5, v0

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget v6, v0, Lcom/foobnix/pdf/info/model/BookCSS;->imageScale:F

    .line 118
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v7, v0, Lcom/foobnix/model/AppState;->antiAliasLevel:I

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v0, v1

    move v1, p0

    .line 116
    invoke-static/range {v0 .. v9}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->open(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IFILjava/lang/String;I)J

    move-result-wide v0

    .line 119
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v10, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 120
    const-string v3, "Open document css "

    filled-new-array {v3, p3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v10, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 121
    const-string v3, "Open document isImageScale "

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v10, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 122
    const-string v3, "MUPDF! >>> open [document]"

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v4, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_1

    .line 131
    sget-object v2, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-wide v0

    .line 125
    :cond_1
    :try_start_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Document is corrupted"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 131
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 132
    throw v0
.end method

.method private native saveInternal(JLjava/lang/String;)V
.end method

.method private static native setMetaData(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method


# virtual methods
.method public deleteAnnotation(JI)V
    .locals 7

    .line 378
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 380
    :try_start_0
    iget-wide v2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->documentHandle:J

    move-object v1, p0

    move-wide v4, p1

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->deleteAnnotationInternal(JJI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 382
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object p2, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 383
    throw p1
.end method

.method public documentToHtml()Ljava/lang/String;
    .locals 4

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 199
    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getPageCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 201
    invoke-virtual {p0, v2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object v3

    .line 202
    invoke-interface {v3}, Lorg/ebookdroid/core/codec/CodecPage;->getPageHTML()Ljava/lang/String;

    move-result-object v3

    .line 203
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 205
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected freeDocument()V
    .locals 2

    .line 279
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const-wide/16 v0, -0x1

    .line 281
    :try_start_0
    sput-wide v0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->cacheHandle:J

    .line 282
    iget-wide v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->documentHandle:J

    invoke-static {v0, v1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->free(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 284
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 287
    iget-wide v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->documentHandle:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->fname:Ljava/lang/String;

    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "MUPDF! <<< recycle [document]"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :catchall_0
    move-exception v0

    .line 284
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 285
    throw v0
.end method

.method public getBookAuthor()Ljava/lang/String;
    .locals 1

    .line 337
    const-string v0, "info:Author"

    invoke-virtual {p0, v0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getBookTitle()Ljava/lang/String;
    .locals 1

    .line 333
    const-string v0, "info:Title"

    invoke-virtual {p0, v0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getBookType()Lorg/ebookdroid/BookType;
    .locals 1

    .line 194
    iget-object v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->bookType:Lorg/ebookdroid/BookType;

    return-object v0
.end method

.method public getFootNotes()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 209
    iget-object v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->footNotes:Ljava/util/Map;

    return-object v0
.end method

.method public getH()I
    .locals 1

    .line 258
    iget v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->h:I

    if-lez v0, :cond_0

    return v0

    :cond_0
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v0

    return v0
.end method

.method public getMediaAttachments()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 394
    iget-object v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->mediaAttachment:Ljava/util/List;

    return-object v0
.end method

.method public getMeta(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 291
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 295
    :try_start_0
    iget-wide v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->documentHandle:J

    invoke-static {v0, v1, p1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getMeta(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 328
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object p1

    :catchall_0
    move-exception p1

    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 329
    throw p1
.end method

.method public declared-synchronized getOutline()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/OutlineLink;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 217
    :try_start_0
    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 218
    const-string v0, "getOutline doc isRecycled"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 219
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 221
    :cond_0
    :try_start_1
    new-instance v0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;

    invoke-direct {v0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;-><init>()V

    .line 222
    invoke-virtual {v0, p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->getOutline(Lorg/ebookdroid/core/codec/AbstractCodecDocument;)Ljava/util/List;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public getPageCount()I
    .locals 8

    .line 231
    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getW()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getH()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->fontSizeSp:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "MuPdfDocument,getPageCount"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 232
    iget-wide v3, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->documentHandle:J

    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getW()I

    move-result v5

    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getH()I

    move-result v6

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget v7, v0, Lcom/foobnix/pdf/info/model/BookCSS;->fontSizeSp:I

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getPageCountWithException(JIII)I

    move-result v0

    return v0
.end method

.method public getPageCount(III)I
    .locals 6

    iget-boolean v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->isEpub:Z

    invoke-static {p2, v0}, Lorg/ebookdroid/droids/mupdf/codec/NoGaps;->height(IZ)I

    move-result p2

    invoke-static {}, Lorg/ebookdroid/droids/mupdf/codec/NoGaps;->clear()V

    .line 246
    iput p1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->w:I

    .line 247
    iput p2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->h:I

    .line 248
    iget-wide v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->documentHandle:J

    move-object v0, p0

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getPageCountWithException(JIII)I

    move-result p1

    .line 249
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "count"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p2, p3, v0, v1, v2}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "MuPdfDocument,, getPageCount"

    invoke-static {p3, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return p1
.end method

.method public getPageInfo(I)Lorg/ebookdroid/core/codec/CodecPageInfo;
    .locals 4

    move v3, p1

    .line 262
    new-instance v0, Lorg/ebookdroid/core/codec/CodecPageInfo;

    invoke-direct {v0}, Lorg/ebookdroid/core/codec/CodecPageInfo;-><init>()V

    .line 263
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 265
    :try_start_0
    iget-wide v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->documentHandle:J

    add-int/lit8 p1, p1, 0x1

    invoke-static {v1, v2, p1, v0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getPageInfo(JILorg/ebookdroid/core/codec/CodecPageInfo;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, -0x1

    if-ne p1, v1, :cond_0

    .line 274
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    const/4 p1, 0x0

    return-object p1

    .line 270
    :cond_0
    :try_start_1
    iget p1, v0, Lorg/ebookdroid/core/codec/CodecPageInfo;->rotation:I

    add-int/lit16 p1, p1, 0x168

    rem-int/lit16 p1, p1, 0x168

    iput p1, v0, Lorg/ebookdroid/core/codec/CodecPageInfo;->rotation:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 274
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    iget-boolean p1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->isEpub:Z

    invoke-static {p0, v0, v3, p1}, Lorg/ebookdroid/droids/mupdf/codec/NoGaps;->fixInfo(Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;Lorg/ebookdroid/core/codec/CodecPageInfo;IZ)V

    return-object v0

    :catchall_0
    move-exception p1

    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 275
    throw p1
.end method

.method public getPageInner(I)Lorg/ebookdroid/core/codec/CodecPage;
    .locals 0

    add-int/lit8 p1, p1, 0x1

    .line 226
    invoke-static {p0, p1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->createPage(Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;I)Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;

    move-result-object p1

    return-object p1
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 180
    iget-object v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->fname:Ljava/lang/String;

    return-object v0
.end method

.method public getUnifiedPageInfo()Lorg/ebookdroid/core/codec/CodecPageInfo;
    .locals 3

    .line 236
    iget-boolean v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->isEpub:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 237
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "MuPdfDocument, getUnifiedPageInfo"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 238
    new-instance v0, Lorg/ebookdroid/core/codec/CodecPageInfo;

    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getW()I

    move-result v1

    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getH()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lorg/ebookdroid/core/codec/CodecPageInfo;-><init>(II)V

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getW()I
    .locals 1

    .line 254
    iget v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->w:I

    if-lez v0, :cond_0

    return v0

    :cond_0
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v0

    return v0
.end method

.method public hasChanges()Z
    .locals 2

    .line 348
    iget-boolean v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->isHasChanges:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 349
    const-string v0, "hasChanges cache"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v0, 0x1

    return v0

    .line 352
    :cond_0
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 354
    :try_start_0
    const-string v0, "hasChanges internal"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 355
    iget-wide v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->documentHandle:J

    invoke-direct {p0, v0, v1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->hasChangesInternal(J)Z

    move-result v0

    iput-boolean v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->isHasChanges:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 358
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v0

    :catchall_0
    move-exception v0

    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 359
    throw v0
.end method

.method public saveAnnotations(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    .line 363
    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "Save Annotations saveInternal 1"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 364
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 366
    :try_start_0
    iget-wide v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->documentHandle:J

    invoke-direct {p0, v1, v2, p1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->saveInternal(JLjava/lang/String;)V

    .line 367
    const-string p1, "Save Annotations saveInternal 2"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 369
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 370
    throw p1
.end method

.method public searchText(ILjava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ebookdroid/core/codec/CodecDocument$DocSearchNotSupported;
        }
    .end annotation

    .line 374
    new-instance p1, Lorg/ebookdroid/core/codec/CodecDocument$DocSearchNotSupported;

    invoke-direct {p1}, Lorg/ebookdroid/core/codec/CodecDocument$DocSearchNotSupported;-><init>()V

    throw p1
.end method

.method public setFootNotes(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 213
    iput-object p1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->footNotes:Ljava/util/Map;

    return-void
.end method

.method public setMediaAttachment(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 390
    iput-object p1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->mediaAttachment:Ljava/util/List;

    return-void
.end method

.method public setMeta(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 184
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 186
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setMetaData"

    filled-new-array {v1, p1, p2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 187
    iget-wide v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->documentHandle:J

    invoke-static {v0, v1, p1, p2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->setMetaData(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 189
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    sget-object p2, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 190
    throw p1
.end method
