.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$36;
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

    .line 1602
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$36;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1606
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$36;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->saveCurrentPageAsync()V

    .line 1607
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$36;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->viewPager:Lcom/foobnix/pdf/search/view/VerticalViewPager;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->getCurrentItem()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->updateUI(I)V

    .line 1608
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$36;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->showHideInfoToolBar()V

    .line 1609
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$36;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->updateSeekBarColorAndSize()V

    .line 1610
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$36;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->overlay:Landroid/view/View;

    invoke-static {v0}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->updateOverlay(Landroid/view/View;)V

    .line 1611
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$36;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->hideShow()V

    .line 1612
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->stop()V

    .line 1613
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$36;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->showPagesHelper()V

    .line 1614
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$36;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onBC:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    invoke-static {v0}, Lcom/foobnix/pdf/search/activity/ViewBinder;->updateBrightness(Lcom/foobnix/pdf/info/view/UnderlineImageView;)V

    return-void
.end method
