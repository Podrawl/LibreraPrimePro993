.class Lcom/foobnix/pdf/info/view/DragingDialogs$33$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$33;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$33;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 3126
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 3128
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->seek:Landroid/widget/SeekBar;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->cutP:I

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 3129
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->editPercent:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->cutP:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 3130
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->val$onMoveCut:Lcom/foobnix/android/utils/ResultResponse;

    if-eqz v0, :cond_0

    .line 3131
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->val$onMoveCut:Lcom/foobnix/android/utils/ResultResponse;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->cutP:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    .line 3133
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/foobnix/pdf/search/activity/PageImageState;->isShowCuttingLine:Z

    return-void
.end method
