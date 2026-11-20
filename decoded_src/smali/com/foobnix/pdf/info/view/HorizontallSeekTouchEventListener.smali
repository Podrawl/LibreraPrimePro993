.class public Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;
.super Ljava/lang/Object;
.source "HorizontallSeekTouchEventListener.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field delta:I

.field distance:I

.field volatile isMyAction:Z

.field isProccessClick:Z

.field onSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field pages:I

.field x:F

.field y:F


# direct methods
.method public constructor <init>(Landroid/widget/SeekBar$OnSeekBarChangeListener;IZ)V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    .line 17
    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    iput v0, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->distance:I

    const/16 v0, 0x1e

    .line 18
    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    iput v0, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->delta:I

    .line 22
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->onSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 23
    iput p2, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->pages:I

    .line 24
    iput-boolean p3, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->isProccessClick:Z

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 31
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isRewindEnable:Z

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 35
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    const/4 v1, 0x0

    .line 37
    const-string v2, "isMyAction"

    const/4 v3, 0x1

    if-nez p1, :cond_2

    .line 39
    iput-boolean v0, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->isMyAction:Z

    .line 40
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    iput v4, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->x:F

    .line 41
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iput v4, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->y:F

    .line 42
    iget-object v4, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->onSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz v4, :cond_1

    iget-boolean v4, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->isProccessClick:Z

    if-eqz v4, :cond_1

    .line 43
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget p2, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->pages:I

    int-to-float p2, p2

    mul-float/2addr p1, p2

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p1, p2

    float-to-int p1, p1

    .line 44
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->onSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-interface {p2, v1, p1, v3}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    .line 45
    iput-boolean v3, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->isMyAction:Z

    return v3

    .line 49
    :cond_1
    iget-boolean v4, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->isMyAction:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Thread;->getId()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const-string v6, "ACTION_DOWN"

    filled-new-array {v6, v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_2
    const/4 v4, 0x2

    if-ne p1, v4, :cond_4

    .line 52
    iget-object v4, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->onSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz v4, :cond_3

    .line 53
    iget v4, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->x:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    .line 54
    iget v5, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->y:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    .line 55
    iget v6, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->distance:I

    int-to-float v6, v6

    cmpl-float v6, v4, v6

    if-ltz v6, :cond_3

    const/high16 v6, 0x40a00000    # 5.0f

    mul-float/2addr v5, v6

    cmpl-float v4, v4, v5

    if-lez v4, :cond_3

    .line 56
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget p2, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->pages:I

    int-to-float p2, p2

    mul-float/2addr p1, p2

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p1, p2

    float-to-int p1, p1

    .line 57
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->onSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-interface {p2, v1, p1, v3}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    .line 58
    iput-boolean v3, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->isMyAction:Z

    return v3

    .line 62
    :cond_3
    iget-boolean p2, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->isMyAction:Z

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getId()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v4, "ACTION_MOVE"

    filled-new-array {v4, p2, v1}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v2, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_4
    if-ne p1, v3, :cond_5

    .line 65
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->isMyAction:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string v0, "ACTION_UP"

    filled-new-array {v0, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 66
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;->isMyAction:Z

    return p1

    :cond_5
    return v0
.end method
