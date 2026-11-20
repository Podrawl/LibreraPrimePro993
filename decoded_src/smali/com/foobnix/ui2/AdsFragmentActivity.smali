.class public abstract Lcom/foobnix/ui2/AdsFragmentActivity;
.super Landroidx/fragment/app/FragmentActivity;
.source "AdsFragmentActivity.java"


# instance fields
.field doubleBackToExitPressedOnce:Z

.field handler:Landroid/os/Handler;

.field onRewardLoaded:Ljava/lang/Runnable;

.field timeActivityCreated:J


# direct methods
.method public static synthetic $r8$lambda$NTfNSyQC8FGC8zfec26ioP62XiU(Lcom/foobnix/ui2/AdsFragmentActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/foobnix/ui2/AdsFragmentActivity;->lambda$onBackPressedAction$0()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 26
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Lcom/foobnix/ui2/AdsFragmentActivity;->doubleBackToExitPressedOnce:Z

    const-wide/16 v0, 0x0

    .line 34
    iput-wide v0, p0, Lcom/foobnix/ui2/AdsFragmentActivity;->timeActivityCreated:J

    .line 75
    new-instance v0, Lcom/foobnix/ui2/AdsFragmentActivity$2;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/AdsFragmentActivity$2;-><init>(Lcom/foobnix/ui2/AdsFragmentActivity;)V

    iput-object v0, p0, Lcom/foobnix/ui2/AdsFragmentActivity;->onRewardLoaded:Ljava/lang/Runnable;

    return-void
.end method

.method private synthetic lambda$onBackPressedAction$0()V
    .locals 2

    const/4 v0, 0x0

    .line 199
    iput-boolean v0, p0, Lcom/foobnix/ui2/AdsFragmentActivity;->doubleBackToExitPressedOnce:Z

    .line 200
    const-string v1, "timer"

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "onBackPressed"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 201
    invoke-virtual {p0}, Lcom/foobnix/ui2/AdsFragmentActivity;->onBackPressedImpl()V

    return-void
.end method


# virtual methods
.method public isRewardActivated()Z
    .locals 1

    .line 97
    invoke-static {p0}, Lcom/foobnix/pdf/info/AppsConfig;->isShowAdsInApp(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 100
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/ADS;->get()Lcom/foobnix/pdf/info/ADS;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/ADS;->isRewardActivated()Z

    move-result v0

    return v0
.end method

.method public isRewardLoaded()Z
    .locals 1

    .line 93
    invoke-static {}, Lcom/foobnix/pdf/info/ADS;->get()Lcom/foobnix/pdf/info/ADS;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/ADS;->isRewardsLoaded()Z

    move-result v0

    return v0
.end method

.method public onBackPressedAction()V
    .locals 4

    .line 188
    iget-boolean v0, p0, Lcom/foobnix/ui2/AdsFragmentActivity;->doubleBackToExitPressedOnce:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "doubleBackToExitPressedOnce"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "onBackPressed"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 189
    iget-boolean v0, p0, Lcom/foobnix/ui2/AdsFragmentActivity;->doubleBackToExitPressedOnce:Z

    if-eqz v0, :cond_0

    .line 190
    iget-object v0, p0, Lcom/foobnix/ui2/AdsFragmentActivity;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 191
    invoke-virtual {p0}, Lcom/foobnix/ui2/AdsFragmentActivity;->onBackPressedFinishImpl()V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 194
    iput-boolean v0, p0, Lcom/foobnix/ui2/AdsFragmentActivity;->doubleBackToExitPressedOnce:Z

    .line 196
    instance-of v0, p0, Lcom/foobnix/ui2/MainTabs2;

    if-eqz v0, :cond_2

    .line 197
    iget-object v0, p0, Lcom/foobnix/ui2/AdsFragmentActivity;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    .line 198
    new-instance v1, Lcom/foobnix/ui2/AdsFragmentActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/AdsFragmentActivity$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/ui2/AdsFragmentActivity;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void

    .line 206
    :cond_2
    invoke-virtual {p0}, Lcom/foobnix/ui2/AdsFragmentActivity;->onBackPressedImpl()V

    return-void
.end method

.method public abstract onBackPressedFinishImpl()V
.end method

.method public abstract onBackPressedImpl()V
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 139
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 38
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isSystemThemeColor:Z

    if-eqz v0, :cond_0

    .line 39
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->isDarkThemeOn()Z

    move-result v1

    iput v1, v0, Lcom/foobnix/model/AppState;->appTheme:I

    .line 42
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->appTheme:I

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 45
    :cond_1
    sget v0, Lcom/foobnix/pdf/info/R$style;->StyledIndicatorsBlack:I

    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/AdsFragmentActivity;->setTheme(I)V

    goto :goto_1

    .line 43
    :cond_2
    :goto_0
    sget v0, Lcom/foobnix/pdf/info/R$style;->StyledIndicatorsWhite:I

    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/AdsFragmentActivity;->setTheme(I)V

    .line 47
    :goto_1
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 49
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/foobnix/ui2/AdsFragmentActivity;->handler:Landroid/os/Handler;

    .line 50
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/foobnix/ui2/AdsFragmentActivity;->timeActivityCreated:J

    .line 52
    invoke-virtual {p0}, Lcom/foobnix/ui2/AdsFragmentActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object p1

    new-instance v0, Lcom/foobnix/ui2/AdsFragmentActivity$1;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/foobnix/ui2/AdsFragmentActivity$1;-><init>(Lcom/foobnix/ui2/AdsFragmentActivity;Z)V

    invoke-virtual {p1, v0}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/activity/OnBackPressedCallback;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 129
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onDestroy()V

    return-void
.end method

.method protected onDestroyBanner()V
    .locals 1

    .line 134
    invoke-static {}, Lcom/foobnix/pdf/info/ADS;->get()Lcom/foobnix/pdf/info/ADS;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/ADS;->onDestroyBanner()V

    return-void
.end method

.method public abstract onFinishActivity()V
.end method

.method protected onPause()V
    .locals 1

    .line 121
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onPause()V

    .line 122
    instance-of v0, p0, Lcom/foobnix/ui2/MainTabs2;

    if-eqz v0, :cond_0

    .line 123
    invoke-static {}, Lcom/foobnix/pdf/info/ADS;->get()Lcom/foobnix/pdf/info/ADS;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/ADS;->onPauseBanner()V

    :cond_0
    return-void
.end method

.method protected onPostCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 62
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onPostCreate(Landroid/os/Bundle;)V

    .line 63
    invoke-static {p0}, Lcom/foobnix/pdf/info/AppsConfig;->isShowAdsInApp(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 64
    instance-of p1, p0, Lcom/foobnix/ui2/MainTabs2;

    if-eqz p1, :cond_0

    .line 65
    invoke-static {}, Lcom/foobnix/pdf/info/ADS;->get()Lcom/foobnix/pdf/info/ADS;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/foobnix/pdf/info/ADS;->showBanner(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 156
    const-string v0, "AdsFragmentActivity onRestoreInstanceState before"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz p1, :cond_0

    .line 159
    invoke-virtual {p1}, Landroid/os/Bundle;->clear()V

    .line 161
    :cond_0
    const-string v0, "AdsFragmentActivity onRestoreInstanceState after"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 163
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 105
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    .line 106
    invoke-static {p0}, Lcom/foobnix/pdf/info/AppsConfig;->isShowAdsInApp(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 108
    instance-of v0, p0, Lcom/foobnix/ui2/MainTabs2;

    if-eqz v0, :cond_0

    .line 109
    invoke-static {}, Lcom/foobnix/pdf/info/ADS;->get()Lcom/foobnix/pdf/info/ADS;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/ADS;->onResumeBanner(Landroid/app/Activity;)V

    .line 112
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/ADS;->get()Lcom/foobnix/pdf/info/ADS;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/AdsFragmentActivity;->onRewardLoaded:Ljava/lang/Runnable;

    invoke-virtual {v0, p0, v1}, Lcom/foobnix/pdf/info/ADS;->loadRewardedAd(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 113
    invoke-static {}, Lcom/foobnix/pdf/info/ADS;->get()Lcom/foobnix/pdf/info/ADS;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/ADS;->loadInterstitial(Landroid/app/Activity;)V

    :cond_1
    return-void
.end method

.method public onRewardLoaded()V
    .locals 0

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 144
    const-string v0, "AdsFragmentActivity onSaveInstanceState before"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz p1, :cond_0

    .line 147
    invoke-virtual {p1}, Landroid/os/Bundle;->clear()V

    .line 149
    :cond_0
    const-string v0, "AdsFragmentActivity onSaveInstanceState after"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 150
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public showInterstitial()V
    .locals 2

    .line 167
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 168
    invoke-static {p0}, Lcom/foobnix/pdf/info/IMG;->pauseRequests(Landroid/content/Context;)V

    .line 169
    invoke-static {}, Lcom/foobnix/tts/TTSNotification;->hideNotification()V

    .line 170
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->shutdown()V

    .line 176
    invoke-static {}, Lcom/foobnix/pdf/info/ADS;->get()Lcom/foobnix/pdf/info/ADS;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/ADS;->showInterstitial(Landroid/app/Activity;)V

    .line 177
    invoke-virtual {p0}, Lcom/foobnix/ui2/AdsFragmentActivity;->onFinishActivity()V

    return-void
.end method

.method public showInterstitialNoFinish()V
    .locals 1

    .line 181
    invoke-static {p0}, Lcom/foobnix/pdf/info/AppsConfig;->isShowAdsInApp(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 182
    invoke-static {}, Lcom/foobnix/pdf/info/ADS;->get()Lcom/foobnix/pdf/info/ADS;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/ADS;->showInterstitial(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public showRewardVideo(Lcom/google/android/gms/ads/OnUserEarnedRewardListener;)V
    .locals 1

    .line 87
    invoke-static {p0}, Lcom/foobnix/pdf/info/AppsConfig;->isShowAdsInApp(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 88
    invoke-static {}, Lcom/foobnix/pdf/info/ADS;->get()Lcom/foobnix/pdf/info/ADS;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/foobnix/pdf/info/ADS;->showRewardedAd(Landroid/app/Activity;Lcom/google/android/gms/ads/OnUserEarnedRewardListener;)V

    :cond_0
    return-void
.end method
