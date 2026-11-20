.class Ltest/TestActivity$DrawingThread;
.super Landroid/os/HandlerThread;
.source "TestActivity.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltest/TestActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DrawingThread"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltest/TestActivity$DrawingThread$DrawingItem;
    }
.end annotation


# static fields
.field private static final MSG_ADD:I = 0x64

.field private static final MSG_CLEAR:I = 0x66

.field private static final MSG_MOVE:I = 0x65


# instance fields
.field private bPaint:Landroid/graphics/Paint;

.field private mDrawingHeight:I

.field private mDrawingSurface:Landroid/view/SurfaceHolder;

.field private mDrawingWidth:I

.field private mIcon:Landroid/graphics/Bitmap;

.field private mLocations:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ltest/TestActivity$DrawingThread$DrawingItem;",
            ">;"
        }
    .end annotation
.end field

.field private mPaint:Landroid/graphics/Paint;

.field private mReceiver:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/view/SurfaceHolder;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 149
    const-string v0, "DrawingThread"

    invoke-direct {p0, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 150
    iput-object p1, p0, Ltest/TestActivity$DrawingThread;->mDrawingSurface:Landroid/view/SurfaceHolder;

    .line 151
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ltest/TestActivity$DrawingThread;->mLocations:Ljava/util/ArrayList;

    .line 152
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Ltest/TestActivity$DrawingThread;->mPaint:Landroid/graphics/Paint;

    .line 153
    iput-object p2, p0, Ltest/TestActivity$DrawingThread;->mIcon:Landroid/graphics/Bitmap;

    .line 155
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Ltest/TestActivity$DrawingThread;->bPaint:Landroid/graphics/Paint;

    const/high16 p2, -0x10000

    .line 156
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 157
    iget-object p1, p0, Ltest/TestActivity$DrawingThread;->bPaint:Landroid/graphics/Paint;

    const/high16 p2, 0x40000000    # 2.0f

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 158
    iget-object p1, p0, Ltest/TestActivity$DrawingThread;->bPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method public addItem(II)V
    .locals 2

    .line 250
    iget-object v0, p0, Ltest/TestActivity$DrawingThread;->mReceiver:Landroid/os/Handler;

    const/16 v1, 0x64

    invoke-static {v0, v1, p1, p2}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object p1

    .line 251
    iget-object p2, p0, Ltest/TestActivity$DrawingThread;->mReceiver:Landroid/os/Handler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public clearItems()V
    .locals 2

    .line 255
    iget-object v0, p0, Ltest/TestActivity$DrawingThread;->mReceiver:Landroid/os/Handler;

    const/16 v1, 0x66

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .locals 14

    .line 179
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    :goto_0
    move-object v5, p0

    goto/16 :goto_8

    .line 190
    :pswitch_0
    iget-object p1, p0, Ltest/TestActivity$DrawingThread;->mLocations:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    goto :goto_0

    .line 194
    :pswitch_1
    iget-object p1, p0, Ltest/TestActivity$DrawingThread;->mDrawingSurface:Landroid/view/SurfaceHolder;

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v3

    .line 195
    invoke-virtual {v3}, Landroid/graphics/Canvas;->save()I

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    const/high16 p1, -0x1000000

    .line 202
    invoke-virtual {v3, p1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 204
    sget p1, Ltest/TestActivity;->dx:I

    mul-int/lit8 p1, p1, 0x3

    int-to-float p1, p1

    sget v0, Ltest/TestActivity;->dy:I

    mul-int/lit8 v0, v0, 0x3

    int-to-float v0, v0

    invoke-virtual {v3, p1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 205
    sget p1, Ltest/TestActivity;->zoom:F

    sget v0, Ltest/TestActivity;->zoom:F

    invoke-virtual {v3, p1, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 209
    iget p1, p0, Ltest/TestActivity$DrawingThread;->mDrawingWidth:I

    sub-int/2addr p1, v2

    int-to-float v6, p1

    iget p1, p0, Ltest/TestActivity$DrawingThread;->mDrawingHeight:I

    sub-int/2addr p1, v2

    int-to-float v7, p1

    iget-object v8, p0, Ltest/TestActivity$DrawingThread;->bPaint:Landroid/graphics/Paint;

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 212
    iget-object p1, p0, Ltest/TestActivity$DrawingThread;->mLocations:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltest/TestActivity$DrawingThread$DrawingItem;

    .line 214
    iget v4, v0, Ltest/TestActivity$DrawingThread$DrawingItem;->x:I

    iget-boolean v5, v0, Ltest/TestActivity$DrawingThread$DrawingItem;->horizontal:Z

    const/4 v6, 0x5

    const/4 v7, -0x5

    if-eqz v5, :cond_1

    move v5, v6

    goto :goto_2

    :cond_1
    move v5, v7

    :goto_2
    add-int/2addr v4, v5

    iput v4, v0, Ltest/TestActivity$DrawingThread$DrawingItem;->x:I

    .line 215
    iget v4, v0, Ltest/TestActivity$DrawingThread$DrawingItem;->x:I

    iget v5, p0, Ltest/TestActivity$DrawingThread;->mDrawingWidth:I

    iget-object v8, p0, Ltest/TestActivity$DrawingThread;->mIcon:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    sub-int/2addr v5, v8

    if-lt v4, v5, :cond_2

    .line 216
    iput-boolean v1, v0, Ltest/TestActivity$DrawingThread$DrawingItem;->horizontal:Z

    goto :goto_3

    .line 217
    :cond_2
    iget v4, v0, Ltest/TestActivity$DrawingThread$DrawingItem;->x:I

    if-gtz v4, :cond_3

    .line 218
    iput-boolean v2, v0, Ltest/TestActivity$DrawingThread$DrawingItem;->horizontal:Z

    .line 220
    :cond_3
    :goto_3
    iget v4, v0, Ltest/TestActivity$DrawingThread$DrawingItem;->y:I

    iget-boolean v5, v0, Ltest/TestActivity$DrawingThread$DrawingItem;->vertical:Z

    if-eqz v5, :cond_4

    goto :goto_4

    :cond_4
    move v6, v7

    :goto_4
    add-int/2addr v4, v6

    iput v4, v0, Ltest/TestActivity$DrawingThread$DrawingItem;->y:I

    .line 221
    iget v4, v0, Ltest/TestActivity$DrawingThread$DrawingItem;->y:I

    iget v5, p0, Ltest/TestActivity$DrawingThread;->mDrawingHeight:I

    iget-object v6, p0, Ltest/TestActivity$DrawingThread;->mIcon:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    sub-int/2addr v5, v6

    if-lt v4, v5, :cond_5

    .line 222
    iput-boolean v1, v0, Ltest/TestActivity$DrawingThread$DrawingItem;->vertical:Z

    goto :goto_5

    .line 223
    :cond_5
    iget v4, v0, Ltest/TestActivity$DrawingThread$DrawingItem;->y:I

    if-gtz v4, :cond_6

    .line 224
    iput-boolean v2, v0, Ltest/TestActivity$DrawingThread$DrawingItem;->vertical:Z

    .line 227
    :cond_6
    :goto_5
    iget-object v4, p0, Ltest/TestActivity$DrawingThread;->mIcon:Landroid/graphics/Bitmap;

    iget v5, v0, Ltest/TestActivity$DrawingThread$DrawingItem;->x:I

    int-to-float v5, v5

    iget v0, v0, Ltest/TestActivity$DrawingThread$DrawingItem;->y:I

    int-to-float v0, v0

    iget-object v6, p0, Ltest/TestActivity$DrawingThread;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v4, v5, v0, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_1

    .line 231
    :cond_7
    invoke-virtual {v3}, Landroid/graphics/Canvas;->restore()V

    .line 235
    iget-object p1, p0, Ltest/TestActivity$DrawingThread;->mDrawingSurface:Landroid/view/SurfaceHolder;

    invoke-interface {p1, v3}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    goto/16 :goto_0

    .line 183
    :pswitch_2
    new-instance v4, Ltest/TestActivity$DrawingThread$DrawingItem;

    iget v6, p1, Landroid/os/Message;->arg1:I

    iget v7, p1, Landroid/os/Message;->arg2:I

    .line 184
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    const-wide/16 v10, 0x0

    cmp-long p1, v8, v10

    if-nez p1, :cond_8

    move v8, v2

    goto :goto_6

    :cond_8
    move v8, v1

    .line 185
    :goto_6
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v12

    .line 184
    invoke-static {v12, v13}, Ljava/lang/Math;->round(D)J

    move-result-wide v12

    cmp-long p1, v12, v10

    if-nez p1, :cond_9

    move v9, v2

    goto :goto_7

    :cond_9
    move v9, v1

    :goto_7
    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Ltest/TestActivity$DrawingThread$DrawingItem;-><init>(Ltest/TestActivity$DrawingThread;IIZZ)V

    .line 186
    iget-object p1, v5, Ltest/TestActivity$DrawingThread;->mLocations:Ljava/util/ArrayList;

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 239
    :goto_8
    iget-object p1, v5, Ltest/TestActivity$DrawingThread;->mReceiver:Landroid/os/Handler;

    const/16 v0, 0x65

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return v2

    :pswitch_data_0
    .packed-switch 0x64
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onLooperPrepared()V
    .locals 2

    .line 165
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p0}, Ltest/TestActivity$DrawingThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Ltest/TestActivity$DrawingThread;->mReceiver:Landroid/os/Handler;

    const/16 v1, 0x65

    .line 167
    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public quit()Z
    .locals 2

    .line 173
    iget-object v0, p0, Ltest/TestActivity$DrawingThread;->mReceiver:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 174
    invoke-super {p0}, Landroid/os/HandlerThread;->quit()Z

    move-result v0

    return v0
.end method

.method public updateSize(II)V
    .locals 0

    .line 244
    iput p1, p0, Ltest/TestActivity$DrawingThread;->mDrawingWidth:I

    .line 245
    iput p2, p0, Ltest/TestActivity$DrawingThread;->mDrawingHeight:I

    return-void
.end method
