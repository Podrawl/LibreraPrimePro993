.class Lcom/foobnix/pdf/search/activity/ImagePageFragment$2;
.super Ljava/lang/Object;
.source "ImagePageFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/ImagePageFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 83
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$2;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 87
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$2;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    iget v0, v0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->page:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$2;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getPriority()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->count:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "getPriority"

    const-string v4, "counter"

    filled-new-array {v0, v3, v1, v4, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "ImagePageFragment1  run "

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 88
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$2;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 89
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$2;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getPriority()I

    move-result v0

    if-nez v0, :cond_0

    .line 90
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$2;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$2;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->callback:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 91
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$2;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getPriority()I

    move-result v0

    const/4 v1, 0x1

    if-ne v1, v0, :cond_1

    .line 92
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$2;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$2;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->callback:Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 94
    :cond_1
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$2;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$2;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->callback:Ljava/lang/Runnable;

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$2;->this$0:Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-virtual {v2}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getPriority()I

    move-result v2

    mul-int/lit16 v2, v2, 0xc8

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void
.end method
