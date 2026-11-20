.class public Lcom/google/android/ump/ConsentDebugSettings$Builder;
.super Ljava/lang/Object;
.source "ConsentDebugSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/ump/ConsentDebugSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addTestDeviceHashedId(Ljava/lang/String;)Lcom/google/android/ump/ConsentDebugSettings$Builder;
    .locals 0

    return-object p0
.end method

.method public build()Lcom/google/android/ump/ConsentDebugSettings;
    .locals 1

    .line 24
    new-instance v0, Lcom/google/android/ump/ConsentDebugSettings;

    invoke-direct {v0}, Lcom/google/android/ump/ConsentDebugSettings;-><init>()V

    return-object v0
.end method

.method public setDebugGeography(Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;)Lcom/google/android/ump/ConsentDebugSettings$Builder;
    .locals 0

    return-object p0
.end method
