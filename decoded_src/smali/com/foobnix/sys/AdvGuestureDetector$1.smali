.class Lcom/foobnix/sys/AdvGuestureDetector$1;
.super Ljava/lang/Object;
.source "AdvGuestureDetector.java"

# interfaces
.implements Lorg/ebookdroid/common/touch/IGestureDetector;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/sys/AdvGuestureDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/sys/AdvGuestureDetector;

.field x:F

.field xInit:F

.field y:F

.field yInit:F


# direct methods
.method constructor <init>(Lcom/foobnix/sys/AdvGuestureDetector;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 69
    iput-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->this$0:Lcom/foobnix/sys/AdvGuestureDetector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public enabled()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 78
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 79
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->x:F

    .line 80
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->y:F

    .line 81
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->xInit:F

    .line 82
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->yInit:F

    .line 84
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    .line 85
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->this$0:Lcom/foobnix/sys/AdvGuestureDetector;

    invoke-static {v0}, Lcom/foobnix/sys/AdvGuestureDetector;->-$$Nest$fgetisLongMovement(Lcom/foobnix/sys/AdvGuestureDetector;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 86
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 87
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->this$0:Lcom/foobnix/sys/AdvGuestureDetector;

    invoke-static {v0}, Lcom/foobnix/sys/AdvGuestureDetector;->-$$Nest$fgetdocCtrl(Lcom/foobnix/sys/AdvGuestureDetector;)Lcom/foobnix/pdf/info/wrapper/DocumentController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onLongPress(Landroid/view/MotionEvent;)V

    .line 90
    :cond_1
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->this$0:Lcom/foobnix/sys/AdvGuestureDetector;

    invoke-static {v0, v2}, Lcom/foobnix/sys/AdvGuestureDetector;->-$$Nest$fputisLongMovement(Lcom/foobnix/sys/AdvGuestureDetector;Z)V

    .line 92
    :cond_2
    sget v0, Lcom/foobnix/android/utils/Dips;->DP_5:I

    .line 93
    iget-object v3, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->this$0:Lcom/foobnix/sys/AdvGuestureDetector;

    invoke-static {v3}, Lcom/foobnix/sys/AdvGuestureDetector;->-$$Nest$fgetisLongMovement(Lcom/foobnix/sys/AdvGuestureDetector;)Z

    move-result v3

    if-eqz v3, :cond_5

    iget v3, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->y:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    int-to-float v0, v0

    cmpl-float v3, v3, v0

    if-gtz v3, :cond_3

    iget v3, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->x:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v0, v3, v0

    if-lez v0, :cond_5

    .line 94
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->this$0:Lcom/foobnix/sys/AdvGuestureDetector;

    iget-wide v5, v0, Lcom/foobnix/sys/AdvGuestureDetector;->time2:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x96

    cmp-long v0, v3, v5

    if-lez v0, :cond_4

    .line 96
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->this$0:Lcom/foobnix/sys/AdvGuestureDetector;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v0, Lcom/foobnix/sys/AdvGuestureDetector;->time2:J

    .line 97
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v3, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->this$0:Lcom/foobnix/sys/AdvGuestureDetector;

    invoke-static {v3}, Lcom/foobnix/sys/AdvGuestureDetector;->-$$Nest$fgetavc(Lcom/foobnix/sys/AdvGuestureDetector;)Lorg/ebookdroid/core/AbstractViewController;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4, p1, v1}, Lorg/ebookdroid/core/AbstractViewController;->processLongTap(ZLandroid/view/MotionEvent;Landroid/view/MotionEvent;Z)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    .line 98
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->this$0:Lcom/foobnix/sys/AdvGuestureDetector;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v0, Lcom/foobnix/sys/AdvGuestureDetector;->time2:J

    .line 100
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->x:F

    .line 101
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->y:F

    .line 103
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 104
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v3, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;

    sget v4, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_SHOW:I

    iget v6, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->xInit:F

    iget v7, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->yInit:F

    iget v8, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->x:F

    iget v9, p0, Lcom/foobnix/sys/AdvGuestureDetector$1;->y:F

    const/4 v5, -0x1

    invoke-direct/range {v3 .. v9}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(IIFFFF)V

    invoke-virtual {p1, v3}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_5
    return v2
.end method
