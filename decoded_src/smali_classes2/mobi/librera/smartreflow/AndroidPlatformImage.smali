.class public Lmobi/librera/smartreflow/AndroidPlatformImage;
.super Ljava/lang/Object;
.source "AndroidPlatformImage.java"

# interfaces
.implements Lmobi/librera/smartreflow/PlatformImage;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lmobi/librera/smartreflow/PlatformImage<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field bitmap:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    invoke-virtual {p0, p1, p2}, Lmobi/librera/smartreflow/AndroidPlatformImage;->create(II)V

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lmobi/librera/smartreflow/AndroidPlatformImage;->bitmap:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public create(II)V
    .locals 1

    .line 33
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lmobi/librera/smartreflow/AndroidPlatformImage;->bitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public getHeight()I
    .locals 1

    .line 48
    iget-object v0, p0, Lmobi/librera/smartreflow/AndroidPlatformImage;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    return v0
.end method

.method public getImage()Landroid/graphics/Bitmap;
    .locals 1

    .line 80
    iget-object v0, p0, Lmobi/librera/smartreflow/AndroidPlatformImage;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public bridge synthetic getImage()Ljava/lang/Object;
    .locals 1

    .line 9
    invoke-virtual {p0}, Lmobi/librera/smartreflow/AndroidPlatformImage;->getImage()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public getPixel(II)[I
    .locals 1

    .line 59
    iget-object v0, p0, Lmobi/librera/smartreflow/AndroidPlatformImage;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result p1

    .line 61
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result p2

    .line 62
    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v0

    .line 63
    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    filled-new-array {p2, v0, p1}, [I

    move-result-object p1

    return-object p1
.end method

.method public getRedPixel(II)I
    .locals 1

    .line 74
    iget-object v0, p0, Lmobi/librera/smartreflow/AndroidPlatformImage;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result p1

    .line 75
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result p1

    return p1
.end method

.method public getWidth()I
    .locals 1

    .line 43
    iget-object v0, p0, Lmobi/librera/smartreflow/AndroidPlatformImage;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    return v0
.end method

.method public isBlackPixel(II)Z
    .locals 2

    .line 69
    invoke-virtual {p0, p1, p2}, Lmobi/librera/smartreflow/AndroidPlatformImage;->getRedPixel(II)I

    move-result p1

    int-to-long p1, p1

    const-wide/16 v0, 0xb4

    cmp-long p1, p1, v0

    if-gez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public load(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lmobi/librera/smartreflow/AndroidPlatformImage;->bitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public bridge synthetic load(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 9
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lmobi/librera/smartreflow/AndroidPlatformImage;->load(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public load(Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lmobi/librera/smartreflow/AndroidPlatformImage;->bitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setPixel(II[I)V
    .locals 3

    const/4 v0, 0x0

    .line 53
    aget v0, p3, v0

    const/4 v1, 0x1

    aget v1, p3, v1

    const/4 v2, 0x2

    aget p3, p3, v2

    invoke-static {v0, v1, p3}, Landroid/graphics/Color;->rgb(III)I

    move-result p3

    .line 54
    iget-object v0, p0, Lmobi/librera/smartreflow/AndroidPlatformImage;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, p1, p2, p3}, Landroid/graphics/Bitmap;->setPixel(III)V

    return-void
.end method
