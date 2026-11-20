.class Lcom/foobnix/sys/VerticalModeController$2;
.super Ljava/lang/Object;
.source "VerticalModeController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/sys/VerticalModeController;->onPrevScreen(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/sys/VerticalModeController;

.field final synthetic val$before:I


# direct methods
.method constructor <init>(Lcom/foobnix/sys/VerticalModeController;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 288
    iput-object p1, p0, Lcom/foobnix/sys/VerticalModeController$2;->this$0:Lcom/foobnix/sys/VerticalModeController;

    iput p2, p0, Lcom/foobnix/sys/VerticalModeController$2;->val$before:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 291
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$2;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {v0}, Lcom/foobnix/sys/VerticalModeController;->-$$Nest$fgetctr(Lcom/foobnix/sys/VerticalModeController;)Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->getScrollY()I

    move-result v0

    .line 292
    iget v1, p0, Lcom/foobnix/sys/VerticalModeController$2;->val$before:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, " before == after"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 293
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    iget v1, p0, Lcom/foobnix/sys/VerticalModeController$2;->val$before:I

    if-ne v1, v0, :cond_0

    .line 294
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$2;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {v0}, Lcom/foobnix/sys/VerticalModeController;->-$$Nest$fgetctr(Lcom/foobnix/sys/VerticalModeController;)Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->stopScroller()V

    .line 295
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$2;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {v0}, Lcom/foobnix/sys/VerticalModeController;->-$$Nest$fgetctr(Lcom/foobnix/sys/VerticalModeController;)Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController$2;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-virtual {v1}, Lcom/foobnix/sys/VerticalModeController;->getPageCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Lorg/ebookdroid/ui/viewer/IViewController;->goToPage(I)Lorg/ebookdroid/core/ViewState;

    :cond_0
    return-void
.end method
