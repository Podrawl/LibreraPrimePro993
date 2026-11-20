.class Lcom/foobnix/pdf/info/view/DragingDialogs$36$3;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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

.field final synthetic val$isShowReadingProgress:Landroid/widget/CheckBox;

.field final synthetic val$isShowSubChaptersOnProgress:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3342
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$3;->val$isShowReadingProgress:Landroid/widget/CheckBox;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$3;->val$isShowSubChaptersOnProgress:Landroid/widget/CheckBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 3344
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->isShowChaptersOnProgress:Z

    .line 3345
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isEditMode:Z

    .line 3346
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 3347
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    if-eqz p2, :cond_1

    .line 3350
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$3;->val$isShowReadingProgress:Landroid/widget/CheckBox;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void

    .line 3352
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isShowSubChaptersOnProgress:Z

    .line 3353
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$3;->val$isShowSubChaptersOnProgress:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method
