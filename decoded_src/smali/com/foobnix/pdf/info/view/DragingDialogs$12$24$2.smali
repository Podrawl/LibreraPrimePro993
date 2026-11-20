.class Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;->onClick(Landroid/view/View;)V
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
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;

.field final synthetic val$MyProgressBar1:Lcom/foobnix/pdf/info/view/MyProgressBar;

.field final synthetic val$progressText:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;Landroid/widget/TextView;Lcom/foobnix/pdf/info/view/MyProgressBar;)V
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

    .line 1277
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;->val$progressText:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;->val$MyProgressBar1:Lcom/foobnix/pdf/info/view/MyProgressBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1277
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;->onResultRecive(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;)Z
    .locals 2

    .line 1279
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2$1;

    invoke-direct {v1, p0, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    return p1
.end method
