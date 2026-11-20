.class public Lorg/ebookdroid/common/bitmaps/Bitmaps;
.super Ljava/lang/Object;
.source "Bitmaps.java"


# static fields
.field private static final DEF_BITMAP_TYPE:Landroid/graphics/Bitmap$Config;

.field private static final threadSlices:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lorg/ebookdroid/common/bitmaps/RawBitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static useDefaultBitmapType:Z


# instance fields
.field private bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;

.field public bounds:Landroid/graphics/Rect;

.field public columns:I

.field public final config:Landroid/graphics/Bitmap$Config;

.field private final lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

.field public final partSize:I

.field public rows:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    sput-object v0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->DEF_BITMAP_TYPE:Landroid/graphics/Bitmap$Config;

    const/4 v0, 0x1

    .line 26
    sput-boolean v0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->useDefaultBitmapType:Z

    .line 28
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->threadSlices:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/ebookdroid/common/bitmaps/BitmapRef;Landroid/graphics/Rect;Z)V
    .locals 10

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 40
    invoke-virtual {p2}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    .line 42
    sget p2, Lorg/ebookdroid/common/bitmaps/BitmapManager;->partSize:I

    iput p2, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    .line 43
    iput-object p3, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bounds:Landroid/graphics/Rect;

    .line 44
    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result p3

    int-to-float p3, p3

    int-to-float v0, p2

    div-float/2addr p3, v0

    float-to-double v0, p3

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p3, v0

    iput p3, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->columns:I

    .line 45
    iget-object p3, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result p3

    int-to-float p3, p3

    int-to-float v0, p2

    div-float/2addr p3, v0

    float-to-double v0, p3

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p3, v0

    iput p3, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->rows:I

    .line 46
    sget-boolean p3, Lorg/ebookdroid/common/bitmaps/Bitmaps;->useDefaultBitmapType:Z

    if-eqz p3, :cond_0

    sget-object p3, Lorg/ebookdroid/common/bitmaps/Bitmaps;->DEF_BITMAP_TYPE:Landroid/graphics/Bitmap$Config;

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p3

    :goto_0
    iput-object p3, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->config:Landroid/graphics/Bitmap$Config;

    .line 47
    iget p3, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->columns:I

    iget v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->rows:I

    mul-int/2addr p3, v0

    new-array p3, p3, [Lorg/ebookdroid/common/bitmaps/BitmapRef;

    iput-object p3, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;

    .line 49
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->hasAlpha()Z

    move-result p3

    .line 50
    sget-object v0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->threadSlices:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/common/bitmaps/RawBitmap;

    if-eqz v1, :cond_1

    .line 51
    iget-object v3, v1, Lorg/ebookdroid/common/bitmaps/RawBitmap;->pixels:[I

    array-length v3, v3

    mul-int v4, p2, p2

    if-lt v3, v4, :cond_1

    iget-boolean v3, v1, Lorg/ebookdroid/common/bitmaps/RawBitmap;->hasAlpha:Z

    if-eq v3, p3, :cond_2

    .line 52
    :cond_1
    new-instance v1, Lorg/ebookdroid/common/bitmaps/RawBitmap;

    invoke-direct {v1, p2, p2, p3}, Lorg/ebookdroid/common/bitmaps/RawBitmap;-><init>(IIZ)V

    .line 53
    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_2
    const/4 p2, 0x0

    move p3, p2

    move v4, p3

    .line 57
    :goto_1
    iget v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->rows:I

    if-ge p3, v0, :cond_8

    move v0, p2

    move v3, v0

    .line 59
    :goto_2
    iget v5, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->columns:I

    if-ge v0, v5, :cond_7

    .line 60
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ":["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "]"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 61
    iget v6, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    iget-object v7, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->config:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v6, v6, v7}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->getBitmap(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object v7

    .line 62
    invoke-virtual {v7}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v8

    .line 64
    iget v5, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->rows:I

    add-int/lit8 v5, v5, -0x1

    if-eq p3, v5, :cond_4

    iget v5, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->columns:I

    add-int/lit8 v5, v5, -0x1

    if-ne v0, v5, :cond_3

    goto :goto_3

    .line 70
    :cond_3
    iget v5, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    move v6, v5

    invoke-virtual/range {v1 .. v6}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->retrieve(Landroid/graphics/Bitmap;IIII)V

    goto :goto_5

    .line 65
    :cond_4
    :goto_3
    iget v5, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    add-int/2addr v5, v3

    iget-object v6, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 66
    iget v6, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    add-int/2addr v6, v4

    iget-object v9, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v9

    invoke-static {v6, v9}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-eqz p4, :cond_5

    .line 67
    sget-object v9, Lorg/ebookdroid/core/PagePaint;->NIGHT:Lorg/ebookdroid/core/PagePaint;

    goto :goto_4

    :cond_5
    sget-object v9, Lorg/ebookdroid/core/PagePaint;->DAY:Lorg/ebookdroid/core/PagePaint;

    :goto_4
    iget-object v9, v9, Lorg/ebookdroid/core/PagePaint;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v9}, Landroid/graphics/Paint;->getColor()I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/graphics/Bitmap;->eraseColor(I)V

    sub-int/2addr v5, v3

    sub-int/2addr v6, v4

    .line 68
    invoke-virtual/range {v1 .. v6}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->retrieve(Landroid/graphics/Bitmap;IIII)V

    :goto_5
    if-eqz p4, :cond_6

    .line 73
    invoke-virtual {v1}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->invert()V

    .line 75
    :cond_6
    invoke-virtual {v1, v8}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->toBitmap(Landroid/graphics/Bitmap;)V

    .line 77
    iget v5, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->columns:I

    mul-int/2addr v5, p3

    add-int/2addr v5, v0

    .line 78
    iget-object v6, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;

    aput-object v7, v6, v5

    add-int/lit8 v0, v0, 0x1

    .line 59
    iget v5, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    add-int/2addr v3, v5

    goto/16 :goto_2

    :cond_7
    add-int/lit8 p3, p3, 0x1

    .line 57
    iget v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    add-int/2addr v4, v0

    goto/16 :goto_1

    :cond_8
    return-void
.end method


# virtual methods
.method clear()[Lorg/ebookdroid/common/bitmaps/BitmapRef;
    .locals 2

    .line 181
    iget-object v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 183
    :try_start_0
    iget-object v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;

    const/4 v1, 0x0

    .line 184
    iput-object v1, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 187
    iget-object v1, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    return-object v0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 188
    throw v0
.end method

.method public draw(Landroid/graphics/Canvas;Lorg/ebookdroid/core/PagePaint;Landroid/graphics/PointF;Landroid/graphics/RectF;Landroid/graphics/RectF;)Z
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v0, p3

    move-object/from16 v8, p4

    move-object/from16 v2, p5

    .line 207
    iget-object v3, v1, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 209
    :try_start_0
    iget-object v3, v1, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;

    const/4 v9, 0x0

    if-eqz v3, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_4

    .line 213
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getClipBounds()Landroid/graphics/Rect;

    .line 214
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 215
    iget v3, v2, Landroid/graphics/RectF;->left:F

    iget v4, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v3, v4

    iget v4, v2, Landroid/graphics/RectF;->top:F

    iget v5, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v4, v5

    iget v5, v2, Landroid/graphics/RectF;->right:F

    iget v6, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v5, v6

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    iget v6, v0, Landroid/graphics/PointF;->y:F

    sub-float v6, v2, v6

    sget-object v7, Landroid/graphics/Region$Op;->INTERSECT:Landroid/graphics/Region$Op;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->clipRect(FFFFLandroid/graphics/Region$Op;)Z

    .line 219
    iget v3, v8, Landroid/graphics/RectF;->left:F

    iget v4, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v3, v4

    .line 220
    iget v4, v8, Landroid/graphics/RectF;->top:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v4, v0

    .line 222
    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v5, v1, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v0, v5

    .line 223
    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v5

    iget-object v6, v1, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    .line 225
    iget v6, v1, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    int-to-float v7, v6

    mul-float/2addr v7, v0

    int-to-float v0, v6

    mul-float/2addr v5, v0

    .line 228
    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    .line 229
    new-instance v8, Landroid/graphics/RectF;

    add-float v10, v3, v7

    add-float v0, v4, v5

    invoke-direct {v8, v3, v4, v10, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 230
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    const/4 v0, 0x1

    move v11, v9

    .line 233
    :goto_0
    iget v12, v1, Lorg/ebookdroid/common/bitmaps/Bitmaps;->rows:I

    if-ge v11, v12, :cond_4

    move v12, v0

    move v13, v9

    .line 234
    :goto_1
    iget v0, v1, Lorg/ebookdroid/common/bitmaps/Bitmaps;->columns:I

    if-ge v13, v0, :cond_3

    mul-int/2addr v0, v11

    add-int/2addr v0, v13

    .line 236
    iget-object v14, v1, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;

    aget-object v0, v14, v0

    if-eqz v0, :cond_2

    .line 238
    invoke-virtual {v4, v8}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 239
    iget-object v14, v0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->bitmap:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v14, :cond_1

    .line 241
    :try_start_1
    iget-object v14, v0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    iget-object v15, v0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    invoke-virtual {v6, v9, v9, v14, v15}, Landroid/graphics/Rect;->set(IIII)V

    .line 242
    iget-object v0, v0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->bitmap:Landroid/graphics/Bitmap;

    invoke-static {v4}, Lorg/emdev/utils/MathUtils;->round(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v14
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object/from16 v15, p2

    :try_start_2
    iget-object v9, v15, Lorg/ebookdroid/core/PagePaint;->bitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v0, v6, v14, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object/from16 v15, p2

    :goto_2
    const/4 v9, 0x0

    .line 244
    :try_start_3
    new-array v14, v9, [Ljava/lang/Object;

    invoke-static {v0, v14}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto :goto_3

    :cond_1
    move-object/from16 v15, p2

    goto :goto_3

    :cond_2
    move-object/from16 v15, p2

    const/4 v12, 0x0

    .line 250
    :goto_3
    iget v0, v8, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, v7

    iput v0, v8, Landroid/graphics/RectF;->left:F

    .line 251
    iget v0, v8, Landroid/graphics/RectF;->right:F

    add-float/2addr v0, v7

    iput v0, v8, Landroid/graphics/RectF;->right:F

    add-int/lit8 v13, v13, 0x1

    const/4 v9, 0x0

    goto :goto_1

    :cond_3
    move-object/from16 v15, p2

    .line 253
    iput v3, v8, Landroid/graphics/RectF;->left:F

    .line 254
    iput v10, v8, Landroid/graphics/RectF;->right:F

    .line 256
    iget v0, v8, Landroid/graphics/RectF;->top:F

    add-float/2addr v0, v5

    iput v0, v8, Landroid/graphics/RectF;->top:F

    .line 257
    iget v0, v8, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v0, v5

    iput v0, v8, Landroid/graphics/RectF;->bottom:F

    add-int/lit8 v11, v11, 0x1

    move v0, v12

    const/4 v9, 0x0

    goto :goto_0

    .line 262
    :cond_4
    invoke-virtual {v2}, Landroid/graphics/Canvas;->restore()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 269
    iget-object v2, v1, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    return v0

    :cond_5
    :goto_4
    iget-object v0, v1, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    const/16 v16, 0x0

    return v16

    :catchall_2
    move-exception v0

    iget-object v2, v1, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 270
    throw v0
.end method

.method protected finalize()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 193
    iget-object v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 195
    :try_start_0
    iget-object v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;

    if-eqz v0, :cond_1

    .line 196
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 197
    invoke-static {v3}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->release(Lorg/ebookdroid/common/bitmaps/BitmapRef;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 199
    iput-object v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 202
    :cond_1
    iget-object v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 203
    throw v0
.end method

.method public hasBitmaps()Z
    .locals 4

    .line 161
    iget-object v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 163
    :try_start_0
    iget-object v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 176
    :goto_0
    iget-object v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    return v1

    :cond_0
    move v0, v1

    .line 166
    :goto_1
    :try_start_1
    iget-object v2, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;

    array-length v3, v2

    if-ge v0, v3, :cond_3

    .line 167
    aget-object v2, v2, v0

    if-nez v2, :cond_1

    goto :goto_0

    .line 170
    :cond_1
    invoke-virtual {v2}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->isRecycled()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 176
    :cond_3
    iget-object v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    const/4 v0, 0x1

    return v0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 177
    throw v0
.end method

.method public reuse(Ljava/lang/String;Lorg/ebookdroid/common/bitmaps/BitmapRef;Landroid/graphics/Rect;Z)Z
    .locals 9

    .line 84
    iget-object v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 86
    :try_start_0
    invoke-virtual {p2}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    .line 87
    sget-boolean p2, Lorg/ebookdroid/common/bitmaps/Bitmaps;->useDefaultBitmapType:Z

    if-eqz p2, :cond_0

    sget-object p2, Lorg/ebookdroid/common/bitmaps/Bitmaps;->DEF_BITMAP_TYPE:Landroid/graphics/Bitmap$Config;

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p2

    .line 88
    :goto_0
    iget-object v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->config:Landroid/graphics/Bitmap$Config;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v7, 0x0

    if-eq p2, v0, :cond_1

    .line 156
    :goto_1
    iget-object p1, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    return v7

    .line 91
    :cond_1
    :try_start_1
    sget p2, Lorg/ebookdroid/common/bitmaps/BitmapManager;->partSize:I

    iget v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    if-eq p2, v0, :cond_2

    goto :goto_1

    .line 95
    :cond_2
    iget-object p2, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;

    .line 96
    invoke-static {p2}, Lorg/emdev/utils/LengthUtils;->length([Ljava/lang/Object;)I

    move-result v0

    .line 98
    iput-object p3, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bounds:Landroid/graphics/Rect;

    .line 99
    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    iget v3, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    int-to-float v3, v3

    div-float/2addr v1, v3

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v1, v3

    iput v1, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->columns:I

    .line 100
    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result p3

    int-to-float p3, p3

    iget v1, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    int-to-float v1, v1

    div-float/2addr p3, v1

    float-to-double v3, p3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int p3, v3

    iput p3, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->rows:I

    .line 101
    iget v1, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->columns:I

    mul-int v3, v1, p3

    new-array v3, v3, [Lorg/ebookdroid/common/bitmaps/BitmapRef;

    iput-object v3, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;

    mul-int/2addr v1, p3

    move p3, v7

    :goto_2
    if-ge p3, v1, :cond_5

    if-ge p3, v0, :cond_3

    .line 108
    iget-object v3, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;

    aget-object v4, p2, p3

    aput-object v4, v3, p3

    if-eqz v4, :cond_3

    .line 109
    invoke-virtual {v4}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->isRecycled()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 110
    iget-object v3, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;

    aget-object v3, v3, p3

    invoke-static {v3}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->release(Lorg/ebookdroid/common/bitmaps/BitmapRef;)V

    .line 111
    iget-object v3, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;

    const/4 v4, 0x0

    aput-object v4, v3, p3

    .line 114
    :cond_3
    iget-object v3, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;

    aget-object v4, v3, p3

    if-nez v4, :cond_4

    .line 115
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ":reuse:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    iget-object v6, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->config:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v5, v5, v6}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->getBitmap(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object v4

    aput-object v4, v3, p3

    .line 117
    :cond_4
    iget-object v3, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;

    aget-object v3, v3, p3

    invoke-virtual {v3}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    const v4, -0xff0001

    invoke-virtual {v3, v4}, Landroid/graphics/Bitmap;->eraseColor(I)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    :cond_5
    :goto_3
    if-ge p3, v0, :cond_6

    .line 120
    aget-object p1, p2, p3

    invoke-static {p1}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->release(Lorg/ebookdroid/common/bitmaps/BitmapRef;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_3

    .line 123
    :cond_6
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->hasAlpha()Z

    move-result p1

    .line 124
    sget-object p2, Lorg/ebookdroid/common/bitmaps/Bitmaps;->threadSlices:Ljava/lang/ThreadLocal;

    invoke-virtual {p2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/ebookdroid/common/bitmaps/RawBitmap;

    if-eqz p3, :cond_7

    .line 125
    iget-object v0, p3, Lorg/ebookdroid/common/bitmaps/RawBitmap;->pixels:[I

    array-length v0, v0

    iget v1, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    mul-int/2addr v1, v1

    if-lt v0, v1, :cond_7

    iget-boolean v0, p3, Lorg/ebookdroid/common/bitmaps/RawBitmap;->hasAlpha:Z

    if-eq v0, p1, :cond_8

    .line 126
    :cond_7
    new-instance p3, Lorg/ebookdroid/common/bitmaps/RawBitmap;

    iget v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    invoke-direct {p3, v0, v0, p1}, Lorg/ebookdroid/common/bitmaps/RawBitmap;-><init>(IIZ)V

    .line 127
    invoke-virtual {p2, p3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_8
    move-object v1, p3

    move p1, v7

    move v4, p1

    .line 131
    :goto_4
    iget p2, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->rows:I

    const/4 p3, 0x1

    if-ge p1, p2, :cond_e

    move p2, v7

    move v3, p2

    .line 133
    :goto_5
    iget v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->columns:I

    if-ge p2, v0, :cond_d

    mul-int/2addr v0, p1

    add-int/2addr v0, p2

    .line 135
    iget-object v5, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bitmaps:[Lorg/ebookdroid/common/bitmaps/BitmapRef;

    aget-object v0, v5, v0

    .line 136
    invoke-virtual {v0}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 138
    iget v5, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->rows:I

    sub-int/2addr v5, p3

    if-eq p1, v5, :cond_a

    iget v5, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->columns:I

    sub-int/2addr v5, p3

    if-ne p2, v5, :cond_9

    goto :goto_6

    .line 145
    :cond_9
    iget v5, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    move v6, v5

    invoke-virtual/range {v1 .. v6}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->retrieve(Landroid/graphics/Bitmap;IIII)V

    goto :goto_8

    .line 139
    :cond_a
    :goto_6
    iget v5, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    add-int/2addr v5, v3

    iget-object v6, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 140
    iget v6, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    add-int/2addr v6, v4

    iget-object v8, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v8}, Landroid/graphics/Rect;->height()I

    move-result v8

    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-eqz p4, :cond_b

    .line 141
    sget-object v8, Lorg/ebookdroid/core/PagePaint;->NIGHT:Lorg/ebookdroid/core/PagePaint;

    iget-object v8, v8, Lorg/ebookdroid/core/PagePaint;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->getColor()I

    move-result v8

    goto :goto_7

    .line 142
    :cond_b
    sget-object v8, Lorg/ebookdroid/core/PagePaint;->DAY:Lorg/ebookdroid/core/PagePaint;

    iget-object v8, v8, Lorg/ebookdroid/core/PagePaint;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->getColor()I

    move-result v8

    .line 141
    :goto_7
    invoke-virtual {v0, v8}, Landroid/graphics/Bitmap;->eraseColor(I)V

    sub-int/2addr v5, v3

    sub-int/2addr v6, v4

    .line 143
    invoke-virtual/range {v1 .. v6}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->retrieve(Landroid/graphics/Bitmap;IIII)V

    :goto_8
    if-eqz p4, :cond_c

    .line 148
    invoke-virtual {v1}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->invert()V

    .line 150
    :cond_c
    invoke-virtual {v1, v0}, Lorg/ebookdroid/common/bitmaps/RawBitmap;->toBitmap(Landroid/graphics/Bitmap;)V

    add-int/lit8 p2, p2, 0x1

    .line 133
    iget v0, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I

    add-int/2addr v3, v0

    goto :goto_5

    :cond_d
    add-int/lit8 p1, p1, 0x1

    .line 131
    iget p2, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->partSize:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/2addr v4, p2

    goto :goto_4

    .line 156
    :cond_e
    iget-object p1, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    return p3

    :catchall_0
    move-exception v0

    move-object p1, v0

    iget-object p2, p0, Lorg/ebookdroid/common/bitmaps/Bitmaps;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 157
    throw p1
.end method
