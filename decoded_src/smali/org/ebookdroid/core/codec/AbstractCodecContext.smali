.class public abstract Lorg/ebookdroid/core/codec/AbstractCodecContext;
.super Ljava/lang/Object;
.source "AbstractCodecContext.java"

# interfaces
.implements Lorg/ebookdroid/core/codec/CodecContext;


# static fields
.field private static final SEQ:Ljava/util/concurrent/atomic/AtomicLong;

.field private static densityDPI:Ljava/lang/Integer;


# instance fields
.field private contextHandle:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lorg/ebookdroid/core/codec/AbstractCodecContext;->SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method protected constructor <init>()V
    .locals 2

    .line 34
    sget-object v0, Lorg/ebookdroid/core/codec/AbstractCodecContext;->SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lorg/ebookdroid/core/codec/AbstractCodecContext;-><init>(J)V

    return-void
.end method

.method protected constructor <init>(J)V
    .locals 0

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    iput-wide p1, p0, Lorg/ebookdroid/core/codec/AbstractCodecContext;->contextHandle:J

    return-void
.end method

.method private static getDensityDPI()I
    .locals 2

    .line 211
    sget-object v0, Lorg/ebookdroid/core/codec/AbstractCodecContext;->densityDPI:Ljava/lang/Integer;

    if-nez v0, :cond_0

    .line 213
    :try_start_0
    sget-object v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->DM:Landroid/util/DisplayMetrics;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "densityDpi"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 214
    sget-object v1, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->DM:Landroid/util/DisplayMetrics;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    sput-object v0, Lorg/ebookdroid/core/codec/AbstractCodecContext;->densityDPI:Ljava/lang/Integer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/16 v0, 0x78

    .line 216
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lorg/ebookdroid/core/codec/AbstractCodecContext;->densityDPI:Ljava/lang/Integer;

    .line 219
    :cond_0
    :goto_0
    sget-object v0, Lorg/ebookdroid/core/codec/AbstractCodecContext;->densityDPI:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public static getFileNameSalt(Ljava/lang/String;)J
    .locals 7

    const-wide/16 v0, 0x0

    .line 70
    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 71
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    add-long/2addr v0, v3

    .line 72
    const-string v3, "getFileNameSalt"

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {p0, v4, v2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v3, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    move-exception p0

    const/4 v2, 0x0

    .line 74
    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-wide v0
.end method

.method public static getSizeInPixels(FF)I
    .locals 2

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-nez v0, :cond_0

    .line 202
    invoke-static {}, Lorg/ebookdroid/core/codec/AbstractCodecContext;->getDensityDPI()I

    move-result p1

    int-to-float p1, p1

    :cond_0
    const/high16 v0, 0x42900000    # 72.0f

    cmpg-float v1, p1, v0

    if-gez v1, :cond_1

    move p1, v0

    :cond_1
    mul-float/2addr p0, p1

    div-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method


# virtual methods
.method protected final finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 140
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method protected freeContext()V
    .locals 0

    return-void
.end method

.method public getBitmapConfig()Landroid/graphics/Bitmap$Config;
    .locals 1

    .line 196
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    return-object v0
.end method

.method public getCacheFileName(Ljava/lang/String;)Ljava/io/File;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public final getContextHandle()J
    .locals 2

    .line 176
    iget-wide v0, p0, Lorg/ebookdroid/core/codec/AbstractCodecContext;->contextHandle:J

    return-wide v0
.end method

.method public isPageSizeCacheable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isParallelPageAccessAvailable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final isRecycled()Z
    .locals 4

    .line 166
    iget-wide v0, p0, Lorg/ebookdroid/core/codec/AbstractCodecContext;->contextHandle:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public openDocument(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 5

    .line 81
    const-string v0, "Open-Document"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 83
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isZip(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 84
    const-string v0, "Open-Document ZIP"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 85
    invoke-virtual {p0, p1, p2}, Lorg/ebookdroid/core/codec/AbstractCodecContext;->openDocumentInnerCanceled(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object p1

    return-object p1

    .line 88
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Open-Document 2 LANG:"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lorg/ebookdroid/core/codec/AbstractCodecContext;->getFileNameSalt(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/ebookdroid/core/codec/AbstractCodecContext;->getCacheFileName(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 91
    sget-object v1, Lorg/ebookdroid/BookType;->ODT:Lorg/ebookdroid/BookType;

    invoke-virtual {v1, p1}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 92
    sget-object v1, Lcom/foobnix/ext/CacheZipUtils;->CACHE_BOOK_DIR:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/foobnix/ext/CacheZipUtils;->removeFiles([Ljava/io/File;Ljava/io/File;)V

    .line 93
    sget-object v1, Lcom/foobnix/ext/CacheZipUtils;->CACHE_BOOK_DIR:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-source"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v2}, Lcom/foobnix/ext/CacheZipUtils;->removeDirs([Ljava/io/File;Ljava/io/File;)V

    :cond_1
    if-eqz v0, :cond_2

    .line 96
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 97
    const-string v0, "Open-Document from cache"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 98
    invoke-virtual {p0, p1, p2}, Lorg/ebookdroid/core/codec/AbstractCodecContext;->openDocumentInnerCanceled(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object p1

    return-object p1

    .line 101
    :cond_2
    sget-object v0, Lcom/foobnix/ext/CacheZipUtils;->cacheLock2:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 102
    invoke-static {}, Lcom/foobnix/ext/CacheZipUtils;->createAllCacheDirs()V

    .line 104
    :try_start_0
    sget-object v0, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->ZipApp:Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    invoke-static {p1, v0}, Lcom/foobnix/ext/CacheZipUtils;->extracIfNeed(Ljava/lang/String;Lcom/foobnix/ext/CacheZipUtils$CacheDir;)Lcom/foobnix/ext/CacheZipUtils$UnZipRes;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/ext/CacheZipUtils$UnZipRes;->unZipPath:Ljava/lang/String;

    .line 105
    const-string v0, "Open-Document extract"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 106
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isValidFile(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    .line 107
    const-string p2, "isValidFile"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 119
    :goto_0
    sget-object p1, Lcom/foobnix/ext/CacheZipUtils;->cacheLock2:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v1

    .line 111
    :cond_3
    :try_start_1
    invoke-virtual {p0, p1, p2}, Lorg/ebookdroid/core/codec/AbstractCodecContext;->openDocumentInnerCanceled(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object p1
    :try_end_1
    .catch Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 119
    sget-object p2, Lcom/foobnix/ext/CacheZipUtils;->cacheLock2:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p1

    :catchall_0
    move-exception p1

    const/4 p2, 0x0

    .line 115
    :try_start_2
    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->w(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto :goto_0

    .line 113
    :catch_0
    new-instance p1, Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordRequiredException;

    invoke-direct {p1}, Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordRequiredException;-><init>()V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    .line 119
    sget-object p2, Lcom/foobnix/ext/CacheZipUtils;->cacheLock2:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 120
    throw p1
.end method

.method public abstract openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
.end method

.method public openDocumentInnerCanceled(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 4

    .line 40
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 41
    invoke-virtual {p0, p1, p2}, Lorg/ebookdroid/core/codec/AbstractCodecContext;->openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object p2

    .line 42
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    long-to-float v0, v2

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "openDocumentInner-time"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 43
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "removeTempFiles1"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object p2
.end method

.method public final recycle()V
    .locals 2

    .line 150
    invoke-virtual {p0}, Lorg/ebookdroid/core/codec/AbstractCodecContext;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 151
    invoke-virtual {p0}, Lorg/ebookdroid/core/codec/AbstractCodecContext;->freeContext()V

    const-wide/16 v0, 0x0

    .line 152
    iput-wide v0, p0, Lorg/ebookdroid/core/codec/AbstractCodecContext;->contextHandle:J

    :cond_0
    return-void
.end method

.method public removeTempFilesIfCancel()V
    .locals 2

    .line 54
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "remove temp files"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "removeTempFiles2"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 55
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x3e8

    .line 58
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 59
    sget-object v0, Lcom/foobnix/ext/CacheZipUtils;->CACHE_BOOK_DIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/ext/CacheZipUtils;->removeFiles([Ljava/io/File;)Z

    .line 60
    sget-object v0, Lcom/foobnix/ext/CacheZipUtils;->CACHE_TEMP:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/ext/CacheZipUtils;->removeFiles([Ljava/io/File;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 62
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->w(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
