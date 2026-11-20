.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$34;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;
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

    .line 1197
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$34;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x0

    .line 1201
    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "flippingRunnable"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1202
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$34;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->flippingTimer:I

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->flippingInterval:I

    const/4 v3, 0x1

    if-lt v1, v2, :cond_2

    .line 1203
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$34;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iput v0, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->flippingTimer:I

    .line 1204
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$34;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurentPage()I

    move-result v1

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$34;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v2}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getPageCount()I

    move-result v2

    sub-int/2addr v2, v3

    if-ne v1, v2, :cond_1

    .line 1205
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isLoopAutoplay:Z

    if-eqz v1, :cond_0

    .line 1206
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$34;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v1, v3}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->onGoToPage(I)V

    goto :goto_0

    .line 1208
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$34;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onFlippingStop(Lcom/foobnix/pdf/search/activity/msg/FlippingStop;)V

    return-void

    .line 1212
    :cond_1
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$34;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->nextPage()V

    .line 1216
    :cond_2
    :goto_0
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$34;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget v2, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->flippingTimer:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->flippingTimer:I

    .line 1217
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$34;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->flippingIntervalView:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "{"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->flippingInterval:I

    iget-object v5, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$34;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget v5, v5, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->flippingTimer:I

    sub-int/2addr v4, v5

    add-int/2addr v4, v3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, "}"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1218
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$34;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->flippingIntervalView:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isShowToolBar:Z

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    const/16 v0, 0x8

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1219
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$34;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->flippingHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$34;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->flippingRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
