.class public Lcom/foobnix/pdf/info/view/MyFrameLayout;
.super Landroid/widget/FrameLayout;
.source "MyFrameLayout.java"


# instance fields
.field private onEventDetected:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 17
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/MyFrameLayout;->onEventDetected:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 18
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 20
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public setOnEventDetected(Ljava/lang/Runnable;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MyFrameLayout;->onEventDetected:Ljava/lang/Runnable;

    return-void
.end method
