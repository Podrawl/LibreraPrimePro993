.class Lcom/foobnix/pdf/info/view/DragingDialogs$36$22;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Lcom/foobnix/StringResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$36;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

.field final synthetic val$isShowToolBar:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Landroid/widget/CheckBox;)V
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

    .line 3757
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$22;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$22;->val$isShowToolBar:Landroid/widget/CheckBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Ljava/lang/String;)Z
    .locals 2

    .line 3759
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$22;->val$isShowToolBar:Landroid/widget/CheckBox;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3760
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, v0, Lcom/foobnix/model/AppState;->statusBarColorNight:I

    .line 3761
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isEditMode:Z

    .line 3762
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$22;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 3763
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$22;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 3765
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$22;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    return v0
.end method
