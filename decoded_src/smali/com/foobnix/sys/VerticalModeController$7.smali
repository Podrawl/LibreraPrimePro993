.class Lcom/foobnix/sys/VerticalModeController$7;
.super Ljava/lang/Object;
.source "VerticalModeController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/sys/VerticalModeController;->auto()V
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

    .line 540
    iput-object p1, p0, Lcom/foobnix/sys/VerticalModeController$7;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 545
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isLoopAutoplay:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$7;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {v0}, Lcom/foobnix/sys/VerticalModeController;->-$$Nest$fgetctr(Lcom/foobnix/sys/VerticalModeController;)Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->getScrollLimits()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v2, p0, Lcom/foobnix/sys/VerticalModeController$7;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {v2}, Lcom/foobnix/sys/VerticalModeController;->-$$Nest$fgetctr(Lcom/foobnix/sys/VerticalModeController;)Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    move-result-object v2

    invoke-virtual {v2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v2

    invoke-interface {v2}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v2

    invoke-interface {v2}, Lorg/ebookdroid/ui/viewer/IView;->getScrollY()I

    move-result v2

    if-ne v0, v2, :cond_0

    .line 546
    const-string v0, "onScrollY 01"

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 547
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$7;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-virtual {v0, v1}, Lcom/foobnix/sys/VerticalModeController;->onScrollY(I)V

    return-void

    .line 549
    :cond_0
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$7;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {v0}, Lcom/foobnix/sys/VerticalModeController;->-$$Nest$fgetctr(Lcom/foobnix/sys/VerticalModeController;)Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lorg/ebookdroid/ui/viewer/IView;->scrollBy(II)V

    return-void
.end method
