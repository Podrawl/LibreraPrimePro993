.class public final Lnet/arnx/wmf2svg/gdi/GdiUtils;
.super Ljava/lang/Object;
.source "GdiUtils.java"


# static fields
.field private static FBA_CHINESEBIG5_CHARSET:[[I

.field private static FBA_GB2312_CHARSET:[[I

.field private static FBA_HANGUL_CHARSET:[[I

.field private static FBA_JOHAB_CHARSET:[[I

.field private static FBA_SHIFT_JIS:[[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x81

    const/16 v1, 0x9f

    .line 112
    filled-new-array {v0, v1}, [I

    move-result-object v0

    const/16 v1, 0xe0

    const/16 v2, 0xfc

    filled-new-array {v1, v2}, [I

    move-result-object v1

    filled-new-array {v0, v1}, [[I

    move-result-object v0

    sput-object v0, Lnet/arnx/wmf2svg/gdi/GdiUtils;->FBA_SHIFT_JIS:[[I

    const/16 v0, 0x80

    const/16 v1, 0xff

    .line 113
    filled-new-array {v0, v1}, [I

    move-result-object v2

    filled-new-array {v2}, [[I

    move-result-object v2

    sput-object v2, Lnet/arnx/wmf2svg/gdi/GdiUtils;->FBA_HANGUL_CHARSET:[[I

    .line 114
    filled-new-array {v0, v1}, [I

    move-result-object v2

    filled-new-array {v2}, [[I

    move-result-object v2

    sput-object v2, Lnet/arnx/wmf2svg/gdi/GdiUtils;->FBA_JOHAB_CHARSET:[[I

    .line 115
    filled-new-array {v0, v1}, [I

    move-result-object v0

    filled-new-array {v0}, [[I

    move-result-object v0

    sput-object v0, Lnet/arnx/wmf2svg/gdi/GdiUtils;->FBA_GB2312_CHARSET:[[I

    const/16 v0, 0xa1

    const/16 v1, 0xfe

    .line 116
    filled-new-array {v0, v1}, [I

    move-result-object v0

    filled-new-array {v0}, [[I

    move-result-object v0

    sput-object v0, Lnet/arnx/wmf2svg/gdi/GdiUtils;->FBA_CHINESEBIG5_CHARSET:[[I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convertString([BI)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    .line 10
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    aget-byte v2, p0, v1

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 15
    :cond_0
    :try_start_0
    new-instance v2, Ljava/lang/String;

    invoke-static {p1}, Lnet/arnx/wmf2svg/gdi/GdiUtils;->getCharset(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p0, v0, v1, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 18
    :catch_0
    :try_start_1
    new-instance p1, Ljava/lang/String;

    const-string v2, "US-ASCII"

    invoke-direct {p1, p0, v0, v1, v2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_1

    return-object p1

    :catch_1
    move-exception p0

    .line 20
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static fixTextDx(I[B[I)[I
    .locals 8

    if-eqz p2, :cond_6

    .line 136
    array-length v0, p2

    if-nez v0, :cond_0

    goto :goto_4

    .line 140
    :cond_0
    invoke-static {p0}, Lnet/arnx/wmf2svg/gdi/GdiUtils;->getFirstByteArea(I)[[I

    move-result-object p0

    if-nez p0, :cond_1

    return-object p2

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    .line 148
    :goto_0
    array-length v4, p1

    if-ge v1, v4, :cond_5

    array-length v4, p2

    if-ge v1, v4, :cond_5

    .line 149
    aget-byte v4, p1, v1

    and-int/lit16 v4, v4, 0xff

    if-eqz v3, :cond_2

    add-int/lit8 v3, v2, -0x1

    .line 152
    aget v4, p2, v3

    aget v5, p2, v1

    add-int/2addr v4, v5

    aput v4, p2, v3

    move v3, v0

    goto :goto_3

    :cond_2
    move v5, v0

    .line 157
    :goto_1
    array-length v6, p0

    if-ge v5, v6, :cond_4

    .line 158
    aget-object v6, p0, v5

    aget v7, v6, v0

    if-gt v7, v4, :cond_3

    const/4 v7, 0x1

    aget v6, v6, v7

    if-gt v4, v6, :cond_3

    move v3, v7

    goto :goto_2

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    add-int/lit8 v4, v2, 0x1

    .line 164
    aget v5, p2, v1

    aput v5, p2, v2

    move v2, v4

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 167
    :cond_5
    new-array p0, v2, [I

    .line 168
    invoke-static {p2, v0, p0, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0

    :cond_6
    :goto_4
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getCharset(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_9

    const/16 v0, 0x4d

    if-eq p0, v0, :cond_8

    const/16 v0, 0x86

    if-eq p0, v0, :cond_7

    const/16 v0, 0x88

    if-eq p0, v0, :cond_6

    const/16 v0, 0xba

    if-eq p0, v0, :cond_5

    const/16 v0, 0xcc

    if-eq p0, v0, :cond_4

    const/16 v0, 0xde

    if-eq p0, v0, :cond_3

    const/16 v0, 0xee

    if-eq p0, v0, :cond_2

    const/16 v0, 0xb1

    if-eq p0, v0, :cond_1

    const/16 v0, 0xb2

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    .line 65
    const-string p0, "Cp1252"

    return-object p0

    .line 49
    :pswitch_0
    const-string p0, "Cp1258"

    return-object p0

    .line 47
    :pswitch_1
    const-string p0, "Cp1254"

    return-object p0

    .line 45
    :pswitch_2
    const-string p0, "Cp1253"

    return-object p0

    .line 39
    :pswitch_3
    const-string p0, "Johab"

    return-object p0

    .line 37
    :pswitch_4
    const-string p0, "MS949"

    return-object p0

    .line 35
    :pswitch_5
    const-string p0, "MS932"

    return-object p0

    .line 53
    :cond_0
    const-string p0, "Cp1256"

    return-object p0

    .line 51
    :cond_1
    const-string p0, "Cp1255"

    return-object p0

    .line 61
    :cond_2
    const-string p0, "Cp1250"

    return-object p0

    .line 59
    :cond_3
    const-string p0, "MS874"

    return-object p0

    .line 57
    :cond_4
    const-string p0, "Cp1251"

    return-object p0

    .line 55
    :cond_5
    const-string p0, "Cp1257"

    return-object p0

    .line 43
    :cond_6
    const-string p0, "MS950"

    return-object p0

    .line 41
    :cond_7
    const-string p0, "MS936"

    return-object p0

    .line 33
    :cond_8
    const-string p0, "MacRoman"

    return-object p0

    .line 31
    :cond_9
    const-string p0, "ISO-8859-1"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x80
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xa1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getFirstByteArea(I)[[I
    .locals 1

    const/16 v0, 0x86

    if-eq p0, v0, :cond_1

    const/16 v0, 0x88

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    .line 125
    :pswitch_0
    sget-object p0, Lnet/arnx/wmf2svg/gdi/GdiUtils;->FBA_JOHAB_CHARSET:[[I

    return-object p0

    .line 123
    :pswitch_1
    sget-object p0, Lnet/arnx/wmf2svg/gdi/GdiUtils;->FBA_HANGUL_CHARSET:[[I

    return-object p0

    .line 121
    :pswitch_2
    sget-object p0, Lnet/arnx/wmf2svg/gdi/GdiUtils;->FBA_SHIFT_JIS:[[I

    return-object p0

    .line 129
    :cond_0
    sget-object p0, Lnet/arnx/wmf2svg/gdi/GdiUtils;->FBA_CHINESEBIG5_CHARSET:[[I

    return-object p0

    .line 127
    :cond_1
    sget-object p0, Lnet/arnx/wmf2svg/gdi/GdiUtils;->FBA_GB2312_CHARSET:[[I

    return-object p0

    :pswitch_data_0
    .packed-switch 0x80
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getLanguage(I)Ljava/lang/String;
    .locals 2

    .line 70
    const-string v0, "en"

    if-eqz p0, :cond_7

    const/4 v1, 0x2

    if-eq p0, v1, :cond_7

    const/16 v1, 0x4d

    if-eq p0, v1, :cond_7

    const/16 v0, 0x86

    if-eq p0, v0, :cond_6

    const/16 v0, 0x88

    if-eq p0, v0, :cond_5

    const/16 v0, 0xba

    if-eq p0, v0, :cond_4

    const/16 v0, 0xcc

    if-eq p0, v0, :cond_3

    const/16 v0, 0xde

    if-eq p0, v0, :cond_2

    const/16 v0, 0xb1

    if-eq p0, v0, :cond_1

    const/16 v0, 0xb2

    if-eq p0, v0, :cond_0

    const-string v0, "ko"

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    const/4 p0, 0x0

    return-object p0

    .line 92
    :pswitch_0
    const-string p0, "vi"

    return-object p0

    .line 90
    :pswitch_1
    const-string p0, "tr"

    return-object p0

    .line 88
    :pswitch_2
    const-string p0, "el"

    return-object p0

    :pswitch_3
    return-object v0

    .line 78
    :pswitch_4
    const-string p0, "ja"

    return-object p0

    .line 96
    :cond_0
    const-string p0, "ar"

    return-object p0

    .line 94
    :cond_1
    const-string p0, "iw"

    return-object p0

    .line 102
    :cond_2
    const-string p0, "th"

    return-object p0

    .line 100
    :cond_3
    const-string p0, "ru"

    return-object p0

    .line 98
    :cond_4
    const-string p0, "bat"

    return-object p0

    .line 86
    :cond_5
    const-string p0, "zh-TW"

    return-object p0

    .line 84
    :cond_6
    const-string p0, "zh-CN"

    return-object p0

    :cond_7
    return-object v0

    :pswitch_data_0
    .packed-switch 0x80
        :pswitch_4
        :pswitch_3
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xa1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
