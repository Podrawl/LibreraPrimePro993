.class public Lorg/ebookdroid/ui/viewer/GenericMotionEvent12;
.super Ljava/lang/Object;
.source "GenericMotionEvent12.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static onGenericMotionEvent(Landroid/view/MotionEvent;Lorg/ebookdroid/ui/viewer/VerticalViewActivity;)Z
    .locals 2

    .line 9
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_1

    .line 10
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_1

    const/16 v0, 0x9

    .line 11
    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result p0

    const/4 v0, 0x0

    cmpg-float p0, p0, v0

    if-gez p0, :cond_0

    .line 12
    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object p0

    check-cast p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getListener()Lcom/foobnix/sys/VerticalModeController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->onScrollDown()V

    goto :goto_0

    .line 14
    :cond_0
    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object p0

    check-cast p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getListener()Lcom/foobnix/sys/VerticalModeController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->onScrollUp()V

    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method
