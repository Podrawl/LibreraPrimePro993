.class public Lorg/emdev/common/android/AndroidVersion;
.super Ljava/lang/Object;
.source "AndroidVersion.java"


# static fields
.field public static final VERSION:I

.field public static final is1x:Z

.field public static final is2x:Z

.field public static final is3x:Z

.field public static final is40x:Z

.field public static final is41x:Z

.field public static final is4x:Z

.field public static final lessThan3x:Z

.field public static final lessThan4x:Z


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 7
    invoke-static {}, Lorg/emdev/common/android/AndroidVersion;->getVersion()I

    move-result v0

    sput v0, Lorg/emdev/common/android/AndroidVersion;->VERSION:I

    const/4 v1, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-gt v0, v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    .line 9
    :goto_0
    sput-boolean v1, Lorg/emdev/common/android/AndroidVersion;->is1x:Z

    const/4 v1, 0x5

    const/16 v4, 0xa

    if-gt v1, v0, :cond_1

    if-gt v0, v4, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v3

    .line 11
    :goto_1
    sput-boolean v1, Lorg/emdev/common/android/AndroidVersion;->is2x:Z

    if-gt v0, v4, :cond_2

    move v1, v2

    goto :goto_2

    :cond_2
    move v1, v3

    .line 13
    :goto_2
    sput-boolean v1, Lorg/emdev/common/android/AndroidVersion;->lessThan3x:Z

    const/16 v1, 0xb

    const/16 v4, 0xd

    if-gt v1, v0, :cond_3

    if-gt v0, v4, :cond_3

    move v1, v2

    goto :goto_3

    :cond_3
    move v1, v3

    .line 15
    :goto_3
    sput-boolean v1, Lorg/emdev/common/android/AndroidVersion;->is3x:Z

    if-gt v0, v4, :cond_4

    move v1, v2

    goto :goto_4

    :cond_4
    move v1, v3

    .line 17
    :goto_4
    sput-boolean v1, Lorg/emdev/common/android/AndroidVersion;->lessThan4x:Z

    const/16 v1, 0xe

    if-gt v1, v0, :cond_5

    move v4, v2

    goto :goto_5

    :cond_5
    move v4, v3

    .line 19
    :goto_5
    sput-boolean v4, Lorg/emdev/common/android/AndroidVersion;->is4x:Z

    if-gt v1, v0, :cond_6

    const/16 v1, 0xf

    if-gt v0, v1, :cond_6

    move v1, v2

    goto :goto_6

    :cond_6
    move v1, v3

    .line 21
    :goto_6
    sput-boolean v1, Lorg/emdev/common/android/AndroidVersion;->is40x:Z

    const/16 v1, 0x10

    if-gt v1, v0, :cond_7

    goto :goto_7

    :cond_7
    move v2, v3

    .line 23
    :goto_7
    sput-boolean v2, Lorg/emdev/common/android/AndroidVersion;->is41x:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getVersion()I
    .locals 1

    .line 26
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    return v0
.end method
