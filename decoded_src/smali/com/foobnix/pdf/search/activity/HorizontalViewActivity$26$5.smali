.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$5;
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

    .line 777
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$5;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 781
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$5;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->-$$Nest$mcloseDialogs(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;)Z

    .line 782
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$5;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onModeChange:Landroid/widget/ImageView;

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_108_text_resize:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 783
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isDouble:Z

    .line 784
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isCut:Z

    .line 785
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isCrop:Z

    .line 786
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    const/4 v1, 0x1

    iput-boolean v1, p1, Lcom/foobnix/model/AppSP;->isSmartReflow:Z

    .line 788
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/model/AppBook;->updateFromAppState()V

    .line 789
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object p1

    invoke-static {p1}, Lorg/ebookdroid/common/settings/books/SharedBooks;->save(Lcom/foobnix/model/AppBook;)V

    .line 791
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->stop()V

    .line 795
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$5;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->cleanImageMatrix()V

    .line 796
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$5;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->reloadDoc:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 797
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$5;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->authoFit()V

    return v0
.end method
