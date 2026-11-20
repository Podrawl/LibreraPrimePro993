.class Lcom/foobnix/sys/VerticalModeController$6;
.super Ljava/lang/Object;
.source "VerticalModeController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/sys/VerticalModeController;->onAutoScroll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/sys/VerticalModeController;


# direct methods
.method constructor <init>(Lcom/foobnix/sys/VerticalModeController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 478
    iput-object p1, p0, Lcom/foobnix/sys/VerticalModeController$6;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 482
    :goto_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isAutoScroll:Z

    if-eqz v0, :cond_4

    .line 485
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/foobnix/sys/VerticalModeController$6;->this$0:Lcom/foobnix/sys/VerticalModeController;

    iget-wide v2, v2, Lcom/foobnix/sys/VerticalModeController;->begin:J

    sub-long/2addr v0, v2

    .line 486
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isLoopAutoplay:Z

    if-nez v2, :cond_0

    sget-object v2, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x1

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    goto/16 :goto_5

    .line 490
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isLoopAutoplay:Z

    const-string v1, "Sleep 3000"

    const-wide/16 v2, 0xbb8

    const/4 v4, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$6;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {v0}, Lcom/foobnix/sys/VerticalModeController;->-$$Nest$fgetctr(Lcom/foobnix/sys/VerticalModeController;)Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->getScrollLimits()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v5, p0, Lcom/foobnix/sys/VerticalModeController$6;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {v5}, Lcom/foobnix/sys/VerticalModeController;->-$$Nest$fgetctr(Lcom/foobnix/sys/VerticalModeController;)Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    move-result-object v5

    invoke-virtual {v5}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v5

    invoke-interface {v5}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v5

    invoke-interface {v5}, Lorg/ebookdroid/ui/viewer/IView;->getScrollY()I

    move-result v5

    if-ne v0, v5, :cond_1

    .line 493
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 494
    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 496
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    const/4 v0, 0x1

    goto :goto_2

    :cond_1
    move v0, v4

    .line 499
    :goto_2
    iget-object v5, p0, Lcom/foobnix/sys/VerticalModeController$6;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-virtual {v5}, Lcom/foobnix/sys/VerticalModeController;->auto()V

    if-eqz v0, :cond_2

    .line 503
    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 504
    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    .line 506
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 511
    :cond_2
    :goto_3
    :try_start_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->autoScrollSpeed:I

    int-to-float v0, v0

    const/high16 v1, 0x42480000    # 50.0f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_3

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    goto :goto_4

    :cond_3
    const/high16 v1, 0x424c0000    # 51.0f

    sub-float/2addr v0, v1

    const/high16 v1, 0x42400000    # 48.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x42c40000    # 98.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x42ca0000    # 101.0f

    add-float/2addr v0, v1

    .line 525
    :goto_4
    const-string v1, "TEST"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Speed after"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    float-to-int v0, v0

    rsub-int v0, v0, 0x9a

    const/4 v1, 0x5

    .line 527
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    goto/16 :goto_0

    :catch_2
    move-exception v0

    .line 529
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto/16 :goto_0

    :cond_4
    :goto_5
    return-void
.end method
