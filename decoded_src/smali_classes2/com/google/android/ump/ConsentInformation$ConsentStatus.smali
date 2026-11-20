.class public final enum Lcom/google/android/ump/ConsentInformation$ConsentStatus;
.super Ljava/lang/Enum;
.source "ConsentInformation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/ump/ConsentInformation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ConsentStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/google/android/ump/ConsentInformation$ConsentStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/google/android/ump/ConsentInformation$ConsentStatus;

.field public static final enum OBTAINED:Lcom/google/android/ump/ConsentInformation$ConsentStatus;

.field public static final enum REQUIRED:Lcom/google/android/ump/ConsentInformation$ConsentStatus;


# direct methods
.method private static synthetic $values()[Lcom/google/android/ump/ConsentInformation$ConsentStatus;
    .locals 2

    .line 16
    sget-object v0, Lcom/google/android/ump/ConsentInformation$ConsentStatus;->REQUIRED:Lcom/google/android/ump/ConsentInformation$ConsentStatus;

    sget-object v1, Lcom/google/android/ump/ConsentInformation$ConsentStatus;->OBTAINED:Lcom/google/android/ump/ConsentInformation$ConsentStatus;

    filled-new-array {v0, v1}, [Lcom/google/android/ump/ConsentInformation$ConsentStatus;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 17
    new-instance v0, Lcom/google/android/ump/ConsentInformation$ConsentStatus;

    const-string v1, "REQUIRED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/google/android/ump/ConsentInformation$ConsentStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/google/android/ump/ConsentInformation$ConsentStatus;->REQUIRED:Lcom/google/android/ump/ConsentInformation$ConsentStatus;

    new-instance v0, Lcom/google/android/ump/ConsentInformation$ConsentStatus;

    const-string v1, "OBTAINED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/google/android/ump/ConsentInformation$ConsentStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/google/android/ump/ConsentInformation$ConsentStatus;->OBTAINED:Lcom/google/android/ump/ConsentInformation$ConsentStatus;

    .line 16
    invoke-static {}, Lcom/google/android/ump/ConsentInformation$ConsentStatus;->$values()[Lcom/google/android/ump/ConsentInformation$ConsentStatus;

    move-result-object v0

    sput-object v0, Lcom/google/android/ump/ConsentInformation$ConsentStatus;->$VALUES:[Lcom/google/android/ump/ConsentInformation$ConsentStatus;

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

    .line 16
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/android/ump/ConsentInformation$ConsentStatus;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 16
    const-class v0, Lcom/google/android/ump/ConsentInformation$ConsentStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/google/android/ump/ConsentInformation$ConsentStatus;

    return-object p0
.end method

.method public static values()[Lcom/google/android/ump/ConsentInformation$ConsentStatus;
    .locals 1

    .line 16
    sget-object v0, Lcom/google/android/ump/ConsentInformation$ConsentStatus;->$VALUES:[Lcom/google/android/ump/ConsentInformation$ConsentStatus;

    invoke-virtual {v0}, [Lcom/google/android/ump/ConsentInformation$ConsentStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/ump/ConsentInformation$ConsentStatus;

    return-object v0
.end method
