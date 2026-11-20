.class Lcom/foobnix/pdf/info/view/DragingDialogs$39$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$39;->beforeCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 4607
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 4609
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

    iget v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$initHash:I

    invoke-static {}, Lcom/foobnix/android/utils/Objects;->appHash()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 4610
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v2, Lcom/foobnix/pdf/info/R$string;->you_neet_to_apply_the_new_settings:I

    .line 4611
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v3, Lcom/foobnix/pdf/info/R$string;->apply:I

    .line 4612
    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$39$1$1;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$1$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39$1;)V

    .line 4610
    invoke-static {v0, v1, v2, v3}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 4619
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$anchor:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$onRefresh:Ljava/lang/Runnable;

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

    iget-object v3, v3, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$updateUIRefresh:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogPreferences(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method
