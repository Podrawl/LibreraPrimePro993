.class Lcom/foobnix/ui2/fragment/UIFragment$2;
.super Ljava/lang/Object;
.source "UIFragment.java"

# interfaces
.implements Lcom/foobnix/ui2/fast/FastScrollStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/UIFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/UIFragment;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/UIFragment;)V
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
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment$2;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFastScrollStart()V
    .locals 2

    .line 111
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment$2;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/UIFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/IMG;->pauseRequests(Landroid/content/Context;)V

    .line 112
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment$2;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/UIFragment;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    if-eqz v0, :cond_0

    .line 113
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment$2;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/UIFragment;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setEnabled(Z)V

    :cond_0
    return-void
.end method

.method public onFastScrollStop()V
    .locals 2

    .line 101
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment$2;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/UIFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/IMG;->resumeRequests(Landroid/content/Context;)V

    .line 102
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment$2;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/UIFragment$2;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/UIFragment;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-static {v0, v1}, Lcom/foobnix/ui2/MainTabs2;->isPullToRefreshEnable(Landroid/content/Context;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment$2;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/UIFragment;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    if-eqz v0, :cond_0

    .line 104
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment$2;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/UIFragment;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setEnabled(Z)V

    :cond_0
    return-void
.end method
