.class Lcom/foobnix/ui2/fragment/CloudsFragment2$5$1;
.super Ljava/lang/Object;
.source "CloudsFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/CloudsFragment2$5;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/CloudsFragment2$5;

.field final synthetic val$isDrive:Z


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/CloudsFragment2$5;Z)V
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

    .line 162
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2$5$1;->this$1:Lcom/foobnix/ui2/fragment/CloudsFragment2$5;

    iput-boolean p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2$5$1;->val$isDrive:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 166
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2$5$1;->this$1:Lcom/foobnix/ui2/fragment/CloudsFragment2$5;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/CloudsFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/CloudsFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 169
    :cond_0
    iget-boolean v0, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2$5$1;->val$isDrive:Z

    if-eqz v0, :cond_1

    .line 170
    new-instance v0, Landroid/content/Intent;

    sget-object v1, Lcom/foobnix/ui2/fragment/UIFragment;->INTENT_TINT_CHANGE:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/foobnix/ui2/MainTabs2;->EXTRA_PAGE_NUMBER:Ljava/lang/String;

    sget-object v2, Lcom/foobnix/pdf/info/wrapper/UITab;->BrowseFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    .line 171
    invoke-static {v2}, Lcom/foobnix/pdf/info/wrapper/UITab;->getCurrentTabIndex(Lcom/foobnix/pdf/info/wrapper/UITab;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    .line 172
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2$5$1;->this$1:Lcom/foobnix/ui2/fragment/CloudsFragment2$5;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/CloudsFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/CloudsFragment2;

    invoke-virtual {v1}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 174
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/OpenDirMessage;

    const-string v2, "cloud-gdrive:/"

    invoke-direct {v1, v2}, Lcom/foobnix/pdf/search/activity/msg/OpenDirMessage;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto :goto_0

    .line 177
    :cond_1
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2$5$1;->this$1:Lcom/foobnix/ui2/fragment/CloudsFragment2$5;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/CloudsFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/CloudsFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 178
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2$5$1;->this$1:Lcom/foobnix/ui2/fragment/CloudsFragment2$5;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/CloudsFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/CloudsFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    sget v2, Lcom/foobnix/pdf/info/R$string;->success:I

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 180
    :goto_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2$5$1;->this$1:Lcom/foobnix/ui2/fragment/CloudsFragment2$5;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/CloudsFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/CloudsFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->updateImages()V

    return-void
.end method
