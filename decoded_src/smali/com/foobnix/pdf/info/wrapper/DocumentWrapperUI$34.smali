.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$34;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->initUI(Lcom/foobnix/ui2/AdsFragmentActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

.field final synthetic val$onMoveAction:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;Ljava/lang/Runnable;)V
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

    .line 1029
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$34;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iput-object p2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$34;->val$onMoveAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1033
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$34;->val$onMoveAction:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1034
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isRememberDictionary:Z

    if-eqz v0, :cond_0

    .line 1035
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    .line 1036
    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$34;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$34;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v2, v2, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->anchor:Landroid/widget/FrameLayout;

    invoke-static {v1, v2, v0}, Lcom/foobnix/pdf/info/DictsHelper;->runIntent(Landroid/app/Activity;Landroid/widget/FrameLayout;Ljava/lang/String;)V

    .line 1037
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$34;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->clearSelectedText()V

    return-void

    .line 1040
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$34;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->anchor:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$34;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$34;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v2, v2, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->updateUIRunnable:Ljava/lang/Runnable;

    const/4 v3, 0x1

    invoke-static {v0, v1, v3, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogSelectText(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;ZLjava/lang/Runnable;)V

    return-void
.end method
