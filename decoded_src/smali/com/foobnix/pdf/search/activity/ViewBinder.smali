.class public Lcom/foobnix/pdf/search/activity/ViewBinder;
.super Ljava/lang/Object;
.source "ViewBinder.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static hideShowRewardButton(Lcom/foobnix/ui2/AdsFragmentActivity;Landroid/widget/TextView;)V
    .locals 2

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 30
    :try_start_0
    invoke-virtual {p0}, Lcom/foobnix/ui2/AdsFragmentActivity;->isRewardActivated()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p0}, Lcom/foobnix/ui2/AdsFragmentActivity;->isRewardLoaded()Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    .line 33
    :cond_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    :cond_2
    :goto_0
    const/16 p0, 0x8

    .line 31
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 36
    new-array p1, v0, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public static initRewardButton(Lcom/foobnix/ui2/AdsFragmentActivity;I)Landroid/widget/TextView;
    .locals 3

    const-string/jumbo v0, "\ud83c\udf81 "

    .line 41
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/AdsFragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const/4 v1, 0x0

    .line 45
    :try_start_0
    invoke-virtual {p0}, Lcom/foobnix/ui2/AdsFragmentActivity;->isRewardActivated()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0}, Lcom/foobnix/ui2/AdsFragmentActivity;->isRewardLoaded()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 48
    :cond_0
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    :cond_1
    :goto_0
    const/16 v2, 0x8

    .line 46
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 51
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 52
    new-instance v0, Lcom/foobnix/pdf/search/activity/ViewBinder$1;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/pdf/search/activity/ViewBinder$1;-><init>(Lcom/foobnix/ui2/AdsFragmentActivity;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p0

    .line 63
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object p1
.end method

.method public static updateBrightness(Lcom/foobnix/pdf/info/view/UnderlineImageView;)V
    .locals 2

    .line 14
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isShowContrastButton:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isEnableBCOptional1:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "updateBrightness"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/16 v0, 0x8

    .line 15
    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->setVisibility(I)V

    .line 16
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isShowContrastButton:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isEnableBCOptional1:Z

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    .line 17
    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->setVisibility(I)V

    .line 20
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isEnableBCOptional1:Z

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->underline(Z)V

    return-void
.end method
