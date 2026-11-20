.class Lorg/ebookdroid/ui/viewer/viewers/DrawThread$1;
.super Ljava/lang/Object;
.source "DrawThread.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/ui/viewer/viewers/DrawThread;->onLooperPrepared()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/ui/viewer/viewers/DrawThread;


# direct methods
.method constructor <init>(Lorg/ebookdroid/ui/viewer/viewers/DrawThread;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 32
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/viewers/DrawThread$1;->this$0:Lorg/ebookdroid/ui/viewer/viewers/DrawThread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 3

    .line 36
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/viewers/DrawThread$1;->this$0:Lorg/ebookdroid/ui/viewer/viewers/DrawThread;

    iget-object p1, p1, Lorg/ebookdroid/ui/viewer/viewers/DrawThread;->viewState:Lorg/ebookdroid/core/ViewState;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/viewers/DrawThread$1;->this$0:Lorg/ebookdroid/ui/viewer/viewers/DrawThread;

    iget-object p1, p1, Lorg/ebookdroid/ui/viewer/viewers/DrawThread;->holder:Landroid/view/SurfaceHolder;

    if-eqz p1, :cond_1

    .line 37
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/viewers/DrawThread$1;->this$0:Lorg/ebookdroid/ui/viewer/viewers/DrawThread;

    iget-object p1, p1, Lorg/ebookdroid/ui/viewer/viewers/DrawThread;->holder:Landroid/view/SurfaceHolder;

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object p1

    .line 39
    :try_start_0
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/viewers/DrawThread$1;->this$0:Lorg/ebookdroid/ui/viewer/viewers/DrawThread;

    iget-object v1, v1, Lorg/ebookdroid/ui/viewer/viewers/DrawThread;->viewState:Lorg/ebookdroid/core/ViewState;

    const/4 v2, 0x0

    invoke-static {v1, p1, v2}, Lorg/ebookdroid/core/EventPool;->newEventDraw(Lorg/ebookdroid/core/ViewState;Landroid/graphics/Canvas;Lorg/ebookdroid/ui/viewer/IActivityController;)Lorg/ebookdroid/core/EventDraw;

    move-result-object v1

    invoke-virtual {v1}, Lorg/ebookdroid/core/EventDraw;->process()Lorg/ebookdroid/core/ViewState;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 41
    :try_start_1
    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_1

    .line 44
    :goto_0
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/viewers/DrawThread$1;->this$0:Lorg/ebookdroid/ui/viewer/viewers/DrawThread;

    iget-object v1, v1, Lorg/ebookdroid/ui/viewer/viewers/DrawThread;->holder:Landroid/view/SurfaceHolder;

    invoke-interface {v1, p1}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    goto :goto_2

    :goto_1
    if-eqz p1, :cond_0

    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/viewers/DrawThread$1;->this$0:Lorg/ebookdroid/ui/viewer/viewers/DrawThread;

    iget-object v1, v1, Lorg/ebookdroid/ui/viewer/viewers/DrawThread;->holder:Landroid/view/SurfaceHolder;

    invoke-interface {v1, p1}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    .line 46
    :cond_0
    throw v0

    :cond_1
    :goto_2
    return v0
.end method
