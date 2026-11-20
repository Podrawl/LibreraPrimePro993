.class public Lcom/google/android/gms/ads/AdRequest$Builder;
.super Ljava/lang/Object;
.source "AdRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/ads/AdRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addTestDevice(I)Lcom/google/android/gms/ads/AdRequest$Builder;
    .locals 0

    .line 11
    sget-object p1, Lcom/google/android/gms/ads/AdRequest;->builder:Lcom/google/android/gms/ads/AdRequest$Builder;

    return-object p1
.end method

.method public addTestDevice(Ljava/lang/String;)Lcom/google/android/gms/ads/AdRequest$Builder;
    .locals 0

    .line 15
    sget-object p1, Lcom/google/android/gms/ads/AdRequest;->builder:Lcom/google/android/gms/ads/AdRequest$Builder;

    return-object p1
.end method

.method public build()Lcom/google/android/gms/ads/AdRequest;
    .locals 1

    .line 19
    new-instance v0, Lcom/google/android/gms/ads/AdRequest;

    invoke-direct {v0}, Lcom/google/android/gms/ads/AdRequest;-><init>()V

    return-object v0
.end method
