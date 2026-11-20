.class public Lcom/foobnix/pdf/info/ADS;
.super Ljava/lang/Object;
.source "ADS.java"


# static fields
.field public static ADS_LIVE_SEC:I = 0xe10

.field public static INTERSTITIAL_DELAY_SEC:I = 0x12c

.field public static REWARDS_HOURS_IN_SECONDS:I = 0x1c20

.field private static final instance:Lcom/foobnix/pdf/info/ADS;


# instance fields
.field private adView:Lcom/google/android/gms/ads/AdView;

.field handler:Landroid/os/Handler;

.field private interstitialAd:Lcom/google/android/gms/ads/interstitial/InterstitialAd;

.field private rewardedAd:Lcom/google/android/gms/ads/rewarded/RewardedAd;


# direct methods
.method static bridge synthetic -$$Nest$fputinterstitialAd(Lcom/foobnix/pdf/info/ADS;Lcom/google/android/gms/ads/interstitial/InterstitialAd;)V
    .locals 0

    iput-object p1, p0, Lcom/foobnix/pdf/info/ADS;->interstitialAd:Lcom/google/android/gms/ads/interstitial/InterstitialAd;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputrewardedAd(Lcom/foobnix/pdf/info/ADS;Lcom/google/android/gms/ads/rewarded/RewardedAd;)V
    .locals 0

    iput-object p1, p0, Lcom/foobnix/pdf/info/ADS;->rewardedAd:Lcom/google/android/gms/ads/rewarded/RewardedAd;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 48
    new-instance v0, Lcom/foobnix/pdf/info/ADS;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/ADS;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/ADS;->instance:Lcom/foobnix/pdf/info/ADS;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized get()Lcom/foobnix/pdf/info/ADS;
    .locals 2

    const-class v0, Lcom/foobnix/pdf/info/ADS;

    monitor-enter v0

    .line 51
    :try_start_0
    sget-object v1, Lcom/foobnix/pdf/info/ADS;->instance:Lcom/foobnix/pdf/info/ADS;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static getAdRequest(Landroid/content/Context;)Lcom/google/android/gms/ads/AdRequest;
    .locals 0

    .line 363
    new-instance p0, Lcom/google/android/gms/ads/AdRequest$Builder;

    invoke-direct {p0}, Lcom/google/android/gms/ads/AdRequest$Builder;-><init>()V

    invoke-virtual {p0}, Lcom/google/android/gms/ads/AdRequest$Builder;->build()Lcom/google/android/gms/ads/AdRequest;

    move-result-object p0

    return-object p0
.end method

.method public static getByTestID(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 334
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "android_id"

    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 335
    invoke-static {p0}, Lcom/foobnix/pdf/info/ADS;->md5_2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    .line 336
    const-string v0, "device_id"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method public static hideAdsTemp(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public static final md5_2(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 343
    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 344
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 345
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    .line 348
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v1, 0x0

    .line 349
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 350
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    .line 351
    :goto_1
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x2

    if-ge v3, v4, :cond_0

    .line 352
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "0"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 354
    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 356
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 359
    :catch_0
    const-string p0, ""

    return-object p0
.end method

.method public static secondsRemain(J)J
    .locals 3

    .line 59
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, p0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide p0

    return-wide p0
.end method


# virtual methods
.method public isRewardActivated()Z
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 97
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v2

    iget-wide v2, v2, Lcom/foobnix/model/AppSP;->rewardShowTime:J

    invoke-static {v2, v3}, Lcom/foobnix/pdf/info/ADS;->secondsRemain(J)J

    move-result-wide v2

    sget v4, Lcom/foobnix/pdf/info/ADS;->REWARDS_HOURS_IN_SECONDS:I

    int-to-long v4, v4

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 98
    :goto_0
    const-string v3, "ADS1"

    const-string v4, "isRewardActivated"

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    :catch_0
    move-exception v2

    .line 101
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return v0
.end method

.method public isRewardsLoaded()Z
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/foobnix/pdf/info/ADS;->rewardedAd:Lcom/google/android/gms/ads/rewarded/RewardedAd;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public loadInterstitial(Landroid/app/Activity;)V
    .locals 5

    .line 164
    const-string v0, "ADS1"

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 168
    :cond_0
    iget-object v1, p0, Lcom/foobnix/pdf/info/ADS;->interstitialAd:Lcom/google/android/gms/ads/interstitial/InterstitialAd;

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-wide v1, v1, Lcom/foobnix/model/AppSP;->interstitialLoadAdTime:J

    invoke-static {v1, v2}, Lcom/foobnix/pdf/info/ADS;->secondsRemain(J)J

    move-result-wide v1

    sget v3, Lcom/foobnix/pdf/info/ADS;->ADS_LIVE_SEC:I

    int-to-long v3, v3

    cmp-long v1, v1, v3

    if-gez v1, :cond_1

    .line 169
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-wide v1, p1, Lcom/foobnix/model/AppSP;->interstitialLoadAdTime:J

    invoke-static {v1, v2}, Lcom/foobnix/pdf/info/ADS;->secondsRemain(J)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string v1, "loadInterstitial in cache"

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 172
    :cond_1
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/ADS;->isRewardActivated()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 176
    :cond_2
    const-string v1, "Interstitial try show"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v1, 0x0

    .line 179
    :try_start_0
    const-string v2, "Interstitial loading..."

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 181
    :try_start_1
    invoke-static {p1}, Lcom/foobnix/android/utils/Apps;->isNight(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_3

    const v0, 0x3dcccccd    # 0.1f

    .line 182
    invoke-static {v0}, Lcom/google/android/gms/ads/MobileAds;->setAppVolume(F)V

    goto :goto_0

    :cond_3
    const v0, 0x3f19999a    # 0.6f

    .line 184
    invoke-static {v0}, Lcom/google/android/gms/ads/MobileAds;->setAppVolume(F)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 187
    :try_start_2
    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 190
    :goto_0
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    const-string v2, "librera.ADMOB_FULLSCREEN_ID"

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/Apps;->getMetaData(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4

    goto :goto_1

    .line 194
    :cond_4
    sget-object v2, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/foobnix/pdf/info/ADS;->getAdRequest(Landroid/content/Context;)Lcom/google/android/gms/ads/AdRequest;

    move-result-object p1

    new-instance v3, Lcom/foobnix/pdf/info/ADS$2;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/ADS$2;-><init>(Lcom/foobnix/pdf/info/ADS;)V

    invoke-static {v2, v0, p1, v3}, Lcom/google/android/gms/ads/interstitial/InterstitialAd;->load(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 210
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_1
    return-void

    .line 165
    :cond_5
    :goto_2
    const-string p1, "Interstitial destroyed"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public loadRewardedAd(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 6

    if-eqz p1, :cond_4

    .line 125
    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 129
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/ADS;->isRewardActivated()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 132
    :cond_1
    iget-object v0, p0, Lcom/foobnix/pdf/info/ADS;->rewardedAd:Lcom/google/android/gms/ads/rewarded/RewardedAd;

    const-string v1, "ADS1"

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-wide v2, v0, Lcom/foobnix/model/AppSP;->rewardedAdLoadedTime:J

    invoke-static {v2, v3}, Lcom/foobnix/pdf/info/ADS;->secondsRemain(J)J

    move-result-wide v2

    sget v0, Lcom/foobnix/pdf/info/ADS;->ADS_LIVE_SEC:I

    int-to-long v4, v0

    cmp-long v0, v2, v4

    if-gez v0, :cond_2

    .line 133
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-wide v2, p1, Lcom/foobnix/model/AppSP;->rewardedAdLoadedTime:J

    invoke-static {v2, v3}, Lcom/foobnix/pdf/info/ADS;->secondsRemain(J)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string v0, "loadRewardedAd in cache"

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz p2, :cond_4

    .line 135
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void

    .line 139
    :cond_2
    const-string v0, "RewardedAd load started..."

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 141
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    const-string v1, "librera.ADMOB_REWARD"

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/Apps;->getMetaData(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 145
    :cond_3
    new-instance v1, Lcom/google/android/gms/ads/AdRequest$Builder;

    invoke-direct {v1}, Lcom/google/android/gms/ads/AdRequest$Builder;-><init>()V

    invoke-virtual {v1}, Lcom/google/android/gms/ads/AdRequest$Builder;->build()Lcom/google/android/gms/ads/AdRequest;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/info/ADS$1;

    invoke-direct {v2, p0, p2}, Lcom/foobnix/pdf/info/ADS$1;-><init>(Lcom/foobnix/pdf/info/ADS;Ljava/lang/Runnable;)V

    invoke-static {p1, v0, v1, v2}, Lcom/google/android/gms/ads/rewarded/RewardedAd;->load(Landroid/app/Activity;Ljava/lang/String;Lcom/google/android/gms/ads/AdRequest;Lcom/google/android/gms/ads/rewarded/RewardedAdLoadCallback;)Lcom/google/android/gms/ads/rewarded/RewardedAd;

    :cond_4
    :goto_0
    return-void
.end method

.method public onDestroyBanner()V
    .locals 2

    .line 321
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/ADS;->adView:Lcom/google/android/gms/ads/AdView;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 322
    invoke-virtual {v0, v1}, Lcom/google/android/gms/ads/AdView;->setVisibility(I)V

    .line 323
    const-string v0, "ADS1"

    const-string v1, "Banner destroy"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 324
    iget-object v0, p0, Lcom/foobnix/pdf/info/ADS;->adView:Lcom/google/android/gms/ads/AdView;

    invoke-virtual {v0}, Lcom/google/android/gms/ads/AdView;->destroy()V

    const/4 v0, 0x0

    .line 325
    iput-object v0, p0, Lcom/foobnix/pdf/info/ADS;->adView:Lcom/google/android/gms/ads/AdView;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 328
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public onPauseBanner()V
    .locals 2

    .line 293
    iget-object v0, p0, Lcom/foobnix/pdf/info/ADS;->adView:Lcom/google/android/gms/ads/AdView;

    if-eqz v0, :cond_0

    .line 294
    invoke-virtual {v0}, Lcom/google/android/gms/ads/AdView;->pause()V

    .line 295
    const-string v0, "Banner pause"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "ADS1"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onResumeBanner(Landroid/app/Activity;)V
    .locals 2

    if-eqz p1, :cond_3

    .line 300
    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 303
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/ADS;->isRewardActivated()Z

    move-result v0

    const-string v1, "ADS1"

    if-eqz v0, :cond_1

    .line 304
    const-string p1, "RewardActivated"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 305
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/ADS;->onDestroyBanner()V

    return-void

    .line 309
    :cond_1
    iget-object v0, p0, Lcom/foobnix/pdf/info/ADS;->adView:Lcom/google/android/gms/ads/AdView;

    if-eqz v0, :cond_2

    .line 310
    invoke-virtual {v0}, Lcom/google/android/gms/ads/AdView;->resume()V

    .line 311
    const-string p1, "Banner resume"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 313
    :cond_2
    invoke-static {p1}, Lcom/foobnix/pdf/info/AppsConfig;->isShowAdsInApp(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 314
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/ADS;->showBanner(Landroid/app/Activity;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public declared-synchronized showBanner(Landroid/app/Activity;)V
    .locals 5

    monitor-enter p0

    if-eqz p1, :cond_4

    .line 216
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 219
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/ADS;->isRewardActivated()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_1

    .line 220
    monitor-exit p0

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 223
    :try_start_1
    sget v1, Lcom/foobnix/pdf/info/R$id;->adFrame1:I

    invoke-virtual {p1, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    .line 224
    sget v2, Lcom/foobnix/pdf/info/R$id;->adFrame2:I

    invoke-virtual {p1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_2

    .line 231
    monitor-exit p0

    return-void

    .line 233
    :cond_2
    :try_start_2
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 234
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 235
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/ADS;->onDestroyBanner()V

    .line 237
    const-string v1, "ADS1"

    const-string v3, "Banner-show top"

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 238
    new-instance v1, Lcom/google/android/gms/ads/AdView;

    invoke-direct {v1, p1}, Lcom/google/android/gms/ads/AdView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/foobnix/pdf/info/ADS;->adView:Lcom/google/android/gms/ads/AdView;

    .line 246
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidthDP()I

    move-result v1

    sget v3, Lcom/foobnix/android/utils/Dips;->DP_25:I

    invoke-static {v1, v3}, Lcom/google/android/gms/ads/AdSize;->getInlineAdaptiveBannerAdSize(II)Lcom/google/android/gms/ads/AdSize;

    move-result-object v1

    .line 250
    iget-object v3, p0, Lcom/foobnix/pdf/info/ADS;->adView:Lcom/google/android/gms/ads/AdView;

    invoke-virtual {v3, v1}, Lcom/google/android/gms/ads/AdView;->setAdSize(Lcom/google/android/gms/ads/AdSize;)V

    .line 252
    const-string v1, "librera.ADMOB_BANNER_ID"

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/Apps;->getMetaData(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v1, :cond_3

    .line 254
    monitor-exit p0

    return-void

    .line 256
    :cond_3
    :try_start_3
    iget-object v3, p0, Lcom/foobnix/pdf/info/ADS;->adView:Lcom/google/android/gms/ads/AdView;

    invoke-virtual {v3, v1}, Lcom/google/android/gms/ads/AdView;->setAdUnitId(Ljava/lang/String;)V

    .line 258
    iget-object v1, p0, Lcom/foobnix/pdf/info/ADS;->adView:Lcom/google/android/gms/ads/AdView;

    invoke-static {p1}, Lcom/foobnix/pdf/info/ADS;->getAdRequest(Landroid/content/Context;)Lcom/google/android/gms/ads/AdRequest;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/google/android/gms/ads/AdView;->loadAd(Lcom/google/android/gms/ads/AdRequest;)V

    .line 260
    iget-object p1, p0, Lcom/foobnix/pdf/info/ADS;->adView:Lcom/google/android/gms/ads/AdView;

    new-instance v1, Lcom/foobnix/pdf/info/ADS$3;

    invoke-direct {v1, p0, v2}, Lcom/foobnix/pdf/info/ADS$3;-><init>(Lcom/foobnix/pdf/info/ADS;Landroid/widget/FrameLayout;)V

    invoke-virtual {p1, v1}, Lcom/google/android/gms/ads/AdView;->setAdListener(Lcom/google/android/gms/ads/AdListener;)V

    .line 280
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v3, -0x2

    invoke-direct {p1, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x1

    .line 282
    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 284
    iget-object v1, p0, Lcom/foobnix/pdf/info/ADS;->adView:Lcom/google/android/gms/ads/AdView;

    invoke-virtual {v1, p1}, Lcom/google/android/gms/ads/AdView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 286
    iget-object p1, p0, Lcom/foobnix/pdf/info/ADS;->adView:Lcom/google/android/gms/ads/AdView;

    invoke-virtual {v2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 288
    :try_start_4
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 290
    :goto_0
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p1

    .line 217
    :cond_4
    :goto_1
    monitor-exit p0

    return-void
.end method

.method public showInterstitial(Landroid/app/Activity;)V
    .locals 7

    if-eqz p1, :cond_4

    .line 69
    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 72
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/ADS;->isRewardActivated()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 75
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-wide v0, v0, Lcom/foobnix/model/AppSP;->interstitialLoadAdTime:J

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/ADS;->secondsRemain(J)J

    move-result-wide v0

    sget v2, Lcom/foobnix/pdf/info/ADS;->ADS_LIVE_SEC:I

    int-to-long v2, v2

    const-wide/16 v4, 0x2

    mul-long/2addr v2, v4

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    const-string v2, "ADS1"

    if-lez v0, :cond_2

    .line 76
    iput-object v1, p0, Lcom/foobnix/pdf/info/ADS;->interstitialAd:Lcom/google/android/gms/ads/interstitial/InterstitialAd;

    .line 77
    const-string p1, "showInterstitial interstitialLoadAdTime > ADS_LIVE_SEC"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 81
    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-wide v3, v0, Lcom/foobnix/model/AppSP;->interstitialAdShowTime:J

    invoke-static {v3, v4}, Lcom/foobnix/pdf/info/ADS;->secondsRemain(J)J

    move-result-wide v3

    sget v0, Lcom/foobnix/pdf/info/ADS;->INTERSTITIAL_DELAY_SEC:I

    int-to-long v5, v0

    cmp-long v0, v3, v5

    if-gez v0, :cond_3

    .line 82
    const-string p1, "showInterstitial delay timeout"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 86
    :cond_3
    iget-object v0, p0, Lcom/foobnix/pdf/info/ADS;->interstitialAd:Lcom/google/android/gms/ads/interstitial/InterstitialAd;

    if-eqz v0, :cond_4

    .line 87
    const-string v0, "showInterstitial"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 88
    iget-object v0, p0, Lcom/foobnix/pdf/info/ADS;->interstitialAd:Lcom/google/android/gms/ads/interstitial/InterstitialAd;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/ads/interstitial/InterstitialAd;->show(Ljava/lang/Object;)V

    .line 89
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p1, Lcom/foobnix/model/AppSP;->interstitialAdShowTime:J

    .line 90
    iput-object v1, p0, Lcom/foobnix/pdf/info/ADS;->interstitialAd:Lcom/google/android/gms/ads/interstitial/InterstitialAd;

    :cond_4
    :goto_0
    return-void
.end method

.method public showRewardedAd(Landroid/app/Activity;Lcom/google/android/gms/ads/OnUserEarnedRewardListener;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 107
    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 111
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/ADS;->rewardedAd:Lcom/google/android/gms/ads/rewarded/RewardedAd;

    if-eqz v0, :cond_1

    .line 112
    const-string v0, "showRewardedAd"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "ADS1"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 113
    iget-object v0, p0, Lcom/foobnix/pdf/info/ADS;->rewardedAd:Lcom/google/android/gms/ads/rewarded/RewardedAd;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/ads/rewarded/RewardedAd;->show(Landroid/app/Activity;Lcom/google/android/gms/ads/OnUserEarnedRewardListener;)V

    const/4 p1, 0x0

    .line 114
    iput-object p1, p0, Lcom/foobnix/pdf/info/ADS;->rewardedAd:Lcom/google/android/gms/ads/rewarded/RewardedAd;

    .line 115
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/foobnix/model/AppSP;->rewardShowTime:J

    :cond_1
    :goto_0
    return-void
.end method
