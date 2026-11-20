.class public Lcom/google/android/ump/ConsentInformation;
.super Ljava/lang/Object;
.source "ConsentInformation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/ump/ConsentInformation$PrivacyOptionsRequirementStatus;,
        Lcom/google/android/ump/ConsentInformation$ConsentStatus;,
        Lcom/google/android/ump/ConsentInformation$OnConsentInfoUpdateFailureListener;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public canRequestAds()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getConsentStatus()Lcom/google/android/ump/ConsentInformation$ConsentStatus;
    .locals 1

    .line 21
    sget-object v0, Lcom/google/android/ump/ConsentInformation$ConsentStatus;->REQUIRED:Lcom/google/android/ump/ConsentInformation$ConsentStatus;

    return-object v0
.end method

.method public getPrivacyOptionsRequirementStatus()Lcom/google/android/ump/ConsentInformation$PrivacyOptionsRequirementStatus;
    .locals 1

    .line 13
    sget-object v0, Lcom/google/android/ump/ConsentInformation$PrivacyOptionsRequirementStatus;->OBTAINED:Lcom/google/android/ump/ConsentInformation$PrivacyOptionsRequirementStatus;

    return-object v0
.end method

.method public isConsentFormAvailable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public requestConsentInfoUpdate(Ljava/lang/Object;Lcom/google/android/ump/ConsentRequestParameters;Ljava/lang/Runnable;Lcom/google/android/ump/ConsentInformation$OnConsentInfoUpdateFailureListener;)V
    .locals 0

    return-void
.end method
