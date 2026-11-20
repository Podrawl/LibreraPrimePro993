.class public Lorg/ebookdroid/core/AbstractViewController$GestureListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "AbstractViewController.java"

# interfaces
.implements Lorg/ebookdroid/common/touch/IMultiTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/core/AbstractViewController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "GestureListener"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/core/AbstractViewController;


# direct methods
.method protected constructor <init>(Lorg/ebookdroid/core/AbstractViewController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 691
    iput-object p1, p0, Lorg/ebookdroid/core/AbstractViewController$GestureListener;->this$0:Lorg/ebookdroid/core/AbstractViewController;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 700
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractViewController$GestureListener;->this$0:Lorg/ebookdroid/core/AbstractViewController;

    sget-object v1, Lorg/ebookdroid/common/touch/TouchManager$Touch;->DoubleTap:Lorg/ebookdroid/common/touch/TouchManager$Touch;

    invoke-virtual {v0, v1, p1}, Lorg/ebookdroid/core/AbstractViewController;->processTap(Lorg/ebookdroid/common/touch/TouchManager$Touch;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 710
    iget-object p1, p0, Lorg/ebookdroid/core/AbstractViewController$GestureListener;->this$0:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p1}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IView;->forceFinishScroll()V

    const/4 p1, 0x1

    return p1
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 6

    .line 722
    iget-object p1, p0, Lorg/ebookdroid/core/AbstractViewController$GestureListener;->this$0:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p1}, Lorg/ebookdroid/core/AbstractViewController;->getScrollLimits()Landroid/graphics/Rect;

    move-result-object p1

    div-float p2, p3, p4

    .line 724
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    float-to-double v0, p2

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpg-double p2, v0, v2

    const/4 v0, 0x0

    if-gez p2, :cond_0

    move p2, v0

    goto :goto_0

    :cond_0
    move p2, p3

    :goto_0
    div-float p3, p4, p3

    .line 727
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    float-to-double v4, p3

    cmpg-double p3, v4, v2

    if-gez p3, :cond_1

    move p4, v0

    .line 730
    :cond_1
    iget-object p3, p0, Lorg/ebookdroid/core/AbstractViewController$GestureListener;->this$0:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p3}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p3

    invoke-interface {p3, p2, p4, p1}, Lorg/ebookdroid/ui/viewer/IView;->startFling(FFLandroid/graphics/Rect;)V

    .line 731
    iget-object p1, p0, Lorg/ebookdroid/core/AbstractViewController$GestureListener;->this$0:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p1}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IView;->redrawView()V

    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 0

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 4

    div-float p1, p3, p4

    .line 744
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    float-to-double p1, p1

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    cmpg-double p1, p1, v0

    const/4 p2, 0x0

    if-gez p1, :cond_0

    move p1, p2

    goto :goto_0

    :cond_0
    move p1, p3

    :goto_0
    div-float p3, p4, p3

    .line 747
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    float-to-double v2, p3

    cmpg-double p3, v2, v0

    if-gez p3, :cond_1

    move p4, p2

    .line 750
    :cond_1
    iget-object p2, p0, Lorg/ebookdroid/core/AbstractViewController$GestureListener;->this$0:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p2}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p2

    float-to-int p1, p1

    float-to-int p3, p4

    invoke-interface {p2, p1, p3}, Lorg/ebookdroid/ui/viewer/IView;->scrollBy(II)V

    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 771
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractViewController$GestureListener;->this$0:Lorg/ebookdroid/core/AbstractViewController;

    sget-object v1, Lorg/ebookdroid/common/touch/TouchManager$Touch;->SingleTap:Lorg/ebookdroid/common/touch/TouchManager$Touch;

    invoke-virtual {v0, v1, p1}, Lorg/ebookdroid/core/AbstractViewController;->processTap(Lorg/ebookdroid/common/touch/TouchManager$Touch;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onTwoFingerPinch(Landroid/view/MotionEvent;FF)V
    .locals 0

    div-float/2addr p3, p2

    float-to-double p1, p3

    .line 788
    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    double-to-float p1, p1

    .line 789
    iget-object p2, p0, Lorg/ebookdroid/core/AbstractViewController$GestureListener;->this$0:Lorg/ebookdroid/core/AbstractViewController;

    iget-object p2, p2, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {p2}, Lorg/ebookdroid/ui/viewer/IActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/ebookdroid/core/models/ZoomModel;->scaleZoom(F)V

    return-void
.end method

.method public onTwoFingerPinchEnd(Landroid/view/MotionEvent;)V
    .locals 0

    .line 795
    iget-object p1, p0, Lorg/ebookdroid/core/AbstractViewController$GestureListener;->this$0:Lorg/ebookdroid/core/AbstractViewController;

    iget-object p1, p1, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object p1

    invoke-virtual {p1}, Lorg/ebookdroid/core/models/ZoomModel;->commit()V

    return-void
.end method

.method public onTwoFingerTap(Landroid/view/MotionEvent;)V
    .locals 2

    .line 801
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractViewController$GestureListener;->this$0:Lorg/ebookdroid/core/AbstractViewController;

    sget-object v1, Lorg/ebookdroid/common/touch/TouchManager$Touch;->TwoFingerTap:Lorg/ebookdroid/common/touch/TouchManager$Touch;

    invoke-virtual {v0, v1, p1}, Lorg/ebookdroid/core/AbstractViewController;->processTap(Lorg/ebookdroid/common/touch/TouchManager$Touch;Landroid/view/MotionEvent;)Z

    return-void
.end method
