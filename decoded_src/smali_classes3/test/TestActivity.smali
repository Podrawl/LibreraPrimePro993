.class public Ltest/TestActivity;
.super Landroid/app/Activity;
.source "TestActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltest/TestActivity$DrawingThread;
    }
.end annotation


# static fields
.field static dx:I = 0x0

.field static dy:I = 0x0

.field static zoom:F = 1.0f


# instance fields
.field initX:I

.field initY:I

.field private mSurface:Landroid/view/SurfaceView;

.field private mThread:Ltest/TestActivity$DrawingThread;

.field scaleGestureDetector:Landroid/view/ScaleGestureDetector;


# direct methods
.method static bridge synthetic -$$Nest$fgetmThread(Ltest/TestActivity;)Ltest/TestActivity$DrawingThread;
    .locals 0

    iget-object p0, p0, Ltest/TestActivity;->mThread:Ltest/TestActivity$DrawingThread;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 78
    iget-object p1, p0, Ltest/TestActivity;->mThread:Ltest/TestActivity$DrawingThread;

    invoke-virtual {p1}, Ltest/TestActivity$DrawingThread;->clearItems()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 37
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 39
    new-instance p1, Landroid/view/SurfaceView;

    invoke-direct {p1, p0}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ltest/TestActivity;->mSurface:Landroid/view/SurfaceView;

    .line 40
    invoke-virtual {p1, p0}, Landroid/view/SurfaceView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 41
    iget-object p1, p0, Ltest/TestActivity;->mSurface:Landroid/view/SurfaceView;

    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    invoke-interface {p1, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 43
    iget-object p1, p0, Ltest/TestActivity;->mSurface:Landroid/view/SurfaceView;

    invoke-virtual {p0, p1}, Ltest/TestActivity;->setContentView(Landroid/view/View;)V

    .line 45
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 46
    new-instance v0, Ltest/TestActivity$1;

    invoke-direct {v0, p0}, Ltest/TestActivity$1;-><init>(Ltest/TestActivity;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 54
    new-instance p1, Landroid/view/ScaleGestureDetector;

    new-instance v0, Ltest/TestActivity$2;

    invoke-direct {v0, p0}, Ltest/TestActivity$2;-><init>(Ltest/TestActivity;)V

    invoke-direct {p1, p0, v0}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object p1, p0, Ltest/TestActivity;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 85
    iget-object p1, p0, Ltest/TestActivity;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1, p2}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    .line 86
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 88
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Ltest/TestActivity;->initX:I

    .line 89
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Ltest/TestActivity;->initY:I

    .line 91
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 93
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    iget v1, p0, Ltest/TestActivity;->initX:I

    sub-int/2addr v0, v1

    sput v0, Ltest/TestActivity;->dx:I

    .line 94
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    iget v0, p0, Ltest/TestActivity;->initY:I

    sub-int/2addr p2, v0

    sput p2, Ltest/TestActivity;->dy:I

    :cond_1
    return p1
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    .line 111
    iget-object p1, p0, Ltest/TestActivity;->mThread:Ltest/TestActivity$DrawingThread;

    invoke-virtual {p1, p3, p4}, Ltest/TestActivity$DrawingThread;->updateSize(II)V

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 3

    .line 101
    new-instance v0, Ltest/TestActivity$DrawingThread;

    .line 102
    invoke-virtual {p0}, Ltest/TestActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->gdrive:I

    .line 101
    invoke-static {v1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ltest/TestActivity$DrawingThread;-><init>(Landroid/view/SurfaceHolder;Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Ltest/TestActivity;->mThread:Ltest/TestActivity$DrawingThread;

    .line 103
    invoke-virtual {v0}, Ltest/TestActivity$DrawingThread;->start()V

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 0

    .line 116
    iget-object p1, p0, Ltest/TestActivity;->mThread:Ltest/TestActivity$DrawingThread;

    invoke-virtual {p1}, Ltest/TestActivity$DrawingThread;->quit()Z

    const/4 p1, 0x0

    .line 117
    iput-object p1, p0, Ltest/TestActivity;->mThread:Ltest/TestActivity$DrawingThread;

    return-void
.end method
