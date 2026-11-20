.class Lcom/foobnix/pdf/info/ADS$1;
.super Lcom/google/android/gms/ads/rewarded/RewardedAdLoadCallback;
.source "ADS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/ADS;->loadRewardedAd(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/ADS;

.field final synthetic val$onRewardLoaded:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/ADS;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 145
    iput-object p1, p0, Lcom/foobnix/pdf/info/ADS$1;->this$0:Lcom/foobnix/pdf/info/ADS;

    iput-object p2, p0, Lcom/foobnix/pdf/info/ADS$1;->val$onRewardLoaded:Ljava/lang/Runnable;

    invoke-direct {p0}, Lcom/google/android/gms/ads/rewarded/RewardedAdLoadCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdFailedToLoad(Lcom/google/android/gms/ads/LoadAdError;)V
    .locals 2

    .line 156
    iget-object v0, p0, Lcom/foobnix/pdf/info/ADS$1;->this$0:Lcom/foobnix/pdf/info/ADS;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/ADS;->-$$Nest$fputrewardedAd(Lcom/foobnix/pdf/info/ADS;Lcom/google/android/gms/ads/rewarded/RewardedAd;)V

    .line 157
    const-string v0, "RewardedAd failed"

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "ADS1"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public onAdLoaded(Lcom/google/android/gms/ads/rewarded/RewardedAd;)V
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/foobnix/pdf/info/ADS$1;->this$0:Lcom/foobnix/pdf/info/ADS;

    invoke-static {v0, p1}, Lcom/foobnix/pdf/info/ADS;->-$$Nest$fputrewardedAd(Lcom/foobnix/pdf/info/ADS;Lcom/google/android/gms/ads/rewarded/RewardedAd;)V

    .line 148
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/foobnix/model/AppSP;->rewardedAdLoadedTime:J

    .line 149
    iget-object p1, p0, Lcom/foobnix/pdf/info/ADS$1;->val$onRewardLoaded:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 150
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 152
    :cond_0
    const-string p1, "RewardedAd loaded"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "ADS1"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method
