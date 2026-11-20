.class public Lcom/google/android/ump/UserMessagingPlatform;
.super Ljava/lang/Object;
.source "UserMessagingPlatform.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/ump/UserMessagingPlatform$OnConsentFormLoadSuccessListener;,
        Lcom/google/android/ump/UserMessagingPlatform$OnConsentFormLoadFailureListener;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getConsentInformation(Ljava/lang/Object;)Lcom/google/android/ump/ConsentInformation;
    .locals 0

    .line 7
    new-instance p0, Lcom/google/android/ump/ConsentInformation;

    invoke-direct {p0}, Lcom/google/android/ump/ConsentInformation;-><init>()V

    return-object p0
.end method

.method public static loadConsentForm(Ljava/lang/Object;Lcom/google/android/ump/UserMessagingPlatform$OnConsentFormLoadSuccessListener;Lcom/google/android/ump/UserMessagingPlatform$OnConsentFormLoadFailureListener;)V
    .locals 0

    return-void
.end method

.method public static showPrivacyOptionsForm(Landroid/app/Activity;Lcom/google/android/ump/ConsentForm$OnConsentFormDismissedListener;)V
    .locals 0

    return-void
.end method
