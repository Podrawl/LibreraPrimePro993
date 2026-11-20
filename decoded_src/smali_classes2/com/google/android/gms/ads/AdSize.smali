.class public Lcom/google/android/gms/ads/AdSize;
.super Ljava/lang/Object;
.source "AdSize.java"


# static fields
.field public static final BANNER:Lcom/google/android/gms/ads/AdSize;

.field public static final FULL_BANNER:Lcom/google/android/gms/ads/AdSize;

.field public static final FULL_WIDTH:Lcom/google/android/gms/ads/AdSize;

.field public static final LARGE_BANNER:Lcom/google/android/gms/ads/AdSize;

.field public static final SMART_BANNER:Lcom/google/android/gms/ads/AdSize;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 6
    new-instance v0, Lcom/google/android/gms/ads/AdSize;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/google/android/gms/ads/AdSize;-><init>(II)V

    sput-object v0, Lcom/google/android/gms/ads/AdSize;->SMART_BANNER:Lcom/google/android/gms/ads/AdSize;

    .line 7
    new-instance v0, Lcom/google/android/gms/ads/AdSize;

    invoke-direct {v0, v1, v1}, Lcom/google/android/gms/ads/AdSize;-><init>(II)V

    sput-object v0, Lcom/google/android/gms/ads/AdSize;->FULL_WIDTH:Lcom/google/android/gms/ads/AdSize;

    .line 8
    new-instance v0, Lcom/google/android/gms/ads/AdSize;

    invoke-direct {v0, v1, v1}, Lcom/google/android/gms/ads/AdSize;-><init>(II)V

    sput-object v0, Lcom/google/android/gms/ads/AdSize;->LARGE_BANNER:Lcom/google/android/gms/ads/AdSize;

    .line 9
    new-instance v0, Lcom/google/android/gms/ads/AdSize;

    invoke-direct {v0, v1, v1}, Lcom/google/android/gms/ads/AdSize;-><init>(II)V

    sput-object v0, Lcom/google/android/gms/ads/AdSize;->BANNER:Lcom/google/android/gms/ads/AdSize;

    .line 10
    new-instance v0, Lcom/google/android/gms/ads/AdSize;

    invoke-direct {v0, v1, v1}, Lcom/google/android/gms/ads/AdSize;-><init>(II)V

    sput-object v0, Lcom/google/android/gms/ads/AdSize;->FULL_BANNER:Lcom/google/android/gms/ads/AdSize;

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCurrentOrientationAnchoredAdaptiveBannerAdSize(Landroid/app/Activity;I)Lcom/google/android/gms/ads/AdSize;
    .locals 0

    .line 17
    new-instance p0, Lcom/google/android/gms/ads/AdSize;

    const/4 p1, 0x0

    invoke-direct {p0, p1, p1}, Lcom/google/android/gms/ads/AdSize;-><init>(II)V

    return-object p0
.end method

.method public static getInlineAdaptiveBannerAdSize(II)Lcom/google/android/gms/ads/AdSize;
    .locals 0

    .line 21
    new-instance p0, Lcom/google/android/gms/ads/AdSize;

    const/4 p1, 0x0

    invoke-direct {p0, p1, p1}, Lcom/google/android/gms/ads/AdSize;-><init>(II)V

    return-object p0
.end method
