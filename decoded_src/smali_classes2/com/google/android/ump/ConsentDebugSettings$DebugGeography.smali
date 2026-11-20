.class public final enum Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;
.super Ljava/lang/Enum;
.source "ConsentDebugSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/ump/ConsentDebugSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DebugGeography"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;

.field public static final enum DEBUG_GEOGRAPHY_EEA:Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;


# direct methods
.method private static synthetic $values()[Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;
    .locals 1

    .line 4
    sget-object v0, Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;->DEBUG_GEOGRAPHY_EEA:Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;

    filled-new-array {v0}, [Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 5
    new-instance v0, Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;

    const-string v1, "DEBUG_GEOGRAPHY_EEA"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;->DEBUG_GEOGRAPHY_EEA:Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;

    .line 4
    invoke-static {}, Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;->$values()[Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;

    move-result-object v0

    sput-object v0, Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;->$VALUES:[Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 4
    const-class v0, Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;

    return-object p0
.end method

.method public static values()[Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;
    .locals 1

    .line 4
    sget-object v0, Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;->$VALUES:[Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;

    invoke-virtual {v0}, [Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;

    return-object v0
.end method
