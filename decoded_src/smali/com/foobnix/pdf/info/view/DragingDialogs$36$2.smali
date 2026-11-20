.class Lcom/foobnix/pdf/info/view/DragingDialogs$36$2;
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

.field final synthetic val$isShowChaptersOnProgress:Landroid/widget/CheckBox;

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

    .line 3323
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$2;->val$isShowChaptersOnProgress:Landroid/widget/CheckBox;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$2;->val$isShowSubChaptersOnProgress:Landroid/widget/CheckBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 3325
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->isShowReadingProgress:Z

    .line 3326
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isEditMode:Z

    .line 3327
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 3328
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 3330
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$2;->val$isShowChaptersOnProgress:Landroid/widget/CheckBox;

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3331
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$2;->val$isShowChaptersOnProgress:Landroid/widget/CheckBox;

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 3333
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$2;->val$isShowSubChaptersOnProgress:Landroid/widget/CheckBox;

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setEnabled(Z)V

    if-nez p2, :cond_1

    .line 3335
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$2;->val$isShowSubChaptersOnProgress:Landroid/widget/CheckBox;

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    :cond_1
    return-void
.end method
