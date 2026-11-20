.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$1;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 654
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 658
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->-$$Nest$mcloseDialogs(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;)Z

    .line 659
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onModeChange:Landroid/widget/ImageView;

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_two_page_one:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 660
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isDouble:Z

    .line 661
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isDoubleCoverAlone:Z

    .line 662
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isCut:Z

    .line 663
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isSmartReflow:Z

    .line 665
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/model/AppBook;->updateFromAppState()V

    .line 666
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object p1

    invoke-static {p1}, Lorg/ebookdroid/common/settings/books/SharedBooks;->save(Lcom/foobnix/model/AppBook;)V

    .line 668
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isTextFormat()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 669
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->nullAdapter()V

    .line 670
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->restartActivity()V

    .line 671
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->cleanImageMatrix()V

    goto :goto_0

    .line 673
    :cond_0
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->stop()V

    .line 674
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->cleanImageMatrix()V

    .line 675
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->reloadDoc:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 676
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->authoFit()V

    :goto_0
    return v0
.end method
