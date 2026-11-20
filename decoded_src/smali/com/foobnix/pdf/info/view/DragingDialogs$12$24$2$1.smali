.class Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;->onResultRecive(Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;

.field final synthetic val$result:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;Ljava/lang/String;)V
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

    .line 1279
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2$1;->this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2$1;->val$result:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1281
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2$1;->this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;->val$progressText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2$1;->val$result:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1282
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2$1;->val$result:Ljava/lang/String;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2$1;->this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v2, Lcom/foobnix/pdf/info/R$string;->success:I

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1283
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2$1;->this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;->val$MyProgressBar1:Lcom/foobnix/pdf/info/view/MyProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    :cond_0
    return-void
.end method
