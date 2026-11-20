.class Lcom/foobnix/pdf/info/widget/ChooserDialogFragment$2;
.super Ljava/lang/Object;
.source "ChooserDialogFragment.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 97
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment$2;->this$0:Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 97
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment$2;->onResultRecive(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;)Z
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment$2;->this$0:Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->-$$Nest$fgetonSelectListener(Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;)Lcom/foobnix/android/utils/ResultResponse2;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment$2;->this$0:Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 101
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment$2;->this$0:Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->-$$Nest$fgetonSelectListener(Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;)Lcom/foobnix/android/utils/ResultResponse2;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment$2;->this$0:Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lcom/foobnix/android/utils/ResultResponse2;->onResultRecive(Ljava/lang/Object;Ljava/lang/Object;)Z

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
