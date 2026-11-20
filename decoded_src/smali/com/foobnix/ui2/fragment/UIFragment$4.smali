.class Lcom/foobnix/ui2/fragment/UIFragment$4;
.super Ljava/lang/Object;
.source "UIFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/UIFragment;->populate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/UIFragment;

.field final synthetic val$result:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/UIFragment;Ljava/util/List;)V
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

    .line 305
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment$4;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/UIFragment$4;->val$result:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 308
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment$4;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/UIFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 309
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment$4;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/UIFragment;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    if-eqz v0, :cond_0

    .line 310
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment$4;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/UIFragment;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 311
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment$4;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/UIFragment;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 314
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment$4;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/UIFragment$4;->val$result:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/foobnix/ui2/fragment/UIFragment;->populateDataInUI(Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 316
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_1
    return-void
.end method
