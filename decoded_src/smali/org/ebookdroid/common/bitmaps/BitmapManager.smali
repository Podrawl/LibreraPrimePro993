.class public Lorg/ebookdroid/common/bitmaps/BitmapManager;
.super Ljava/lang/Object;
.source "BitmapManager.java"


# static fields
.field static partSize:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 15
    invoke-static {}, Lorg/ebookdroid/common/settings/CoreSettings;->getInstance()Lorg/ebookdroid/common/settings/CoreSettings;

    move-result-object v0

    iget v0, v0, Lorg/ebookdroid/common/settings/CoreSettings;->bitmapSize:I

    const/4 v1, 0x1

    shl-int v0, v1, v0

    sput v0, Lorg/ebookdroid/common/bitmaps/BitmapManager;->partSize:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBitmap(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Lorg/ebookdroid/common/bitmaps/BitmapRef;
    .locals 0

    .line 18
    new-instance p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;

    sget-object p3, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, p3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    const-wide/16 p2, 0x0

    invoke-direct {p0, p1, p2, p3}, Lorg/ebookdroid/common/bitmaps/BitmapRef;-><init>(Landroid/graphics/Bitmap;J)V

    return-object p0
.end method

.method public static getBitmapBufferSize(IILandroid/graphics/Bitmap$Config;)I
    .locals 0

    .line 44
    invoke-static {p2}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->getPixelSizeInBytes(Landroid/graphics/Bitmap$Config;)I

    move-result p2

    mul-int/2addr p2, p0

    mul-int/2addr p2, p1

    return p2
.end method

.method public static getBitmapBufferSize(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)I
    .locals 1

    if-eqz p0, :cond_0

    .line 50
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p0

    invoke-static {p0}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->getPixelSizeInBytes(Landroid/graphics/Bitmap$Config;)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x4

    .line 52
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    mul-int/2addr p0, v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    mul-int/2addr p0, p1

    return p0
.end method

.method public static getPixelSizeInBytes(Landroid/graphics/Bitmap$Config;)I
    .locals 2

    .line 57
    sget-object v0, Lorg/ebookdroid/common/bitmaps/BitmapManager$1;->$SwitchMap$android$graphics$Bitmap$Config:[I

    invoke-virtual {p0}, Landroid/graphics/Bitmap$Config;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const/4 v1, 0x3

    if-eq p0, v1, :cond_0

    const/4 p0, 0x4

    return p0

    :cond_0
    return v0
.end method

.method public static release(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/ebookdroid/common/bitmaps/Bitmaps;",
            ">;)V"
        }
    .end annotation

    .line 29
    :try_start_0
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->isNotEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 30
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/common/bitmaps/Bitmaps;

    if-eqz v0, :cond_0

    .line 32
    invoke-virtual {v0}, Lorg/ebookdroid/common/bitmaps/Bitmaps;->finalize()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    return-void

    :catchall_0
    move-exception p0

    const/4 v0, 0x0

    .line 38
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static release(Lorg/ebookdroid/common/bitmaps/BitmapRef;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 22
    invoke-virtual {p0}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 23
    invoke-virtual {p0}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    return-void
.end method
