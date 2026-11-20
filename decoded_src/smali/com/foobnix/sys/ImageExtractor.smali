.class public Lcom/foobnix/sys/ImageExtractor;
.super Ljava/lang/Object;
.source "ImageExtractor.java"


# static fields
.field public static final COVER_PAGE:I = -0x1

.field public static final COVER_PAGE_NO_EFFECT:I = -0x2

.field public static final COVER_PAGE_WITH_EFFECT:I = -0x3

.field public static volatile codeCache:Lorg/ebookdroid/core/codec/CodecDocument;

.field public static volatile codecContex:Lorg/ebookdroid/core/codec/CodecContext;

.field private static instance:Lcom/foobnix/sys/ImageExtractor;

.field static pageCount:I

.field public static pathCache:Ljava/lang/String;

.field public static sp:Landroid/content/SharedPreferences;

.field static whCache:I


# instance fields
.field private final c:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    iput-object p1, p0, Lcom/foobnix/sys/ImageExtractor;->c:Landroid/content/Context;

    return-void
.end method

.method public static bitmapToStream(Landroid/graphics/Bitmap;)Ljava/io/ByteArrayInputStream;
    .locals 3

    .line 132
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 134
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x50

    .line 135
    invoke-virtual {p0, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 137
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 138
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 139
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 142
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private bitmapToStreamRAW(Landroid/graphics/Bitmap;)Ljava/io/InputStream;
    .locals 2

    .line 759
    :try_start_0
    const-string v0, "Rerurn bitmapToStreamRAW"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 760
    new-instance v0, Lcom/foobnix/sys/InputStreamBitmap;

    invoke-direct {v0, p1}, Lcom/foobnix/sys/InputStreamBitmap;-><init>(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public static declared-synchronized clearCodeDocument()V
    .locals 5

    const-class v0, Lcom/foobnix/sys/ImageExtractor;

    monitor-enter v0

    .line 153
    :try_start_0
    sget-object v1, Lcom/foobnix/sys/ImageExtractor;->codeCache:Lorg/ebookdroid/core/codec/CodecDocument;

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 154
    sget-object v1, Lcom/foobnix/sys/ImageExtractor;->codeCache:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-interface {v1}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    .line 155
    sput-object v3, Lcom/foobnix/sys/ImageExtractor;->codeCache:Lorg/ebookdroid/core/codec/CodecDocument;

    .line 156
    sput-object v3, Lcom/foobnix/sys/ImageExtractor;->pathCache:Ljava/lang/String;

    .line 157
    const-string v1, "getNewCodecContext codeCache recycle"

    new-array v4, v2, [Ljava/lang/Object;

    invoke-static {v1, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 159
    :cond_0
    sget-object v1, Lcom/foobnix/sys/ImageExtractor;->codecContex:Lorg/ebookdroid/core/codec/CodecContext;

    if-eqz v1, :cond_1

    .line 160
    sget-object v1, Lcom/foobnix/sys/ImageExtractor;->codecContex:Lorg/ebookdroid/core/codec/CodecContext;

    invoke-interface {v1}, Lorg/ebookdroid/core/codec/CodecContext;->recycle()V

    .line 161
    sput-object v3, Lcom/foobnix/sys/ImageExtractor;->codecContex:Lorg/ebookdroid/core/codec/CodecContext;

    .line 162
    const-string v1, "getNewCodecContext codecContex recycle"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 165
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static clearErrors()V
    .locals 1

    .line 113
    sget-object v0, Lcom/foobnix/sys/ImageExtractor;->sp:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    .line 114
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_0
    return-void
.end method

.method public static cropBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 4

    .line 119
    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 120
    new-instance v1, Landroid/graphics/RectF;

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v2, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-static {p1, v0, v1}, Lorg/ebookdroid/core/crop/PageCropper;->getCropBounds(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p1

    .line 121
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p1, Landroid/graphics/RectF;->left:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    .line 122
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget v2, p1, Landroid/graphics/RectF;->top:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 123
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float/2addr v2, v3

    float-to-int v2, v2

    .line 124
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    mul-float/2addr v3, p1

    float-to-int p1, v3

    .line 125
    invoke-static {p0, v0, v1, v2, p1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 126
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    return-object p1
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/foobnix/sys/ImageExtractor;
    .locals 3

    const-class v0, Lcom/foobnix/sys/ImageExtractor;

    monitor-enter v0

    .line 105
    :try_start_0
    sget-object v1, Lcom/foobnix/sys/ImageExtractor;->instance:Lcom/foobnix/sys/ImageExtractor;

    if-nez v1, :cond_0

    .line 106
    new-instance v1, Lcom/foobnix/sys/ImageExtractor;

    invoke-direct {v1, p0}, Lcom/foobnix/sys/ImageExtractor;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/foobnix/sys/ImageExtractor;->instance:Lcom/foobnix/sys/ImageExtractor;

    .line 108
    :cond_0
    const-string v1, "Errors"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    sput-object p0, Lcom/foobnix/sys/ImageExtractor;->sp:Landroid/content/SharedPreferences;

    .line 109
    sget-object p0, Lcom/foobnix/sys/ImageExtractor;->instance:Lcom/foobnix/sys/ImageExtractor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getNewCodecContext(Ljava/lang/String;Ljava/lang/String;II)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 5

    const-class v0, Lcom/foobnix/sys/ImageExtractor;

    monitor-enter v0

    .line 197
    :try_start_0
    sget-object v1, Lcom/foobnix/sys/ImageExtractor;->pathCache:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/foobnix/sys/ImageExtractor;->codeCache:Lorg/ebookdroid/core/codec/CodecDocument;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/foobnix/sys/ImageExtractor;->codeCache:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-interface {v1}, Lorg/ebookdroid/core/codec/CodecDocument;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_0

    .line 198
    const-string p1, "getNewCodecContext cache"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p0, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 199
    sget-object p0, Lcom/foobnix/sys/ImageExtractor;->codeCache:Lorg/ebookdroid/core/codec/CodecDocument;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 201
    :cond_0
    :try_start_1
    const-string v1, "getNewCodecContext new"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p0, v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 203
    invoke-static {}, Lcom/foobnix/sys/ImageExtractor;->clearCodeDocument()V

    const/4 v1, 0x0

    .line 205
    sput v1, Lcom/foobnix/sys/ImageExtractor;->pageCount:I

    const/4 v1, 0x0

    .line 206
    sput-object v1, Lcom/foobnix/sys/ImageExtractor;->pathCache:Ljava/lang/String;

    .line 207
    sput-object v1, Lcom/foobnix/sys/ImageExtractor;->codeCache:Lorg/ebookdroid/core/codec/CodecDocument;

    const/4 v2, -0x1

    .line 208
    sput v2, Lcom/foobnix/sys/ImageExtractor;->whCache:I

    if-lez p2, :cond_1

    if-gtz p3, :cond_2

    .line 211
    :cond_1
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result p2

    .line 212
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result p3

    .line 214
    :cond_2
    const-string v2, "getNewCodecContext after"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 216
    invoke-static {p0}, Lorg/ebookdroid/BookType;->getCodecContextByPath(Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecContext;

    move-result-object v2

    sput-object v2, Lcom/foobnix/sys/ImageExtractor;->codecContex:Lorg/ebookdroid/core/codec/CodecContext;

    .line 218
    const-string v2, " getNewCodecContext CodecContext"

    sget-object v3, Lcom/foobnix/sys/ImageExtractor;->codecContex:Lorg/ebookdroid/core/codec/CodecContext;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 220
    sget-object v2, Lcom/foobnix/sys/ImageExtractor;->codecContex:Lorg/ebookdroid/core/codec/CodecContext;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_3

    .line 221
    monitor-exit v0

    return-object v1

    .line 224
    :cond_3
    :try_start_2
    sget-object v2, Lcom/foobnix/sys/ImageExtractor;->codecContex:Lorg/ebookdroid/core/codec/CodecContext;

    invoke-interface {v2, p0, p1}, Lorg/ebookdroid/core/codec/CodecContext;->openDocument(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object p1

    sput-object p1, Lcom/foobnix/sys/ImageExtractor;->codeCache:Lorg/ebookdroid/core/codec/CodecDocument;

    .line 225
    sget-object p1, Lcom/foobnix/sys/ImageExtractor;->codeCache:Lorg/ebookdroid/core/codec/CodecDocument;

    if-nez p1, :cond_4

    .line 226
    const-string p1, "getNewCodecContext [Open doc is null 1"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 227
    monitor-exit v0

    return-object v1

    .line 230
    :cond_4
    :try_start_3
    const-string p1, "getNewCodecContext CodecContext-fontSizeSp"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/pdf/info/model/BookCSS;->fontSizeSp:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 231
    sget-object p1, Lcom/foobnix/sys/ImageExtractor;->codeCache:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->fontSizeSp:I

    invoke-interface {p1, p2, p3, v1}, Lorg/ebookdroid/core/codec/CodecDocument;->getPageCount(III)I

    move-result p1

    sput p1, Lcom/foobnix/sys/ImageExtractor;->pageCount:I

    .line 232
    sput-object p0, Lcom/foobnix/sys/ImageExtractor;->pathCache:Ljava/lang/String;

    add-int/2addr p3, p2

    .line 233
    sput p3, Lcom/foobnix/sys/ImageExtractor;->whCache:I

    .line 234
    sget-object p0, Lcom/foobnix/sys/ImageExtractor;->codeCache:Lorg/ebookdroid/core/codec/CodecDocument;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method public static init(Lorg/ebookdroid/core/codec/CodecDocument;Ljava/lang/String;)V
    .locals 0

    .line 168
    invoke-static {}, Lcom/foobnix/sys/ImageExtractor;->clearCodeDocument()V

    .line 169
    sput-object p0, Lcom/foobnix/sys/ImageExtractor;->codeCache:Lorg/ebookdroid/core/codec/CodecDocument;

    .line 170
    sput-object p1, Lcom/foobnix/sys/ImageExtractor;->pathCache:Ljava/lang/String;

    return-void
.end method

.method private messageFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;
    .locals 1

    const/4 v0, 0x1

    .line 768
    invoke-static {p1, p2, v0}, Lcom/BaseExtractor;->getBookCoverWithTitle(Ljava/lang/String;Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/sys/ImageExtractor;->bitmapToStream(Landroid/graphics/Bitmap;)Ljava/io/ByteArrayInputStream;

    move-result-object p1

    return-object p1
.end method

.method public static messageFileBitmap(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, 0x1

    .line 239
    invoke-static {p0, p1, v0}, Lcom/BaseExtractor;->getBookCoverWithTitle(Ljava/lang/String;Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized singleCodecContext(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 5

    const-class v0, Lcom/foobnix/sys/ImageExtractor;

    monitor-enter v0

    const/4 v1, 0x0

    .line 176
    :try_start_0
    invoke-static {p0}, Lorg/ebookdroid/BookType;->getCodecContextByPath(Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecContext;

    move-result-object v2

    .line 179
    const-string v3, "CodecContext"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    .line 182
    monitor-exit v0

    return-object v1

    .line 184
    :cond_0
    :try_start_1
    const-string v3, "CodecContext"

    const-string v4, "path12"

    filled-new-array {v4, p0, p1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 185
    invoke-interface {v2, p0, p1}, Lorg/ebookdroid/core/codec/CodecContext;->openDocument(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object p0

    .line 186
    const-string p1, "CodecContext"

    const-string v2, "codecDocument"

    filled-new-array {v2, p0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 187
    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    .line 189
    :try_start_2
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 190
    monitor-exit v0

    return-object v1

    :goto_0
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method


# virtual methods
.method public coverPDFNative(Lcom/foobnix/pdf/info/PageUrl;)Landroid/graphics/Bitmap;
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 245
    :try_start_0
    const-string v2, "Cover-PDF-navite"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 246
    new-instance v2, Landroid/graphics/pdf/PdfRenderer;

    new-instance v3, Ljava/io/File;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/high16 v4, 0x10000000

    invoke-static {v3, v4}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/graphics/pdf/PdfRenderer;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 247
    :try_start_1
    invoke-virtual {v2, v1}, Landroid/graphics/pdf/PdfRenderer;->openPage(I)Landroid/graphics/pdf/PdfRenderer$Page;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 249
    :try_start_2
    invoke-virtual {v3}, Landroid/graphics/pdf/PdfRenderer$Page;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3}, Landroid/graphics/pdf/PdfRenderer$Page;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 250
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result p1

    int-to-float v5, p1

    mul-float/2addr v5, v4

    float-to-int v4, v5

    .line 253
    sget-object v5, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 v4, 0x1

    .line 254
    invoke-virtual {v3, p1, v0, v0, v4}, Landroid/graphics/pdf/PdfRenderer$Page;->render(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Matrix;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v3, :cond_0

    .line 257
    :try_start_3
    invoke-virtual {v3}, Landroid/graphics/pdf/PdfRenderer$Page;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 258
    :cond_0
    :try_start_4
    invoke-virtual {v2}, Landroid/graphics/pdf/PdfRenderer;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    return-object p1

    :catchall_0
    move-exception p1

    if-eqz v3, :cond_1

    .line 247
    :try_start_5
    invoke-virtual {v3}, Landroid/graphics/pdf/PdfRenderer$Page;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v3

    :try_start_6
    invoke-virtual {p1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    .line 246
    :try_start_7
    invoke-virtual {v2}, Landroid/graphics/pdf/PdfRenderer;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v2

    :try_start_8
    invoke-virtual {p1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    :catch_0
    move-exception p1

    .line 260
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public generalCoverWithEffect(Lcom/foobnix/pdf/info/PageUrl;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 5

    .line 395
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getHeight()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, " --- "

    filled-new-array {v0, v1, v4, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "generalCoverWithEffect"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 397
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isBookCoverEffect:Z

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getPage()I

    move-result v0

    const/4 v1, -0x3

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    return-object p2

    .line 398
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getHeight()I

    move-result v0

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v1

    iget-boolean p1, p1, Lcom/foobnix/pdf/info/PageUrl;->tempWithWatermakr:Z

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p2, v0, v1, p1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->scaleCenterCrop(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public getCroppedPage(Lorg/ebookdroid/core/codec/CodecDocument;ILandroid/graphics/Bitmap;)Landroid/util/Pair;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ebookdroid/core/codec/CodecDocument;",
            "I",
            "Landroid/graphics/Bitmap;",
            ")",
            "Landroid/util/Pair<",
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 565
    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v1, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 566
    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v5, 0x0

    invoke-direct {v1, v5, v5, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 568
    invoke-static {p3, v1, v0}, Lorg/ebookdroid/core/crop/PageCropper;->getCropBounds(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v0

    .line 570
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget v4, v0, Landroid/graphics/RectF;->left:F

    iget v6, v0, Landroid/graphics/RectF;->right:F

    sub-float v6, v2, v6

    add-float/2addr v4, v6

    mul-float/2addr v3, v4

    sub-float/2addr v1, v3

    .line 571
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    iget v6, v0, Landroid/graphics/RectF;->top:F

    iget v7, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v2, v7

    add-float/2addr v6, v2

    mul-float/2addr v4, v6

    sub-float/2addr v3, v4

    .line 573
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->recycle()V

    .line 574
    invoke-interface {p1, p2}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object p3

    invoke-interface {p3}, Lorg/ebookdroid/core/codec/CodecPage;->recycle()V

    .line 575
    invoke-interface {p1, p2}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object p1

    float-to-int p2, v1

    float-to-int p3, v3

    invoke-interface {p1, p2, p3, v0, v5}, Lorg/ebookdroid/core/codec/CodecPage;->renderBitmap(IILandroid/graphics/RectF;Z)Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object p1

    invoke-virtual {p1}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    .line 576
    new-instance p2, Landroid/util/Pair;

    invoke-direct {p2, p1, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p2
.end method

.method public getStream(Ljava/lang/String;Ljava/lang/Object;)Ljava/io/InputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 582
    const-string p2, ""

    if-nez p1, :cond_0

    move-object p1, p2

    .line 585
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 588
    sget-object v1, Lcom/foobnix/sys/ImageExtractor;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 589
    const-string v1, "Error-crash"

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 590
    const-string p1, "#crash"

    invoke-direct {p0, p1, p2}, Lcom/foobnix/sys/ImageExtractor;->messageFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 593
    :cond_1
    :try_start_0
    sget-object p2, Lcom/foobnix/sys/ImageExtractor;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const/4 v1, 0x1

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 594
    invoke-virtual {p0, p1, v0}, Lcom/foobnix/sys/ImageExtractor;->getStreamInner(Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 596
    sget-object p2, Lcom/foobnix/sys/ImageExtractor;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-object p1

    :catchall_0
    move-exception p1

    sget-object p2, Lcom/foobnix/sys/ImageExtractor;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 597
    throw p1
.end method

.method public getStreamInner(Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 605
    const-string p2, "#error"

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "url: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "TEST"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 607
    const-string v0, "file://SAFE_RUN-"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 608
    const-string p2, "begin"

    filled-new-array {v0, p2, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "MUPDF!"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 610
    const-string p1, "safe run"

    const-string p2, "stub"

    invoke-direct {p0, p1, p2}, Lcom/foobnix/sys/ImageExtractor;->messageFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 613
    :cond_0
    const-string v0, "http"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 615
    new-instance p2, Lokhttp3/Request$Builder;

    invoke-direct {p2}, Lokhttp3/Request$Builder;-><init>()V

    const-string v0, "User-Agent"

    sget-object v1, Lcom/foobnix/opds/OPDS;->USER_AGENT:Ljava/lang/String;

    .line 616
    invoke-virtual {p2, v0, v1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p2

    .line 617
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/model/AppState;->getAppLang()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Accept-Language"

    invoke-virtual {p2, v1, v0}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p2

    .line 618
    invoke-virtual {p2, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p2

    .line 619
    invoke-virtual {p2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p2

    .line 621
    const-string v0, "https!!!"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 622
    sget-object p1, Lcom/foobnix/opds/OPDS;->client:Lokhttp3/OkHttpClient;

    invoke-virtual {p1, p2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 625
    :cond_1
    const-string v0, "data:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 631
    const-string p2, ","

    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    add-int/2addr p2, v2

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 632
    const-string p2, "Load image data "

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 633
    new-instance p2, Ljava/io/ByteArrayInputStream;

    invoke-static {p1, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    return-object p2

    .line 635
    :cond_2
    const-string v0, "assets:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v3, ""

    if-eqz v0, :cond_3

    .line 636
    sget-object p2, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    const-string v0, "assets://"

    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 639
    :cond_3
    invoke-static {p1}, Lcom/foobnix/pdf/info/PageUrl;->fromString(Ljava/lang/String;)Lcom/foobnix/pdf/info/PageUrl;

    move-result-object p1

    .line 640
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 644
    :try_start_0
    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 645
    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isImagePath(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 646
    iget-object p1, p0, Lcom/foobnix/sys/ImageExtractor;->c:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 648
    :cond_4
    invoke-static {v0}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 649
    invoke-direct {p0, v3, p1}, Lcom/foobnix/sys/ImageExtractor;->messageFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 652
    :cond_5
    const-string v4, "cloud-"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 653
    invoke-static {v0}, Lcom/foobnix/pdf/info/Clouds;->isCacheFileExist(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 654
    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 655
    invoke-direct {p0, v3, p1}, Lcom/foobnix/sys/ImageExtractor;->messageFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 661
    :cond_6
    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isImagePath(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 662
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object p1

    .line 664
    invoke-static {v0}, Lcom/foobnix/pdf/info/Clouds;->getCacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 666
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 669
    :cond_7
    invoke-static {}, Lcom/foobnix/ui2/FileMetaCore;->get()Lcom/foobnix/ui2/FileMetaCore;

    move-result-object v2

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, v4}, Lcom/foobnix/ui2/FileMetaCore;->upadteBasicMeta(Lcom/foobnix/dao2/FileMeta;Ljava/io/File;)V

    .line 670
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/foobnix/ui2/AppDB;->update(Lcom/foobnix/dao2/FileMeta;)V

    .line 672
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->getImageSize()I

    move-result p1

    invoke-static {v0, p1}, Lcom/BaseExtractor;->decodeImage(Ljava/lang/String;I)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 686
    :cond_8
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getPage()I

    move-result v4

    .line 688
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getHeight()I

    move-result v5

    if-nez v5, :cond_9

    .line 689
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v5

    int-to-double v5, v5

    const-wide/high16 v7, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v5, v7

    double-to-int v5, v5

    invoke-virtual {p1, v5}, Lcom/foobnix/pdf/info/PageUrl;->setHeight(I)V

    :cond_9
    const/4 v5, -0x1

    if-eq v4, v5, :cond_10

    const/4 v6, -0x3

    if-ne v4, v6, :cond_a

    goto/16 :goto_2

    :cond_a
    const/4 v6, -0x2

    if-ne v4, v6, :cond_b

    .line 702
    invoke-virtual {p0, p1}, Lcom/foobnix/sys/ImageExtractor;->proccessCoverPage(Lcom/foobnix/pdf/info/PageUrl;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/foobnix/sys/ImageExtractor;->bitmapToStreamRAW(Landroid/graphics/Bitmap;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 704
    :cond_b
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->isDouble()Z

    move-result v4

    if-eqz v4, :cond_f

    .line 705
    const-string v4, "isDouble"

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getHeight()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 706
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppSP;->isDoubleCoverAlone:Z

    if-eqz v4, :cond_c

    .line 707
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getPage()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-virtual {p1, v4}, Lcom/foobnix/pdf/info/PageUrl;->setPage(I)V

    .line 710
    :cond_c
    invoke-virtual {p0, p1}, Lcom/foobnix/sys/ImageExtractor;->proccessOtherPage(Lcom/foobnix/pdf/info/PageUrl;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 711
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getPage()I

    move-result v6

    add-int/2addr v6, v2

    invoke-virtual {p1, v6}, Lcom/foobnix/pdf/info/PageUrl;->setPage(I)V

    .line 714
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getPage()I

    move-result v2

    sget v6, Lcom/foobnix/sys/ImageExtractor;->pageCount:I

    if-ge v2, v6, :cond_d

    .line 715
    invoke-virtual {p0, p1}, Lcom/foobnix/sys/ImageExtractor;->proccessOtherPage(Lcom/foobnix/pdf/info/PageUrl;)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_0

    .line 717
    :cond_d
    invoke-static {v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 718
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 719
    invoke-virtual {v2, v5}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 722
    :goto_0
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 723
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    add-int/2addr v5, v6

    sget-object v6, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v2, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 724
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 725
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBgColor()I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 727
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget-boolean v7, v7, Lcom/foobnix/model/AppState;->isRTLByDefault:Z

    const/4 v8, 0x0

    const/4 v9, 0x0

    if-eqz v7, :cond_e

    .line 728
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    sub-int v7, v2, v7

    div-int/lit8 v7, v7, 0x2

    int-to-float v7, v7

    invoke-virtual {v6, p1, v8, v7, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 729
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    sub-int/2addr v2, v8

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {v6, v4, v7, v2, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_1

    .line 731
    :cond_e
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    sub-int v7, v2, v7

    div-int/lit8 v7, v7, 0x2

    int-to-float v7, v7

    invoke-virtual {v6, v4, v8, v7, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 732
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    sub-int/2addr v2, v8

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {v6, p1, v7, v2, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 735
    :goto_1
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 736
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 737
    invoke-direct {p0, v5}, Lcom/foobnix/sys/ImageExtractor;->bitmapToStreamRAW(Landroid/graphics/Bitmap;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 741
    :cond_f
    invoke-virtual {p0, p1}, Lcom/foobnix/sys/ImageExtractor;->proccessOtherPage(Lcom/foobnix/pdf/info/PageUrl;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/foobnix/sys/ImageExtractor;->bitmapToStreamRAW(Landroid/graphics/Bitmap;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-object p1

    .line 694
    :cond_10
    :goto_2
    :try_start_1
    sput-boolean v1, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isNeedBC:Z

    .line 695
    invoke-virtual {p0, p1}, Lcom/foobnix/sys/ImageExtractor;->proccessCoverPage(Lcom/foobnix/pdf/info/PageUrl;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 696
    invoke-virtual {p0, p1, v4}, Lcom/foobnix/sys/ImageExtractor;->generalCoverWithEffect(Lcom/foobnix/pdf/info/PageUrl;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/foobnix/sys/ImageExtractor;->bitmapToStreamRAW(Landroid/graphics/Bitmap;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 698
    :try_start_2
    sput-boolean v2, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isNeedBC:Z

    return-object p1

    :catchall_0
    move-exception p1

    sput-boolean v2, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isNeedBC:Z

    .line 699
    throw p1
    :try_end_2
    .catch Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    .line 754
    throw p1

    .line 750
    :catch_0
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearMemoryCache()V

    .line 751
    invoke-direct {p0, p2, v3}, Lcom/foobnix/sys/ImageExtractor;->messageFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    :catch_1
    move-exception p1

    .line 747
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->w(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 748
    invoke-direct {p0, p2, v3}, Lcom/foobnix/sys/ImageExtractor;->messageFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 745
    :catch_2
    const-string p1, "#password"

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/foobnix/sys/ImageExtractor;->messageFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method public proccessCoverPage(Lcom/foobnix/pdf/info/PageUrl;)Landroid/graphics/Bitmap;
    .locals 8

    .line 268
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 270
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getHeight()I

    move-result v1

    if-nez v1, :cond_0

    .line 271
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v1

    int-to-double v1, v1

    const-wide/high16 v3, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v1, v3

    double-to-int v1, v1

    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/PageUrl;->setHeight(I)V

    .line 274
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isFolderPreview:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    .line 275
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 276
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 277
    sget-object v0, Lcom/foobnix/pdf/info/io/SearchCore;->SUPPORTED_EXT_FILES_ONLY:Lcom/foobnix/pdf/info/io/SearchCore$SupportedExtFilesOnly;

    invoke-virtual {v1, v0}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 278
    array-length v3, v0

    if-nez v3, :cond_1

    goto :goto_1

    .line 292
    :cond_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 293
    array-length v4, v0

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_2

    aget-object v6, v0, v5

    .line 294
    new-instance v7, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v6}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 296
    :cond_2
    invoke-static {v3}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->sortItems(Ljava/util/List;)V

    .line 297
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    .line 299
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v5

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v1

    .line 300
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/foobnix/dao2/FileMeta;->setFilesCount(Ljava/lang/Integer;)V

    .line 302
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isHideReadBook:Z

    if-eqz v3, :cond_3

    .line 303
    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->countReadBooks([Ljava/io/File;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/foobnix/dao2/FileMeta;->setReadCount(Ljava/lang/Integer;)V

    .line 306
    :cond_3
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/foobnix/ui2/AppDB;->save(Lcom/foobnix/dao2/FileMeta;)V

    move-object v0, v4

    goto :goto_2

    .line 280
    :cond_4
    :goto_1
    sget-object p1, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_145_folder_open:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 281
    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighth()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 282
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    .line 283
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    sget-object v3, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    .line 282
    invoke-static {v0, v1, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 284
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 285
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v4

    invoke-virtual {p1, v2, v2, v3, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 286
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-object v0

    .line 314
    :cond_5
    :goto_2
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v1

    .line 316
    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getState()Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "FileMeta-State"

    invoke-static {v4, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 318
    const-string v3, "proccessCoverPage fileMeta"

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 320
    invoke-static {}, Lcom/foobnix/ui2/FileMetaCore;->get()Lcom/foobnix/ui2/FileMetaCore;

    move-result-object v3

    sget-object v4, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->ZipApp:Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/foobnix/ext/CalirbeExtractor;->isCalibre(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_7

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getState()Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    sget v7, Lcom/foobnix/ui2/FileMetaCore;->STATE_FULL:I

    if-eq v5, v7, :cond_6

    goto :goto_3

    :cond_6
    move v5, v2

    goto :goto_4

    :cond_7
    :goto_3
    move v5, v6

    :goto_4
    invoke-virtual {v3, v0, v4, v5}, Lcom/foobnix/ui2/FileMetaCore;->getEbookMeta(Ljava/lang/String;Lcom/foobnix/ext/CacheZipUtils$CacheDir;Z)Lcom/foobnix/ext/EbookMeta;

    move-result-object v0

    .line 321
    invoke-virtual {v0}, Lcom/foobnix/ext/EbookMeta;->getUnzipPath()Ljava/lang/String;

    move-result-object v3

    .line 323
    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getState()Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    sget v5, Lcom/foobnix/ui2/FileMetaCore;->STATE_FULL:I

    if-eq v4, v5, :cond_8

    .line 325
    invoke-static {}, Lcom/foobnix/ui2/FileMetaCore;->get()Lcom/foobnix/ui2/FileMetaCore;

    move-result-object v4

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1, v5}, Lcom/foobnix/ui2/FileMetaCore;->upadteBasicMeta(Lcom/foobnix/dao2/FileMeta;Ljava/io/File;)V

    .line 326
    invoke-static {}, Lcom/foobnix/ui2/FileMetaCore;->get()Lcom/foobnix/ui2/FileMetaCore;

    move-result-object v4

    invoke-virtual {v4, v1, v0}, Lcom/foobnix/ui2/FileMetaCore;->udpateFullMeta(Lcom/foobnix/dao2/FileMeta;Lcom/foobnix/ext/EbookMeta;)V

    .line 328
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/foobnix/ui2/AppDB;->save(Lcom/foobnix/dao2/FileMeta;)V

    .line 331
    :cond_8
    invoke-virtual {p1, v3}, Lcom/foobnix/pdf/info/PageUrl;->setPath(Ljava/lang/String;)V

    .line 332
    const-string v4, "proccessCoverPage unZipPath"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 336
    iget-object v4, v0, Lcom/foobnix/ext/EbookMeta;->coverImage:[B

    if-eqz v4, :cond_9

    .line 337
    iget-object v0, v0, Lcom/foobnix/ext/EbookMeta;->coverImage:[B

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v2

    invoke-static {v0, v2}, Lcom/BaseExtractor;->arrayToBitmap([BI)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 338
    const-string v2, "Calibre-image"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto/16 :goto_9

    .line 339
    :cond_9
    sget-object v0, Lorg/ebookdroid/BookType;->EPUB:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, v3}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 340
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getPath()Ljava/lang/String;

    move-result-object v2

    const-string v4, "EPUB"

    filled-new-array {v4, v0, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "getBookCover-Epub"

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 341
    invoke-static {}, Lcom/foobnix/ext/EpubExtractor;->get()Lcom/foobnix/ext/EpubExtractor;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/foobnix/ext/EpubExtractor;->getBookCover(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v2

    invoke-static {v0, v2}, Lcom/BaseExtractor;->arrayToBitmap([BI)Landroid/graphics/Bitmap;

    move-result-object v0

    goto/16 :goto_9

    .line 342
    :cond_a
    invoke-static {v3}, Lcom/foobnix/pdf/info/ExtUtils;->isLibreFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1a

    sget-object v0, Lorg/ebookdroid/BookType;->ODT:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, v3}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1a

    if-eqz v3, :cond_b

    const-string v0, ".docx"

    invoke-virtual {v3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto/16 :goto_8

    .line 344
    :cond_b
    sget-object v0, Lorg/ebookdroid/BookType;->FB2:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, v3}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 345
    invoke-static {}, Lcom/foobnix/ext/Fb2Extractor;->get()Lcom/foobnix/ext/Fb2Extractor;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/foobnix/ext/Fb2Extractor;->getBookCover(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v2

    invoke-static {v0, v2}, Lcom/BaseExtractor;->arrayToBitmap([BI)Landroid/graphics/Bitmap;

    move-result-object v0

    goto/16 :goto_9

    .line 346
    :cond_c
    sget-object v0, Lorg/ebookdroid/BookType;->MOBI:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, v3}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 347
    invoke-static {v3}, Lcom/foobnix/ext/MobiExtract;->getBookCover(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v2

    invoke-static {v0, v2}, Lcom/BaseExtractor;->arrayToBitmap([BI)Landroid/graphics/Bitmap;

    move-result-object v0

    goto/16 :goto_9

    .line 348
    :cond_d
    sget-object v0, Lorg/ebookdroid/BookType;->RTF:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, v3}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 349
    invoke-static {v3}, Lcom/foobnix/ext/RtfExtract;->getImageCover(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v2

    invoke-static {v0, v2}, Lcom/BaseExtractor;->arrayToBitmap([BI)Landroid/graphics/Bitmap;

    move-result-object v0

    goto/16 :goto_9

    .line 350
    :cond_e
    sget-object v0, Lorg/ebookdroid/BookType;->PDF:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, v3}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 351
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v0, v3, :cond_f

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Integer;

    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    const/4 v2, -0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v6

    const/4 v2, -0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v0, v3

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 352
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getPage()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 353
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "Native-PDF-cover"

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 354
    invoke-virtual {p0, p1}, Lcom/foobnix/sys/ImageExtractor;->coverPDFNative(Lcom/foobnix/pdf/info/PageUrl;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_1b

    .line 356
    const-string v0, "error"

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 357
    invoke-virtual {p0, p1}, Lcom/foobnix/sys/ImageExtractor;->proccessOtherPage(Lcom/foobnix/pdf/info/PageUrl;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto/16 :goto_9

    .line 360
    :cond_f
    invoke-virtual {p0, p1}, Lcom/foobnix/sys/ImageExtractor;->proccessOtherPage(Lcom/foobnix/pdf/info/PageUrl;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto/16 :goto_9

    .line 362
    :cond_10
    sget-object v0, Lorg/ebookdroid/BookType;->DJVU:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, v3}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_19

    sget-object v0, Lorg/ebookdroid/BookType;->TIFF:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, v3}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto/16 :goto_7

    .line 365
    :cond_11
    sget-object v0, Lorg/ebookdroid/BookType;->CBZ:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, v3}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    sget-object v0, Lorg/ebookdroid/BookType;->CBR:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, v3}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_6

    .line 367
    :cond_12
    sget-object v0, Lorg/ebookdroid/BookType;->FOLDER:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, v3}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 368
    invoke-static {v3}, Lorg/ebookdroid/droids/FolderContext;->getBookCover(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v2

    invoke-static {v0, v2}, Lcom/BaseExtractor;->arrayToBitmap([BI)Landroid/graphics/Bitmap;

    move-result-object v0

    goto/16 :goto_9

    .line 369
    :cond_13
    invoke-static {v3}, Lcom/foobnix/pdf/info/ExtUtils;->isFileArchive(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 370
    invoke-static {v3}, Lcom/foobnix/pdf/info/ExtUtils;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 371
    invoke-static {v3}, Lcom/foobnix/ext/CbzCbrExtractor;->getBookCover(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v3

    invoke-static {v2, v3}, Lcom/BaseExtractor;->arrayToBitmap([BI)Landroid/graphics/Bitmap;

    move-result-object v2

    if-nez v2, :cond_14

    .line 373
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "  ["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "..."

    invoke-static {v2, v0, v6}, Lcom/BaseExtractor;->getBookCoverWithTitle(Ljava/lang/String;Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_5

    :cond_14
    move-object v0, v2

    .line 375
    :goto_5
    iput-boolean v6, p1, Lcom/foobnix/pdf/info/PageUrl;->tempWithWatermakr:Z

    goto :goto_9

    .line 376
    :cond_15
    invoke-static {v3}, Lcom/foobnix/pdf/info/ExtUtils;->isFontFile(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 377
    const-string v0, "font"

    const-string v2, ""

    invoke-static {v0, v2, v6}, Lcom/BaseExtractor;->getBookCoverWithTitle(Ljava/lang/String;Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 378
    iput-boolean v6, p1, Lcom/foobnix/pdf/info/PageUrl;->tempWithWatermakr:Z

    goto :goto_9

    .line 379
    :cond_16
    const-string v0, "SUMMARY.md"

    invoke-virtual {v3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 380
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->gitbook:I

    invoke-static {v0, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 381
    const-string v2, "SUMMARY_MD"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_9

    :cond_17
    const/4 v0, 0x0

    goto :goto_9

    .line 366
    :cond_18
    :goto_6
    invoke-static {v3}, Lcom/foobnix/ext/CbzCbrExtractor;->getBookCover(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v2

    invoke-static {v0, v2}, Lcom/BaseExtractor;->arrayToBitmap([BI)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_9

    .line 363
    :cond_19
    :goto_7
    invoke-virtual {p0, p1}, Lcom/foobnix/sys/ImageExtractor;->proccessOtherPage(Lcom/foobnix/pdf/info/PageUrl;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 364
    const-string v2, "BookType.DJVU"

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_9

    .line 343
    :cond_1a
    :goto_8
    invoke-static {}, Lcom/foobnix/ext/OdtExtractor;->get()Lcom/foobnix/ext/OdtExtractor;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/foobnix/ext/OdtExtractor;->getBookCover(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v2

    invoke-static {v0, v2}, Lcom/BaseExtractor;->arrayToBitmap([BI)Landroid/graphics/Bitmap;

    move-result-object v0

    :cond_1b
    :goto_9
    if-nez v0, :cond_1c

    .line 385
    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getAuthor()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v6}, Lcom/BaseExtractor;->getBookCoverWithTitle(Ljava/lang/String;Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 386
    iput-boolean v6, p1, Lcom/foobnix/pdf/info/PageUrl;->tempWithWatermakr:Z

    .line 389
    :cond_1c
    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getAuthor()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "udpateFullMeta ImageExtractor"

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public proccessOtherPage(Lcom/foobnix/pdf/info/PageUrl;)Landroid/graphics/Bitmap;
    .locals 18

    .line 415
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getPage()I

    move-result v0

    .line 416
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 419
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getPage()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Page-Number OTHER"

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 420
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getPage()I

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eq v2, v3, :cond_1

    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getPage()I

    move-result v2

    const/4 v3, -0x2

    if-eq v2, v3, :cond_1

    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getPage()I

    move-result v2

    const/4 v3, -0x3

    if-ne v2, v3, :cond_0

    goto :goto_0

    :cond_0
    move v2, v5

    goto :goto_1

    :cond_1
    :goto_0
    move v2, v4

    :goto_1
    if-gez v0, :cond_2

    move v0, v5

    .line 426
    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->isCrop()Z

    .line 431
    const-string v3, ""

    if-eqz v2, :cond_3

    .line 432
    invoke-static {v1, v3}, Lcom/foobnix/sys/ImageExtractor;->singleCodecContext(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v3

    goto :goto_2

    .line 434
    :cond_3
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getHeight()I

    move-result v7

    invoke-static {v1, v3, v6, v7}, Lcom/foobnix/sys/ImageExtractor;->getNewCodecContext(Ljava/lang/String;Ljava/lang/String;II)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v3

    :goto_2
    const/4 v6, 0x0

    .line 437
    const-string v7, "TEST"

    if-nez v3, :cond_4

    .line 438
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "codecDocument == null"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object v6

    .line 442
    :cond_4
    invoke-interface {v3, v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getPageInfo(I)Lorg/ebookdroid/core/codec/CodecPageInfo;

    move-result-object v8

    if-nez v8, :cond_5

    .line 444
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "pageInfo is null"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object v6

    .line 450
    :cond_5
    new-instance v6, Landroid/graphics/RectF;

    const/4 v7, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v7, v9, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 451
    iget v6, v8, Lorg/ebookdroid/core/codec/CodecPageInfo;->height:I

    int-to-float v6, v6

    iget v10, v8, Lorg/ebookdroid/core/codec/CodecPageInfo;->width:I

    int-to-float v10, v10

    div-float/2addr v6, v10

    .line 452
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getHeight()I

    move-result v10

    int-to-float v10, v10

    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v10, v11

    .line 455
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getWidth()I

    move-result v11

    int-to-float v12, v11

    mul-float/2addr v12, v6

    float-to-int v12, v12

    .line 458
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v13, v14}, [Ljava/lang/Object;

    move-result-object v13

    const-string v14, "Bitmap"

    invoke-static {v14, v13}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 459
    iget v13, v8, Lorg/ebookdroid/core/codec/CodecPageInfo;->width:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    iget v8, v8, Lorg/ebookdroid/core/codec/CodecPageInfo;->height:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v13, v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v13, "Bitmap pageInfo.height"

    invoke-static {v13, v8}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 462
    invoke-interface {v3, v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object v8

    .line 464
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, v7, v7, v9, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 472
    invoke-interface {v8, v11, v12, v0, v5}, Lorg/ebookdroid/core/codec/CodecPage;->renderBitmap(IILandroid/graphics/RectF;Z)Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object v7

    .line 474
    invoke-virtual {v7}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v11

    .line 476
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getRotate()I

    move-result v7

    if-lez v7, :cond_6

    .line 477
    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    .line 478
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getRotate()I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v7, v9}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 479
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    const/16 v17, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v16, v7

    invoke-static/range {v11 .. v17}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 480
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    move-object v11, v7

    .line 484
    :cond_6
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getNumber()I

    move-result v7

    if-nez v7, :cond_7

    goto :goto_4

    .line 486
    :cond_7
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getNumber()I

    move-result v7

    const/4 v9, 0x2

    if-ne v7, v4, :cond_8

    .line 487
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    div-int/2addr v4, v9

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    invoke-static {v11, v5, v5, v4, v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 488
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    :goto_3
    move-object v11, v4

    goto :goto_4

    .line 490
    :cond_8
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getNumber()I

    move-result v4

    if-ne v4, v9, :cond_9

    .line 491
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    div-int/2addr v4, v9

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    div-int/2addr v7, v9

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    invoke-static {v11, v4, v5, v7, v9}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 492
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_3

    .line 496
    :cond_9
    :goto_4
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->isCrop()Z

    move-result v4

    if-eqz v4, :cond_b

    .line 497
    sget-object v4, Lorg/ebookdroid/BookType;->DJVU:Lorg/ebookdroid/BookType;

    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 498
    sget v4, Lorg/ebookdroid/core/crop/PageCropper;->MAX_WIDTH:I

    sget v7, Lorg/ebookdroid/core/crop/PageCropper;->MAX_HEIGHT:I

    invoke-interface {v8, v4, v7, v0}, Lorg/ebookdroid/core/codec/CodecPage;->renderBitmapSimple(IILandroid/graphics/RectF;)Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 499
    invoke-static {v11, v0}, Lcom/foobnix/sys/ImageExtractor;->cropBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 500
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_5

    .line 503
    :cond_a
    invoke-static {v11, v11}, Lcom/foobnix/sys/ImageExtractor;->cropBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 507
    :cond_b
    :goto_5
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isSmartReflow:Z

    if-eqz v0, :cond_c

    .line 509
    :try_start_0
    new-instance v0, Lmobi/librera/smartreflow/AndroidPlatformImage;

    invoke-direct {v0, v11}, Lmobi/librera/smartreflow/AndroidPlatformImage;-><init>(Landroid/graphics/Bitmap;)V

    .line 511
    new-instance v4, Lmobi/librera/smartreflow/SmartReflow1;

    invoke-direct {v4}, Lmobi/librera/smartreflow/SmartReflow1;-><init>()V

    .line 512
    invoke-virtual {v4, v0}, Lmobi/librera/smartreflow/SmartReflow1;->process(Lmobi/librera/smartreflow/PlatformImage;)V

    .line 514
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-double v12, v0

    const-wide v14, 0x3fe3333333333333L    # 0.6

    mul-double/2addr v12, v14

    double-to-int v0, v12

    int-to-float v7, v0

    mul-float/2addr v7, v10

    float-to-int v7, v7

    .line 516
    const-string v9, "SmartReflow"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    filled-new-array {v12, v13, v6, v10}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v9, v6}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 517
    new-instance v6, Lmobi/librera/smartreflow/AndroidPlatformImage;

    invoke-direct {v6, v0, v7}, Lmobi/librera/smartreflow/AndroidPlatformImage;-><init>(II)V

    .line 518
    invoke-virtual {v4, v6}, Lmobi/librera/smartreflow/SmartReflow1;->reflow(Lmobi/librera/smartreflow/PlatformImage;)V

    .line 519
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    .line 520
    invoke-virtual {v6}, Lmobi/librera/smartreflow/AndroidPlatformImage;->getImage()Landroid/graphics/Bitmap;

    move-result-object v11
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    :catch_0
    move-exception v0

    .line 522
    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v0, v4}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 526
    :cond_c
    :goto_6
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->isInvert()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 527
    new-instance v0, Lorg/ebookdroid/common/bitmaps/RawBitmap;

    new-instance v4, Landroid/graphics/Rect;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    invoke-direct {v4, v5, v5, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {v0, v11, v4}, Lorg/ebookdroid/common/bitmaps/RawBitmap;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)V

    .line 528
    invoke-virtual {v0}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->invert()V

    .line 529
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    .line 530
    invoke-virtual {v0}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->toBitmap()Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v11

    .line 534
    :cond_d
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->isDoText()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {v8}, Lorg/ebookdroid/core/codec/CodecPage;->isRecycled()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v3}, Lorg/ebookdroid/core/codec/CodecDocument;->isRecycled()Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    filled-new-array {v0, v4, v6}, [Ljava/lang/Object;

    move-result-object v0

    const-string v4, "pageUrl"

    invoke-static {v4, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 535
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->isDoText()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-interface {v8}, Lorg/ebookdroid/core/codec/CodecPage;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-interface {v3}, Lorg/ebookdroid/core/codec/CodecDocument;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_10

    .line 538
    invoke-interface {v8}, Lorg/ebookdroid/core/codec/CodecPage;->getText()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    move-result-object v0

    .line 539
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesText:Landroid/util/SparseArray;

    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getPage()I

    move-result v6

    invoke-virtual {v4, v6, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 540
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesLinks:Landroid/util/SparseArray;

    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getPage()I

    move-result v6

    invoke-interface {v8}, Lorg/ebookdroid/core/codec/CodecPage;->getPageLinks()Ljava/util/List;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 541
    sget-object v4, Lorg/ebookdroid/BookType;->PDF:Lorg/ebookdroid/BookType;

    invoke-virtual {v4, v1}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 542
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesAnnotation:Landroid/util/SparseArray;

    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/PageUrl;->getPage()I

    move-result v4

    invoke-interface {v8}, Lorg/ebookdroid/core/codec/CodecPage;->getAnnotations()Ljava/util/List;

    move-result-object v6

    invoke-virtual {v1, v4, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_e
    if-eqz v0, :cond_f

    .line 544
    array-length v5, v0

    :cond_f
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "pageUrl Load-page-text"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 548
    :cond_10
    invoke-interface {v8}, Lorg/ebookdroid/core/codec/CodecPage;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_11

    .line 549
    invoke-interface {v8}, Lorg/ebookdroid/core/codec/CodecPage;->recycle()V

    :cond_11
    if-eqz v2, :cond_12

    .line 552
    invoke-interface {v3}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    :cond_12
    if-nez v2, :cond_13

    .line 555
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isNeedBookBackgroundImage()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 556
    invoke-static {v11}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->updateWithBackground(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v11

    :cond_13
    return-object v11
.end method

.method public proccessOtherPage(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 2

    .line 407
    :try_start_0
    invoke-static {p1}, Lcom/foobnix/pdf/info/PageUrl;->fromString(Ljava/lang/String;)Lcom/foobnix/pdf/info/PageUrl;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/foobnix/sys/ImageExtractor;->proccessOtherPage(Lcom/foobnix/pdf/info/PageUrl;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 409
    :catch_0
    const-string p1, ""

    const/4 v0, 0x1

    const-string v1, "error"

    invoke-static {v1, p1, v0}, Lcom/BaseExtractor;->getBookCoverWithTitle(Ljava/lang/String;Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method
