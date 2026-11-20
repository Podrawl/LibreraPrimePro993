.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$4;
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

    .line 748
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$4;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 753
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$4;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->-$$Nest$mcloseDialogs(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;)Z

    .line 754
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$4;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onModeChange:Landroid/widget/ImageView;

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_page_split:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 755
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isDouble:Z

    .line 756
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    const/4 v1, 0x1

    iput-boolean v1, p1, Lcom/foobnix/model/AppSP;->isCut:Z

    .line 757
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isSmartReflow:Z

    .line 759
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/model/AppBook;->updateFromAppState()V

    .line 760
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object p1

    invoke-static {p1}, Lorg/ebookdroid/common/settings/books/SharedBooks;->save(Lcom/foobnix/model/AppBook;)V

    .line 762
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->stop()V

    .line 766
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$4;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->cleanImageMatrix()V

    .line 767
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$4;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->reloadDoc:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 768
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$4;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->authoFit()V

    return v0
.end method
