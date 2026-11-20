.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$39;
.super Lcom/foobnix/pdf/search/activity/HorizontalModeController;
.source "HorizontalViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->initAsync(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;Landroid/app/Activity;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 1749
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$39;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0, p2, p3, p4}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;-><init>(Landroid/app/Activity;II)V

    return-void
.end method


# virtual methods
.method public notifyAdapterDataChanged()V
    .locals 0

    return-void
.end method

.method public onGoToPageImpl(I)V
    .locals 1

    .line 1752
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$39;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->updateUI(I)V

    .line 1753
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/search/activity/msg/InvalidateMessage;

    invoke-direct {v0}, Lcom/foobnix/pdf/search/activity/msg/InvalidateMessage;-><init>()V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public showInterstialAndClose()V
    .locals 1

    .line 1762
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$39;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->showInterstitial()V

    return-void
.end method
