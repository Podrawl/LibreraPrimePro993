.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$43;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->authoFit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1950
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$43;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1954
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/foobnix/pdf/search/activity/PageImageState;->isAutoFit:Z

    .line 1955
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$43;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    if-eqz v0, :cond_0

    .line 1956
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$43;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->cleanImageMatrix()V

    .line 1958
    :cond_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/MessageAutoFit;

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$43;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->viewPager:Lcom/foobnix/pdf/search/view/VerticalViewPager;

    invoke-virtual {v2}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->getCurrentItem()I

    move-result v2

    invoke-direct {v1, v2}, Lcom/foobnix/pdf/search/activity/msg/MessageAutoFit;-><init>(I)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
