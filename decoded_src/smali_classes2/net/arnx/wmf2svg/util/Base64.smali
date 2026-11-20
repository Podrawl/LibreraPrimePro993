.class public Lnet/arnx/wmf2svg/util/Base64;
.super Ljava/lang/Object;
.source "Base64.java"


# static fields
.field private static final ENCODE_DATA:[C


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x40

    .line 22
    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lnet/arnx/wmf2svg/util/Base64;->ENCODE_DATA:[C

    return-void

    :array_0
    .array-data 2
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
        0x47s
        0x48s
        0x49s
        0x4as
        0x4bs
        0x4cs
        0x4ds
        0x4es
        0x4fs
        0x50s
        0x51s
        0x52s
        0x53s
        0x54s
        0x55s
        0x56s
        0x57s
        0x58s
        0x59s
        0x5as
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
        0x67s
        0x68s
        0x69s
        0x6as
        0x6bs
        0x6cs
        0x6ds
        0x6es
        0x6fs
        0x70s
        0x71s
        0x72s
        0x73s
        0x74s
        0x75s
        0x76s
        0x77s
        0x78s
        0x79s
        0x7as
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x2bs
        0x2fs
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static encode([B)Ljava/lang/String;
    .locals 10

    .line 36
    array-length v0, p0

    rem-int/lit8 v0, v0, 0x3

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 37
    array-length v0, p0

    div-int/lit8 v0, v0, 0x3

    mul-int/lit8 v0, v0, 0x4

    new-array v0, v0, [C

    goto :goto_0

    .line 39
    :cond_0
    array-length v0, p0

    div-int/lit8 v0, v0, 0x3

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x4

    new-array v0, v0, [C

    :goto_0
    const/4 v2, 0x0

    move v3, v2

    .line 43
    :goto_1
    array-length v4, p0

    if-ge v2, v4, :cond_6

    .line 44
    rem-int/lit8 v4, v2, 0x3

    const/16 v5, 0x3d

    const/4 v6, 0x2

    if-eqz v4, :cond_3

    if-eq v4, v1, :cond_2

    if-eq v4, v6, :cond_1

    goto :goto_2

    .line 64
    :cond_1
    aget-byte v4, p0, v2

    and-int/lit16 v5, v4, 0xc0

    shr-int/lit8 v5, v5, 0x6

    add-int/2addr v3, v5

    .line 65
    div-int/lit8 v5, v2, 0x3

    mul-int/lit8 v5, v5, 0x4

    add-int/lit8 v6, v5, 0x2

    sget-object v7, Lnet/arnx/wmf2svg/util/Base64;->ENCODE_DATA:[C

    aget-char v8, v7, v3

    aput-char v8, v0, v6

    add-int/lit8 v5, v5, 0x3

    and-int/lit8 v4, v4, 0x3f

    .line 66
    aget-char v4, v7, v4

    aput-char v4, v0, v5

    goto :goto_2

    .line 55
    :cond_2
    aget-byte v4, p0, v2

    and-int/lit16 v7, v4, 0xf0

    shr-int/lit8 v7, v7, 0x4

    add-int/2addr v3, v7

    .line 56
    div-int/lit8 v7, v2, 0x3

    mul-int/lit8 v7, v7, 0x4

    add-int/lit8 v8, v7, 0x1

    sget-object v9, Lnet/arnx/wmf2svg/util/Base64;->ENCODE_DATA:[C

    aget-char v3, v9, v3

    aput-char v3, v0, v8

    and-int/lit8 v3, v4, 0xf

    shl-int/2addr v3, v6

    add-int/lit8 v4, v2, 0x1

    .line 58
    array-length v6, p0

    if-ne v4, v6, :cond_5

    add-int/lit8 v4, v7, 0x2

    .line 59
    aget-char v6, v9, v3

    aput-char v6, v0, v4

    add-int/lit8 v7, v7, 0x3

    .line 60
    aput-char v5, v0, v7

    goto :goto_2

    .line 46
    :cond_3
    div-int/lit8 v3, v2, 0x3

    mul-int/lit8 v3, v3, 0x4

    sget-object v4, Lnet/arnx/wmf2svg/util/Base64;->ENCODE_DATA:[C

    aget-byte v7, p0, v2

    and-int/lit16 v8, v7, 0xfc

    shr-int/lit8 v6, v8, 0x2

    aget-char v6, v4, v6

    aput-char v6, v0, v3

    and-int/lit8 v6, v7, 0x3

    shl-int/lit8 v6, v6, 0x4

    add-int/lit8 v7, v2, 0x1

    .line 48
    array-length v8, p0

    if-ne v7, v8, :cond_4

    add-int/lit8 v7, v3, 0x1

    .line 49
    aget-char v4, v4, v6

    aput-char v4, v0, v7

    add-int/lit8 v4, v3, 0x2

    .line 50
    aput-char v5, v0, v4

    add-int/lit8 v3, v3, 0x3

    .line 51
    aput-char v5, v0, v3

    :cond_4
    move v3, v6

    :cond_5
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 71
    :cond_6
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method
