.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$50;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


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

    .line 2536
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$50;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 1

    .line 2576
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$50;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {v0, p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->-$$Nest$fputcurrentScrollState(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;I)V

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    return-void
.end method

.method public onPageSelected(I)V
    .locals 5

    .line 2540
    sput p1, Lcom/foobnix/pdf/search/activity/PageImageState;->currentPage:I

    .line 2541
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$50;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$50;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->viewPager:Lcom/foobnix/pdf/search/view/VerticalViewPager;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->getCurrentItem()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->setCurrentPage(I)V

    .line 2542
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$50;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->updateUI(I)V

    .line 2544
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/pdf/search/activity/PageImageState;->isAutoFit:Z

    if-eqz v0, :cond_0

    .line 2545
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/MessageAutoFit;

    invoke-direct {v1, p1}, Lcom/foobnix/pdf/search/activity/msg/MessageAutoFit;-><init>(I)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 2548
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->inactivityTime:I

    if-lez v0, :cond_1

    .line 2549
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$50;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 2550
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->inactivityTime:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "FLAG_KEEP_SCREEN_ON"

    const-string v2, "add"

    filled-new-array {v1, v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "FLAG addFlags"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 2551
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$50;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$50;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->clearFlags:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2552
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$50;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$50;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->clearFlags:Ljava/lang/Runnable;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->inactivityTime:I

    int-to-long v3, v3

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2555
    :cond_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "onPageSelected"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 2557
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$50;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->progressDraw:Lcom/foobnix/pdf/info/view/ProgressDraw;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/view/ProgressDraw;->updateProgress(I)V

    .line 2559
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;

    sget v1, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_HIDE:I

    invoke-direct {v0, v1}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(I)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 2561
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_2

    .line 2562
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$50;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$50;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    sget v2, Lcom/foobnix/pdf/info/R$string;->m_current_page:I

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$50;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurentPageFirst1()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/Apps;->accessibilityText(Landroid/content/Context;Ljava/lang/String;)V

    .line 2563
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$50;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->checkReadingTimer()Z

    :cond_2
    return-void
.end method
