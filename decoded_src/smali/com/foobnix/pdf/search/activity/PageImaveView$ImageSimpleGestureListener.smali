.class Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;
.super Lcom/foobnix/pdf/search/activity/SimpleTouchOnGestureListener;
.source "PageImaveView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/search/activity/PageImaveView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ImageSimpleGestureListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/PageImaveView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 737
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-direct {p0}, Lcom/foobnix/pdf/search/activity/SimpleTouchOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 741
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/PageImaveView;->clickUtils:Lcom/foobnix/sys/ClickUtils;

    invoke-virtual {v0}, Lcom/foobnix/sys/ClickUtils;->init()V

    .line 742
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisIgronerClick(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 743
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/PageImaveView;->clickUtils:Lcom/foobnix/sys/ClickUtils;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v0, v2, v3}, Lcom/foobnix/sys/ClickUtils;->isClickCenter(FF)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 744
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisLognPress(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 746
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->doubleClickAction1:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto/16 :goto_0

    .line 748
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->doubleClickAction1:I

    const/4 v3, 0x3

    const/4 v4, 0x0

    if-ne v0, v3, :cond_3

    .line 749
    sget-boolean v0, Lcom/foobnix/pdf/search/activity/PageImaveView;->isFirstZoomInOut:Z

    if-eqz v0, :cond_1

    .line 750
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    iget-object v3, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v3}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getWidth()I

    move-result v3

    div-int/2addr v3, v2

    int-to-float v3, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    sub-float/2addr v3, v5

    iget-object v5, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v5}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getHeight()I

    move-result v5

    div-int/2addr v5, v2

    int-to-float v5, v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    sub-float/2addr v5, v6

    invoke-virtual {v0, v3, v5}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 751
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    iget-object v3, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v3}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getWidth()I

    move-result v3

    div-int/2addr v3, v2

    int-to-float v3, v3

    iget-object v5, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v5}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getHeight()I

    move-result v5

    div-int/2addr v5, v2

    int-to-float v2, v5

    const/high16 v5, 0x40200000    # 2.5f

    invoke-virtual {v0, v5, v5, v3, v2}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 752
    sput-boolean v4, Lcom/foobnix/pdf/search/activity/PageImaveView;->isFirstZoomInOut:Z

    .line 753
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isLocked:Z

    sput-boolean v0, Lcom/foobnix/pdf/search/activity/PageImaveView;->prevLock:Z

    .line 754
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iput-boolean v4, v0, Lcom/foobnix/model/AppSP;->isLocked:Z

    .line 755
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->invalidateAndMsg()V

    .line 756
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    iput-boolean v4, v0, Lcom/foobnix/pdf/search/activity/PageImageState;->isAutoFit:Z

    goto/16 :goto_0

    .line 759
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    sget-boolean v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->prevLock:Z

    iput-boolean v2, v0, Lcom/foobnix/model/AppSP;->isLocked:Z

    .line 760
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/model/BookCSS;->isTextFormat()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 761
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iput-boolean v1, v0, Lcom/foobnix/model/AppSP;->isLocked:Z

    .line 763
    :cond_2
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisLognPress(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 764
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    iput-boolean v1, v0, Lcom/foobnix/pdf/search/activity/PageImageState;->isAutoFit:Z

    .line 765
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->autoFit()V

    .line 766
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->invalidateAndMsg()V

    .line 767
    sput-boolean v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->isFirstZoomInOut:Z

    goto/16 :goto_0

    .line 770
    :cond_3
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->doubleClickAction1:I

    const/4 v2, 0x5

    if-ne v0, v2, :cond_4

    .line 771
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    const-string v5, "MESSAGE_CLOSE_BOOK"

    invoke-direct {v2, v5, v3, v4}, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;-><init>(Ljava/lang/String;FF)V

    invoke-virtual {v0, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 772
    :cond_4
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->doubleClickAction1:I

    if-nez v0, :cond_5

    .line 773
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;

    const-string v3, "MESSAGE_AUTO_SCROLL"

    invoke-direct {v2, v3}, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 774
    :cond_5
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->doubleClickAction1:I

    const/4 v2, 0x6

    if-ne v0, v2, :cond_6

    .line 775
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    const-string v5, "MESSAGE_CLOSE_BOOK_APP"

    invoke-direct {v2, v5, v3, v4}, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;-><init>(Ljava/lang/String;FF)V

    invoke-virtual {v0, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 776
    :cond_6
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->doubleClickAction1:I

    const/4 v2, 0x7

    if-ne v0, v2, :cond_7

    .line 777
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/Apps;->showDesctop(Landroid/content/Context;)V

    goto :goto_0

    .line 778
    :cond_7
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->doubleClickAction1:I

    const/16 v2, 0x8

    if-ne v0, v2, :cond_8

    .line 779
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    const-string v5, "MESSAGE_PLAY_PAUSE"

    invoke-direct {v2, v5, v3, v4}, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;-><init>(Ljava/lang/String;FF)V

    invoke-virtual {v0, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto :goto_0

    .line 780
    :cond_8
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->doubleClickAction1:I

    const/16 v2, 0x9

    if-ne v0, v2, :cond_9

    .line 781
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    const-string v5, "MESSAGE_SHARE_PAGE"

    invoke-direct {v2, v5, v3, v4}, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;-><init>(Ljava/lang/String;FF)V

    invoke-virtual {v0, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto :goto_0

    .line 782
    :cond_9
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->doubleClickAction1:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_a

    .line 783
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    iput-boolean v4, v0, Lcom/foobnix/pdf/search/activity/PageImageState;->isAutoFit:Z

    .line 784
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/MessageCenterHorizontally;

    iget-object v3, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v3}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fgetpageNumber(Lcom/foobnix/pdf/search/activity/PageImaveView;)I

    move-result v3

    invoke-direct {v2, v3}, Lcom/foobnix/pdf/search/activity/msg/MessageCenterHorizontally;-><init>(I)V

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/search/activity/PageImaveView;->onCenterHorizontally(Lcom/foobnix/pdf/search/activity/msg/MessageCenterHorizontally;)V

    goto :goto_0

    .line 786
    :cond_a
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    iput-boolean v1, v0, Lcom/foobnix/pdf/search/activity/PageImageState;->isAutoFit:Z

    .line 787
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->autoFit()V

    .line 788
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->invalidateAndMsg()V

    .line 791
    :goto_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const-string v4, "MESSAGE_DOUBLE_TAP"

    invoke-direct {v2, v4, v3, p1}, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;-><init>(Ljava/lang/String;FF)V

    invoke-virtual {v0, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_b
    return v1
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 10

    .line 803
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    sget v0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->BRIGHTNESS_WIDTH:I

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    const/4 v0, 0x0

    if-gez p1, :cond_0

    return v0

    .line 806
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    if-eqz p1, :cond_1

    return v0

    .line 809
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppSP;->isLocked:Z

    if-eqz p1, :cond_2

    return v0

    .line 812
    :cond_2
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {p1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fgetisReadyForMove(Lcom/foobnix/pdf/search/activity/PageImaveView;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_3

    .line 813
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {p1, v0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisIgronerClick(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 814
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget-object v1, p1, Lcom/foobnix/pdf/search/activity/PageImaveView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int v2, p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int v3, p1

    float-to-int p1, p3

    div-int/lit8 v4, p1, 0x3

    float-to-int p1, p4

    div-int/lit8 v5, p1, 0x3

    const/high16 v8, -0x80000000

    const v9, 0x7fffffff

    const/high16 v6, -0x80000000

    const v7, 0x7fffffff

    invoke-virtual/range {v1 .. v9}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    .line 815
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {p1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fgethandler(Lcom/foobnix/pdf/search/activity/PageImaveView;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget-object p2, p2, Lcom/foobnix/pdf/search/activity/PageImaveView;->scrolling:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return v0
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 5

    .line 822
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisIgronerClick(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 824
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isSelectTexByTouch:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 826
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisLognPress(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 827
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisIgronerClick(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 828
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-object v2, v0, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    .line 829
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;

    sget v2, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_HIDE:I

    invoke-direct {v1, v2}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(I)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 830
    new-instance v0, Lcom/foobnix/sys/ClickUtils;

    invoke-direct {v0}, Lcom/foobnix/sys/ClickUtils;-><init>()V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/foobnix/sys/ClickUtils;->isClickCenter(FF)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 831
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const-string v3, "MESSAGE_PERFORM_CLICK"

    invoke-direct {v1, v3, v2, p1}, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;-><init>(Ljava/lang/String;FF)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_0
    const/4 p1, 0x3

    .line 833
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "PageImaveView MESSAGE_PERFORM_CLICK"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 839
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isAllowTextSelection:Z

    if-nez v0, :cond_2

    .line 840
    sget-object p1, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    sget v0, Lcom/foobnix/pdf/info/R$string;->text_highlight_mode_is_disable:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 844
    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isCropNotification:Z

    if-eqz v0, :cond_3

    .line 845
    invoke-static {}, Lcom/foobnix/android/utils/Vibro;->vibrate()V

    .line 847
    :cond_3
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isCut:Z

    if-nez v0, :cond_5

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isCrop:Z

    if-eqz v0, :cond_4

    goto :goto_0

    .line 855
    :cond_4
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisLognPress(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 856
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, v0, Lcom/foobnix/pdf/search/activity/PageImaveView;->xInit:F

    .line 857
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, v0, Lcom/foobnix/pdf/search/activity/PageImaveView;->yInit:F

    .line 858
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v1, v0, Lcom/foobnix/pdf/search/activity/PageImaveView;->xInit:F

    iget-object v3, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v3, v3, Lcom/foobnix/pdf/search/activity/PageImaveView;->yInit:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v1, v3, v4, p1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->selectText(FFFF)Ljava/lang/String;

    move-result-object p1

    .line 859
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 860
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-object v2, p1, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    .line 861
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;

    sget v1, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_HIDE:I

    invoke-direct {v0, v1}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(I)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void

    .line 848
    :cond_5
    :goto_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isCropNotification:Z

    if-eqz p1, :cond_6

    .line 849
    sget-object p1, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    sget v0, Lcom/foobnix/pdf/info/R$string;->the_page_is_clipped_the_text_selection_does_not_work:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 851
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_6
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 868
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    const/4 v3, 0x0

    .line 870
    const-string v4, "TEST"

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v2, :cond_1

    .line 871
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iput-object v3, v2, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    .line 872
    const-string v2, "action ACTION_DOWN"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 873
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v2, v6}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 874
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iput v3, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->x:F

    .line 875
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->y:F

    .line 876
    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->brightnessHelper:Lcom/foobnix/pdf/info/view/BrightnessHelper;

    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v2, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->x:F

    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v3, v3, Lcom/foobnix/pdf/search/activity/PageImaveView;->y:F

    invoke-virtual {v1, v2, v3}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->onActoinDown(FF)V

    .line 877
    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v1, v5}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisReadyForMove(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 878
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isSelectTexByTouch:Z

    if-eqz v1, :cond_0

    .line 879
    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v1, v6}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisLognPress(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 880
    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v1, v6}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisIgronerClick(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 881
    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v2, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->x:F

    iput v2, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->xInit:F

    .line 882
    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v2, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->y:F

    iput v2, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->yInit:F

    goto :goto_0

    .line 884
    :cond_0
    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v1, v5}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisLognPress(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 886
    :goto_0
    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v1, v5}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisMoveNextPrev(Lcom/foobnix/pdf/search/activity/PageImaveView;I)V

    .line 887
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;

    sget v3, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_HIDE:I

    invoke-direct {v2, v3}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(I)V

    invoke-virtual {v1, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto/16 :goto_9

    .line 888
    :cond_1
    const-string v7, " "

    const/4 v8, -0x1

    const/4 v9, 0x2

    const/4 v10, 0x0

    if-ne v2, v9, :cond_13

    .line 889
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    if-ne v2, v6, :cond_b

    .line 890
    const-string v2, "action ACTION_MOVE 1"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 891
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v3, v3, Lcom/foobnix/pdf/search/activity/PageImaveView;->x:F

    sub-float/2addr v2, v3

    .line 892
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget-object v11, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v11, v11, Lcom/foobnix/pdf/search/activity/PageImaveView;->y:F

    sub-float/2addr v3, v11

    .line 894
    iget-object v11, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v11}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fgetisLognPress(Lcom/foobnix/pdf/search/activity/PageImaveView;)Z

    move-result v11

    if-eqz v11, :cond_2

    .line 895
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v8

    iget-object v11, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v11, v11, Lcom/foobnix/pdf/search/activity/PageImaveView;->xInit:F

    iget-object v12, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v12, v12, Lcom/foobnix/pdf/search/activity/PageImaveView;->yInit:F

    invoke-virtual {v2, v3, v8, v11, v12}, Lcom/foobnix/pdf/search/activity/PageImaveView;->selectText(FFFF)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_b

    .line 896
    invoke-virtual {v2, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 897
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v2

    new-instance v11, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;

    sget v12, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_SHOW:I

    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v14, v3, Lcom/foobnix/pdf/search/activity/PageImaveView;->xInit:F

    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v15, v3, Lcom/foobnix/pdf/search/activity/PageImaveView;->yInit:F

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v16

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v17

    const/4 v13, -0x1

    invoke-direct/range {v11 .. v17}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(IIFFFF)V

    invoke-virtual {v2, v11}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto/16 :goto_4

    .line 901
    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v7

    iget-boolean v7, v7, Lcom/foobnix/model/AppSP;->isLocked:Z

    if-eqz v7, :cond_7

    .line 902
    iget-object v7, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v7, v5}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisReadyForMove(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 903
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget-boolean v7, v7, Lcom/foobnix/model/AppState;->isSelectTexByTouch:Z

    if-eqz v7, :cond_3

    .line 904
    iget-object v7, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v7, v6}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisIgronerClick(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    goto :goto_1

    .line 906
    :cond_3
    iget-object v7, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v7, v5}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisIgronerClick(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 908
    :goto_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget-boolean v7, v7, Lcom/foobnix/model/AppState;->isEnableVerticalSwipe:Z

    if-eqz v7, :cond_9

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v7

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v11

    cmpl-float v7, v7, v11

    if-lez v7, :cond_9

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v7

    sget v11, Lcom/foobnix/android/utils/Dips;->DP_10:I

    int-to-float v11, v11

    cmpl-float v7, v7, v11

    if-lez v7, :cond_9

    .line 909
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget-boolean v7, v7, Lcom/foobnix/model/AppState;->isSwipeGestureReverse:Z

    if-eqz v7, :cond_5

    .line 910
    iget-object v7, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    cmpl-float v11, v3, v10

    if-lez v11, :cond_4

    goto :goto_2

    :cond_4
    move v8, v6

    :goto_2
    invoke-static {v7, v8}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisMoveNextPrev(Lcom/foobnix/pdf/search/activity/PageImaveView;I)V

    goto :goto_3

    .line 912
    :cond_5
    iget-object v7, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    cmpl-float v11, v3, v10

    if-lez v11, :cond_6

    move v8, v6

    :cond_6
    invoke-static {v7, v8}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisMoveNextPrev(Lcom/foobnix/pdf/search/activity/PageImaveView;I)V

    goto :goto_3

    .line 917
    :cond_7
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget v7, v7, Lcom/foobnix/model/AppState;->rotateViewPager:I

    if-nez v7, :cond_8

    .line 918
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v7

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpl-float v7, v7, v8

    if-lez v7, :cond_9

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v7

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v8

    add-float/2addr v7, v8

    sget v8, Lcom/foobnix/android/utils/Dips;->DP_10:I

    int-to-float v8, v8

    cmpl-float v7, v7, v8

    if-lez v7, :cond_9

    .line 919
    iget-object v7, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v7, v6}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisReadyForMove(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 920
    iget-object v7, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v7, v6}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisIgronerClick(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    goto :goto_3

    .line 923
    :cond_8
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v7

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpl-float v7, v7, v8

    if-lez v7, :cond_9

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v7

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v8

    add-float/2addr v7, v8

    sget v8, Lcom/foobnix/android/utils/Dips;->DP_10:I

    int-to-float v8, v8

    cmpl-float v7, v7, v8

    if-lez v7, :cond_9

    .line 924
    iget-object v7, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v7, v6}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisReadyForMove(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 925
    iget-object v7, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v7, v6}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisIgronerClick(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 930
    :cond_9
    :goto_3
    iget-object v7, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget-object v7, v7, Lcom/foobnix/pdf/search/activity/PageImaveView;->brightnessHelper:Lcom/foobnix/pdf/info/view/BrightnessHelper;

    invoke-virtual {v7, v1}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->onActionMove(Landroid/view/MotionEvent;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 932
    iget-object v8, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v8, v6}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisIgronerClick(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 933
    iget-object v8, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v8, v5}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisMoveNextPrev(Lcom/foobnix/pdf/search/activity/PageImaveView;I)V

    :cond_a
    if-nez v7, :cond_b

    .line 936
    iget-object v7, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v7}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fgetisReadyForMove(Lcom/foobnix/pdf/search/activity/PageImaveView;)Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v7

    iget-boolean v7, v7, Lcom/foobnix/model/AppSP;->isLocked:Z

    if-nez v7, :cond_b

    .line 938
    iget-object v7, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v7}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v7

    invoke-virtual {v7, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 940
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v2

    iput-boolean v5, v2, Lcom/foobnix/pdf/search/activity/PageImageState;->isAutoFit:Z

    .line 941
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v2}, Lcom/foobnix/pdf/search/activity/PageImaveView;->invalidateAndMsg()V

    .line 943
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iput v3, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->x:F

    .line 944
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iput v3, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->y:F

    .line 951
    :cond_b
    :goto_4
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    if-ne v2, v9, :cond_22

    .line 952
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v2, v6}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisIgronerClick(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 954
    const-string v2, "action ACTION_MOVE 2"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 955
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v2, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->cx:F

    cmpl-float v2, v2, v10

    if-nez v2, :cond_c

    .line 956
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v2, v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$mcenterX(Lcom/foobnix/pdf/search/activity/PageImaveView;Landroid/view/MotionEvent;)F

    move-result v3

    iput v3, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->cx:F

    .line 957
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v2, v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$mcenterY(Lcom/foobnix/pdf/search/activity/PageImaveView;Landroid/view/MotionEvent;)F

    move-result v3

    iput v3, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->cy:F

    .line 959
    :cond_c
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v2, v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$mdiscance(Lcom/foobnix/pdf/search/activity/PageImaveView;Landroid/view/MotionEvent;)F

    move-result v2

    .line 961
    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v3, v3, Lcom/foobnix/pdf/search/activity/PageImaveView;->distance:F

    cmpl-float v3, v3, v10

    if-nez v3, :cond_d

    .line 962
    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iput v2, v3, Lcom/foobnix/pdf/search/activity/PageImaveView;->distance:F

    .line 965
    :cond_d
    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v3, v3, Lcom/foobnix/pdf/search/activity/PageImaveView;->distance:F

    div-float v3, v2, v3

    .line 966
    iget-object v4, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iput v2, v4, Lcom/foobnix/pdf/search/activity/PageImaveView;->distance:F

    .line 967
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v2, v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$mcenterX(Lcom/foobnix/pdf/search/activity/PageImaveView;Landroid/view/MotionEvent;)F

    move-result v2

    .line 968
    iget-object v4, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v4, v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$mcenterY(Lcom/foobnix/pdf/search/activity/PageImaveView;Landroid/view/MotionEvent;)F

    move-result v4

    const/16 v7, 0x9

    .line 970
    new-array v7, v7, [F

    .line 971
    iget-object v8, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v8}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/graphics/Matrix;->getValues([F)V

    .line 973
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget-boolean v8, v8, Lcom/foobnix/model/AppState;->isZoomInOutWithLock:Z

    if-nez v8, :cond_e

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v8

    iget-boolean v8, v8, Lcom/foobnix/model/AppSP;->isLocked:Z

    if-nez v8, :cond_10

    .line 974
    :cond_e
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    aget v9, v7, v5

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    filled-new-array {v8, v9}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "postScale"

    invoke-static {v9, v8}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 975
    aget v7, v7, v5

    const v8, 0x3e99999a    # 0.3f

    cmpl-float v7, v7, v8

    if-gtz v7, :cond_f

    const/high16 v7, 0x3f800000    # 1.0f

    cmpl-float v7, v3, v7

    if-lez v7, :cond_10

    .line 976
    :cond_f
    iget-object v7, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v7}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v7

    invoke-virtual {v7, v3, v3, v2, v4}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 977
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v3

    new-instance v7, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;

    sget v8, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_HIDE:I

    invoke-direct {v7, v8}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(I)V

    invoke-virtual {v3, v7}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 980
    :cond_10
    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v3, v3, Lcom/foobnix/pdf/search/activity/PageImaveView;->cx:F

    sub-float/2addr v2, v3

    .line 981
    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v3, v3, Lcom/foobnix/pdf/search/activity/PageImaveView;->cy:F

    sub-float/2addr v4, v3

    .line 982
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isZoomInOutWithLock:Z

    if-nez v3, :cond_11

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppSP;->isLocked:Z

    if-nez v3, :cond_12

    .line 983
    :cond_11
    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v3}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v3

    invoke-virtual {v3, v2, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 984
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v2

    new-instance v3, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;

    sget v4, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_HIDE:I

    invoke-direct {v3, v4}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(I)V

    invoke-virtual {v2, v3}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 986
    :cond_12
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v2, v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$mcenterX(Lcom/foobnix/pdf/search/activity/PageImaveView;Landroid/view/MotionEvent;)F

    move-result v3

    iput v3, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->cx:F

    .line 987
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v2, v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$mcenterY(Lcom/foobnix/pdf/search/activity/PageImaveView;Landroid/view/MotionEvent;)F

    move-result v1

    iput v1, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->cy:F

    .line 989
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v1

    iput-boolean v5, v1, Lcom/foobnix/pdf/search/activity/PageImageState;->isAutoFit:Z

    .line 990
    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->invalidateAndMsg()V

    goto/16 :goto_9

    :cond_13
    const/4 v11, 0x6

    if-ne v2, v11, :cond_15

    .line 994
    const-string v2, "action ACTION_POINTER_UP"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 996
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v2

    .line 997
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "actionIndex "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-ne v2, v6, :cond_14

    .line 999
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iput v3, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->x:F

    .line 1000
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->y:F

    goto :goto_5

    .line 1002
    :cond_14
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v1, v6}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    iput v3, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->x:F

    .line 1003
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v1, v6}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    iput v1, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->y:F

    .line 1005
    :goto_5
    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iput v10, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->cx:F

    .line 1006
    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iput v10, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->distance:F

    goto/16 :goto_9

    :cond_15
    if-ne v2, v6, :cond_21

    .line 1009
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->brightnessHelper:Lcom/foobnix/pdf/info/view/BrightnessHelper;

    invoke-virtual {v2}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->onActionUp()V

    .line 1011
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v11, "long: "

    invoke-direct {v2, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v11, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v11}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fgetisLognPress(Lcom/foobnix/pdf/search/activity/PageImaveView;)Z

    move-result v11

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v11, "action ACTION_UP"

    filled-new-array {v11, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1012
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iput v10, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->distance:F

    .line 1013
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v2, v5}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisReadyForMove(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    .line 1014
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iput v10, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->cx:F

    .line 1015
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iput v10, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->cy:F

    .line 1017
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v2}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fgetisLognPress(Lcom/foobnix/pdf/search/activity/PageImaveView;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 1018
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iget-object v10, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v10, v10, Lcom/foobnix/pdf/search/activity/PageImaveView;->xInit:F

    iget-object v11, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v11, v11, Lcom/foobnix/pdf/search/activity/PageImaveView;->yInit:F

    invoke-virtual {v2, v3, v4, v10, v11}, Lcom/foobnix/pdf/search/activity/PageImaveView;->selectText(FFFF)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_17

    .line 1019
    invoke-virtual {v2, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 1020
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v2

    new-instance v10, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;

    sget v11, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_SHOW:I

    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v13, v3, Lcom/foobnix/pdf/search/activity/PageImaveView;->xInit:F

    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v14, v3, Lcom/foobnix/pdf/search/activity/PageImaveView;->yInit:F

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v15

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v16

    const/4 v12, -0x1

    invoke-direct/range {v10 .. v16}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(IIFFFF)V

    invoke-virtual {v2, v10}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto :goto_6

    .line 1023
    :cond_16
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    invoke-virtual {v2}, Lcom/foobnix/pdf/info/model/BookCSS;->isTextFormat()Z

    move-result v2

    if-eqz v2, :cond_17

    .line 1024
    sget-boolean v2, Lcom/foobnix/sys/TempHolder;->isSeaching:Z

    if-nez v2, :cond_17

    .line 1025
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v7

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v10

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v11

    invoke-virtual {v2, v4, v7, v10, v11}, Lcom/foobnix/pdf/search/activity/PageImaveView;->selectText(FFFF)Ljava/lang/String;

    .line 1026
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->isFooterNote(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_17

    .line 1027
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v2

    invoke-virtual {v2}, Lcom/foobnix/pdf/search/activity/PageImageState;->cleanSelectedWords()V

    .line 1028
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iput-object v3, v2, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    .line 1029
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v2}, Lcom/foobnix/pdf/search/activity/PageImaveView;->invalidate()V

    .line 1031
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v2

    new-instance v3, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;

    sget v4, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_HIDE:I

    invoke-direct {v3, v4}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(I)V

    invoke-virtual {v2, v3}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 1036
    :cond_17
    :goto_6
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v2}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fgetisIgronerClick(Lcom/foobnix/pdf/search/activity/PageImaveView;)Z

    move-result v2

    const-string v3, "MESSAGE_PERFORM_CLICK"

    const-string v4, "PageImaveView MESSAGE_PERFORM_CLICK"

    const-string v7, "MESSAGE_SELECT_TEXT"

    if-nez v2, :cond_1e

    .line 1038
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v10

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v11

    invoke-virtual {v2, v10, v11}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getPageLinkClicked(FF)Landroid/util/Pair;

    move-result-object v2

    .line 1039
    iget-object v10, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v10, Lorg/ebookdroid/core/codec/PageLink;

    if-eqz v10, :cond_19

    .line 1041
    iget v11, v10, Lorg/ebookdroid/core/codec/PageLink;->targetPage:I

    .line 1042
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v12

    iget-boolean v12, v12, Lcom/foobnix/model/AppSP;->isDouble:Z

    if-eqz v12, :cond_18

    if-eq v11, v8, :cond_18

    .line 1043
    iget v8, v10, Lorg/ebookdroid/core/codec/PageLink;->targetPage:I

    div-int/lit8 v11, v8, 0x2

    .line 1045
    :cond_18
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v8

    iput v11, v8, Lcom/foobnix/sys/TempHolder;->linkPage:I

    .line 1046
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "Go to targetPage"

    invoke-static {v9, v8}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_7

    :cond_19
    move v11, v5

    .line 1048
    :goto_7
    iget-object v8, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v8, :cond_1a

    iget-object v8, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Lorg/ebookdroid/core/codec/Annotation;

    iget-object v8, v8, Lorg/ebookdroid/core/codec/Annotation;->text:Ljava/lang/String;

    invoke-static {v8}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1a

    .line 1049
    iget-object v8, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v8}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getContext()Landroid/content/Context;

    move-result-object v8

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Lorg/ebookdroid/core/codec/Annotation;

    iget-object v2, v2, Lorg/ebookdroid/core/codec/Annotation;->text:Ljava/lang/String;

    invoke-static {v8, v2}, Lcom/foobnix/pdf/info/view/Dialogs;->showTextDialog(Landroid/content/Context;Ljava/lang/String;)V

    .line 1052
    :cond_1a
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v2}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fgetisMoveNextPrev(Lcom/foobnix/pdf/search/activity/PageImaveView;)I

    move-result v2

    if-eqz v2, :cond_1b

    .line 1053
    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fgetisMoveNextPrev(Lcom/foobnix/pdf/search/activity/PageImaveView;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "isMoveNextPrev"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1054
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;

    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v3}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fgetisMoveNextPrev(Lcom/foobnix/pdf/search/activity/PageImaveView;)I

    move-result v3

    const-string v4, "MESSAGE_GOTO_PAGE_SWIPE"

    invoke-direct {v2, v4, v3}, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v1, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto/16 :goto_8

    .line 1055
    :cond_1b
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 1056
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;

    invoke-direct {v2, v7}, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto/16 :goto_8

    :cond_1c
    if-eqz v10, :cond_1d

    .line 1058
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;

    const-string v3, "MESSAGE_GOTO_PAGE_BY_LINK"

    iget-object v4, v10, Lorg/ebookdroid/core/codec/PageLink;->url:Ljava/lang/String;

    invoke-direct {v2, v3, v11, v4}, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v1, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto :goto_8

    .line 1060
    :cond_1d
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1061
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v2

    new-instance v4, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-direct {v4, v3, v7, v1}, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;-><init>(Ljava/lang/String;FF)V

    invoke-virtual {v2, v4}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto :goto_8

    .line 1065
    :cond_1e
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 1066
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;

    invoke-direct {v2, v7}, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto :goto_8

    .line 1067
    :cond_1f
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isSelectTexByTouch:Z

    if-eqz v2, :cond_20

    new-instance v2, Lcom/foobnix/sys/ClickUtils;

    invoke-direct {v2}, Lcom/foobnix/sys/ClickUtils;-><init>()V

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v8

    invoke-virtual {v2, v7, v8}, Lcom/foobnix/sys/ClickUtils;->isClickCenter(FF)Z

    move-result v2

    if-nez v2, :cond_20

    .line 1068
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1069
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v2

    new-instance v4, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-direct {v4, v3, v7, v1}, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;-><init>(Ljava/lang/String;FF)V

    invoke-virtual {v2, v4}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 1075
    :cond_20
    :goto_8
    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/PageImaveView$ImageSimpleGestureListener;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v1, v5}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fputisIgronerClick(Lcom/foobnix/pdf/search/activity/PageImaveView;Z)V

    goto :goto_9

    :cond_21
    const/4 v1, 0x3

    if-ne v2, v1, :cond_22

    .line 1077
    const-string v1, "action ACTION_CANCEL"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_22
    :goto_9
    return v6
.end method
