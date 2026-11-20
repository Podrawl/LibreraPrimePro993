.class public Lorg/ebookdroid/common/bitmaps/BitmapRef;
.super Ljava/lang/Object;
.source "BitmapRef.java"


# static fields
.field private static final SEQ:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field bitmap:Landroid/graphics/Bitmap;

.field gen:J

.field public final height:I

.field public final id:I

.field name:Ljava/lang/String;

.field public final size:I

.field final used:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final width:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 10
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->SEQ:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Bitmap;J)V
    .locals 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    sget-object v0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->SEQ:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    iput v0, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->id:I

    .line 17
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->used:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 24
    iput-object p1, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->bitmap:Landroid/graphics/Bitmap;

    .line 25
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iput v0, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->width:I

    .line 26
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    iput v1, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->height:I

    .line 27
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->getBitmapBufferSize(IILandroid/graphics/Bitmap$Config;)I

    move-result p1

    iput p1, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->size:I

    .line 28
    iput-wide p2, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->gen:J

    return-void
.end method


# virtual methods
.method protected finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 33
    invoke-virtual {p0}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->recycle()V

    return-void
.end method

.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 37
    iget-object v0, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public isRecycled()Z
    .locals 1

    .line 46
    :try_start_0
    iget-object v0, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 47
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x0

    .line 50
    iput-object v0, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->bitmap:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method recycle()V
    .locals 1

    .line 58
    iget-object v0, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 63
    iput-object v0, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->bitmap:Landroid/graphics/Bitmap;

    :cond_0
    return-void
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->bitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BitmapRef [id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/ebookdroid/common/bitmaps/BitmapRef;->size:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
