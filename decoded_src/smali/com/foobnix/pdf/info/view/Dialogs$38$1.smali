.class Lcom/foobnix/pdf/info/view/Dialogs$38$1;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs$38;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/Dialogs$38;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/Dialogs$38;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1029
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$38$1;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$38;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1033
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/4 v1, 0x0

    iput v1, v0, Lcom/foobnix/model/AppState;->brigtnessImage:I

    .line 1034
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput v1, v0, Lcom/foobnix/model/AppState;->contrastImage:I

    .line 1035
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-boolean v1, v0, Lcom/foobnix/model/AppState;->bolderTextOnImage:Z

    .line 1036
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$38$1;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$38;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Dialogs$38;->val$isEnableBC:Landroid/widget/CheckBox;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->bolderTextOnImage:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1038
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$38$1;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$38;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Dialogs$38;->val$brightnesSeek:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->brigtnessImage:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 1039
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$38$1;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$38;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Dialogs$38;->val$contrastSeek:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->contrastImage:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 1041
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$38$1;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$38;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Dialogs$38;->val$actionWrapper:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
