.class Lcom/foobnix/pdf/info/view/DragingDialogs$22;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogEditColors(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/view/DrawView;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$drawView:Lcom/foobnix/pdf/info/view/DrawView;

.field final synthetic val$onClose:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/view/DrawView;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2500
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$22;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$22;->val$drawView:Lcom/foobnix/pdf/info/view/DrawView;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$22;->val$onClose:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 2502
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->annotationDrawColor:Ljava/lang/String;

    .line 2503
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2504
    sget-object v0, Lcom/foobnix/model/AppState;->COLORS:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2507
    :cond_0
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$22;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$22;->val$drawView:Lcom/foobnix/pdf/info/view/DrawView;

    invoke-virtual {v2}, Lcom/foobnix/pdf/info/view/DrawView;->getPoints()Ljava/util/List;

    move-result-object v2

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v2, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->saveChanges(Ljava/util/List;I)V

    .line 2508
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$22;->val$drawView:Lcom/foobnix/pdf/info/view/DrawView;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/DrawView;->clear()V

    .line 2509
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$22;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->saveAnnotationsToFile()V

    .line 2510
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$22;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$22;->val$onClose:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
