.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$45;
.super Lcom/foobnix/pdf/search/activity/UpdatableFragmentPagerAdapter;
.source "HorizontalViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->createAdapter()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

.field final synthetic val$count:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;Landroidx/fragment/app/FragmentManager;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 2003
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$45;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iput p3, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$45;->val$count:I

    invoke-direct {p0, p2}, Lcom/foobnix/pdf/search/activity/UpdatableFragmentPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 2007
    iget v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$45;->val$count:I

    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .locals 4

    .line 2012
    new-instance v0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;

    invoke-direct {v0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;-><init>()V

    .line 2014
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 2015
    const-string v2, "pos"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2016
    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$45;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v2}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isTextFormat()Z

    move-result v2

    const-string v3, "isTEXT"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2017
    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$45;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v2, p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getPageUrl(I)Lcom/foobnix/pdf/info/PageUrl;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/PageUrl;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "pagePath"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2019
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method public restoreState(Landroid/os/Parcelable;Ljava/lang/ClassLoader;)V
    .locals 2

    .line 2038
    :try_start_0
    invoke-super {p0, p1, p2}, Lcom/foobnix/pdf/search/activity/UpdatableFragmentPagerAdapter;->restoreState(Landroid/os/Parcelable;Ljava/lang/ClassLoader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 2040
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$45;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    const/4 v1, 0x1

    invoke-static {p2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p2

    .line 2041
    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    const/4 p2, 0x0

    .line 2042
    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public saveState()Landroid/os/Parcelable;
    .locals 4

    .line 2026
    :try_start_0
    invoke-super {p0}, Lcom/foobnix/pdf/search/activity/UpdatableFragmentPagerAdapter;->saveState()Landroid/os/Parcelable;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 2028
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$45;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    sget v2, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    .line 2029
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    const/4 v1, 0x0

    .line 2030
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    return-object v0
.end method
