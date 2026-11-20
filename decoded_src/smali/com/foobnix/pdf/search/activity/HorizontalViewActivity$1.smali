.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$1;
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

    .line 151
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 155
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onBC:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    invoke-static {v0}, Lcom/foobnix/pdf/search/activity/ViewBinder;->updateBrightness(Lcom/foobnix/pdf/info/view/UnderlineImageView;)V

    .line 156
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearMemoryCache()V

    .line 157
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->viewPager:Lcom/foobnix/pdf/search/view/VerticalViewPager;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->getCurrentItem()I

    move-result v0

    .line 159
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    .line 160
    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "f"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v3, v3, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->viewPager:Lcom/foobnix/pdf/search/view/VerticalViewPager;

    invoke-virtual {v3}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->getCurrentItem()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v1

    check-cast v1, Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    .line 161
    const-string v2, "reloadDocBrigntness"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz v1, :cond_0

    .line 164
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 165
    const-string v3, "pos"

    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 166
    iget-object v3, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v3, v3, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v3}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isTextFormat()Z

    move-result v3

    const-string v4, "isTEXT"

    invoke-virtual {v2, v4, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 167
    iget-object v3, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v3, v3, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v3, v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getPageUrl(I)Lcom/foobnix/pdf/info/PageUrl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/PageUrl;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "pagePath"

    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->setArguments(Landroid/os/Bundle;)V

    .line 171
    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->loadImageGlide()V

    :cond_0
    return-void
.end method
