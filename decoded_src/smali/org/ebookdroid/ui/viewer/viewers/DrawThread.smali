.class public Lorg/ebookdroid/ui/viewer/viewers/DrawThread;
.super Landroid/os/HandlerThread;
.source "DrawThread.java"


# instance fields
.field holder:Landroid/view/SurfaceHolder;

.field mReceiver:Landroid/os/Handler;

.field viewState:Lorg/ebookdroid/core/ViewState;


# direct methods
.method public constructor <init>(Landroid/view/SurfaceHolder;)V
    .locals 1

    .line 25
    const-string v0, "DrawThread"

    invoke-direct {p0, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 26
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/viewers/DrawThread;->holder:Landroid/view/SurfaceHolder;

    return-void
.end method


# virtual methods
.method public draw(Lorg/ebookdroid/core/ViewState;)V
    .locals 1

    .line 56
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/viewers/DrawThread;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 57
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/viewers/DrawThread;->mReceiver:Landroid/os/Handler;

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    .line 58
    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    return-void
.end method

.method protected onLooperPrepared()V
    .locals 3

    .line 31
    invoke-super {p0}, Landroid/os/HandlerThread;->onLooperPrepared()V

    .line 32
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/DrawThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lorg/ebookdroid/ui/viewer/viewers/DrawThread$1;

    invoke-direct {v2, p0}, Lorg/ebookdroid/ui/viewer/viewers/DrawThread$1;-><init>(Lorg/ebookdroid/ui/viewer/viewers/DrawThread;)V

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/DrawThread;->mReceiver:Landroid/os/Handler;

    return-void
.end method
