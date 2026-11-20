.class Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;
.super Ljava/lang/Object;
.source "PageTreeNode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/core/PageTreeNode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BitmapHolder"
.end annotation


# instance fields
.field final ref:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lorg/ebookdroid/common/bitmaps/Bitmaps;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/ebookdroid/core/PageTreeNode;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 220
    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object p1, p0, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->ref:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method


# virtual methods
.method public drawBitmap(Landroid/graphics/Canvas;Lorg/ebookdroid/core/PagePaint;Landroid/graphics/PointF;Landroid/graphics/RectF;Landroid/graphics/RectF;)Z
    .locals 7

    .line 224
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->ref:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lorg/ebookdroid/common/bitmaps/Bitmaps;

    if-eqz v1, :cond_0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    .line 225
    invoke-virtual/range {v1 .. v6}, Lorg/ebookdroid/common/bitmaps/Bitmaps;->draw(Landroid/graphics/Canvas;Lorg/ebookdroid/core/PagePaint;Landroid/graphics/PointF;Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public hasBitmaps()Z
    .locals 1

    .line 245
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->ref:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/common/bitmaps/Bitmaps;

    if-eqz v0, :cond_0

    .line 246
    invoke-virtual {v0}, Lorg/ebookdroid/common/bitmaps/Bitmaps;->hasBitmaps()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public recycle(Ljava/util/List;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/ebookdroid/common/bitmaps/Bitmaps;",
            ">;)Z"
        }
    .end annotation

    .line 250
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->ref:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/common/bitmaps/Bitmaps;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    if-eqz p1, :cond_0

    .line 253
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 255
    :cond_0
    new-array p1, v2, [Lorg/ebookdroid/common/bitmaps/Bitmaps;

    aput-object v0, p1, v1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->release(Ljava/util/List;)V

    :goto_0
    return v2

    :cond_1
    return v1
.end method

.method public reuse(Ljava/lang/String;Lorg/ebookdroid/common/bitmaps/BitmapRef;Landroid/graphics/Rect;)Lorg/ebookdroid/common/bitmaps/Bitmaps;
    .locals 3

    .line 229
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    .line 230
    invoke-static {}, Lorg/ebookdroid/common/settings/CoreSettings;->getInstance()Lorg/ebookdroid/common/settings/CoreSettings;

    move-result-object v0

    .line 232
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    xor-int/lit8 v1, v1, 0x1

    .line 233
    iget-boolean v0, v0, Lorg/ebookdroid/common/settings/CoreSettings;->textureReuseEnabled:Z

    if-eqz v0, :cond_0

    .line 234
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->ref:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/common/bitmaps/Bitmaps;

    if-eqz v0, :cond_0

    .line 236
    invoke-virtual {v0, p1, p2, p3, v1}, Lorg/ebookdroid/common/bitmaps/Bitmaps;->reuse(Ljava/lang/String;Lorg/ebookdroid/common/bitmaps/BitmapRef;Landroid/graphics/Rect;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v0

    .line 241
    :cond_0
    new-instance v0, Lorg/ebookdroid/common/bitmaps/Bitmaps;

    invoke-direct {v0, p1, p2, p3, v1}, Lorg/ebookdroid/common/bitmaps/Bitmaps;-><init>(Ljava/lang/String;Lorg/ebookdroid/common/bitmaps/BitmapRef;Landroid/graphics/Rect;Z)V

    return-object v0
.end method

.method public setBitmap(Lorg/ebookdroid/common/bitmaps/Bitmaps;)V
    .locals 2

    if-nez p1, :cond_0

    goto :goto_0

    .line 266
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->ref:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/common/bitmaps/Bitmaps;

    if-eqz v0, :cond_1

    if-eq v0, p1, :cond_1

    const/4 p1, 0x1

    .line 268
    new-array p1, p1, [Lorg/ebookdroid/common/bitmaps/Bitmaps;

    const/4 v1, 0x0

    aput-object v0, p1, v1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->release(Ljava/util/List;)V

    :cond_1
    :goto_0
    return-void
.end method
