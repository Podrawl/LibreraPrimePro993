.class public Lcom/github/junrar/crc/RarCRC;
.super Ljava/lang/Object;
.source "RarCRC.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkOldCrc(S[BI)S
    .locals 2

    .line 53
    array-length v0, p1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    .line 55
    aget-byte v1, p1, v0

    and-int/lit16 v1, v1, 0xff

    int-to-short v1, v1

    add-int/2addr p0, v1

    int-to-short p0, p0

    int-to-short p0, p0

    shl-int/lit8 v1, p0, 0x1

    ushr-int/lit8 p0, p0, 0xf

    or-int/2addr p0, v1

    int-to-short p0, p0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return p0
.end method
