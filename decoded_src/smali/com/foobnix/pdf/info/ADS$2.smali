.class Lcom/foobnix/pdf/info/ADS$2;
.super Lcom/google/android/gms/ads/interstitial/InterstitialAdLoadCallback;
.source "ADS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/ADS;->loadInterstitial(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/ADS;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/ADS;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 194
    iput-object p1, p0, Lcom/foobnix/pdf/info/ADS$2;->this$0:Lcom/foobnix/pdf/info/ADS;

    invoke-direct {p0}, Lcom/google/android/gms/ads/interstitial/InterstitialAdLoadCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdFailedToLoad(Lcom/google/android/gms/ads/LoadAdError;)V
    .locals 1

    .line 196
    invoke-super {p0, p1}, Lcom/google/android/gms/ads/interstitial/InterstitialAdLoadCallback;->onAdFailedToLoad(Lcom/google/android/gms/ads/LoadAdError;)V

    .line 197
    const-string v0, "Interstitial LoadAdError"

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "ADS1"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 198
    iget-object p1, p0, Lcom/foobnix/pdf/info/ADS$2;->this$0:Lcom/foobnix/pdf/info/ADS;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/ADS;->-$$Nest$fputinterstitialAd(Lcom/foobnix/pdf/info/ADS;Lcom/google/android/gms/ads/interstitial/InterstitialAd;)V

    return-void
.end method

.method public onAdLoaded(Lcom/google/android/gms/ads/interstitial/InterstitialAd;)V
    .locals 2

    .line 202
    invoke-super {p0, p1}, Lcom/google/android/gms/ads/interstitial/InterstitialAdLoadCallback;->onAdLoaded(Lcom/google/android/gms/ads/interstitial/InterstitialAd;)V

    .line 203
    const-string v0, "Interstitial loaded"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "ADS1"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 204
    iget-object v0, p0, Lcom/foobnix/pdf/info/ADS$2;->this$0:Lcom/foobnix/pdf/info/ADS;

    invoke-static {v0, p1}, Lcom/foobnix/pdf/info/ADS;->-$$Nest$fputinterstitialAd(Lcom/foobnix/pdf/info/ADS;Lcom/google/android/gms/ads/interstitial/InterstitialAd;)V

    .line 205
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/foobnix/model/AppSP;->interstitialLoadAdTime:J

    return-void
.end method
