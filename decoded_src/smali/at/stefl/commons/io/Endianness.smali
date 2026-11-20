.class public abstract enum Lat/stefl/commons/io/Endianness;
.super Ljava/lang/Enum;
.source "Endianness.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lat/stefl/commons/io/Endianness;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lat/stefl/commons/io/Endianness;

.field public static final enum BIG:Lat/stefl/commons/io/Endianness;

.field public static final enum LITTLE:Lat/stefl/commons/io/Endianness;

.field public static final MAX_UNIT_SIZE:I = 0x8


# instance fields
.field private final byteOrder:Ljava/nio/ByteOrder;


# direct methods
.method private static synthetic $values()[Lat/stefl/commons/io/Endianness;
    .locals 2

    .line 8
    sget-object v0, Lat/stefl/commons/io/Endianness;->LITTLE:Lat/stefl/commons/io/Endianness;

    sget-object v1, Lat/stefl/commons/io/Endianness;->BIG:Lat/stefl/commons/io/Endianness;

    filled-new-array {v0, v1}, [Lat/stefl/commons/io/Endianness;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 10
    new-instance v0, Lat/stefl/commons/io/Endianness$1;

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    const-string v2, "LITTLE"

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v0, v2, v3, v1, v4}, Lat/stefl/commons/io/Endianness$1;-><init>(Ljava/lang/String;ILjava/nio/ByteOrder;Lat/stefl/commons/io/Endianness-IA;)V

    sput-object v0, Lat/stefl/commons/io/Endianness;->LITTLE:Lat/stefl/commons/io/Endianness;

    .line 148
    new-instance v0, Lat/stefl/commons/io/Endianness$2;

    const/4 v1, 0x1

    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    const-string v3, "BIG"

    invoke-direct {v0, v3, v1, v2, v4}, Lat/stefl/commons/io/Endianness$2;-><init>(Ljava/lang/String;ILjava/nio/ByteOrder;Lat/stefl/commons/io/Endianness-IA;)V

    sput-object v0, Lat/stefl/commons/io/Endianness;->BIG:Lat/stefl/commons/io/Endianness;

    .line 8
    invoke-static {}, Lat/stefl/commons/io/Endianness;->$values()[Lat/stefl/commons/io/Endianness;

    move-result-object v0

    sput-object v0, Lat/stefl/commons/io/Endianness;->$VALUES:[Lat/stefl/commons/io/Endianness;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/nio/ByteOrder;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/ByteOrder;",
            ")V"
        }
    .end annotation

    .line 351
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 352
    iput-object p3, p0, Lat/stefl/commons/io/Endianness;->byteOrder:Ljava/nio/ByteOrder;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILjava/nio/ByteOrder;Lat/stefl/commons/io/Endianness-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lat/stefl/commons/io/Endianness;-><init>(Ljava/lang/String;ILjava/nio/ByteOrder;)V

    return-void
.end method

.method public static getByByteOrder(Ljava/nio/ByteOrder;)Lat/stefl/commons/io/Endianness;
    .locals 1

    .line 336
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne p0, v0, :cond_0

    .line 337
    sget-object p0, Lat/stefl/commons/io/Endianness;->LITTLE:Lat/stefl/commons/io/Endianness;

    return-object p0

    .line 338
    :cond_0
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    if-ne p0, v0, :cond_1

    .line 339
    sget-object p0, Lat/stefl/commons/io/Endianness;->BIG:Lat/stefl/commons/io/Endianness;

    return-object p0

    .line 341
    :cond_1
    new-instance p0, Lat/stefl/commons/util/InaccessibleSectionException;

    invoke-direct {p0}, Lat/stefl/commons/util/InaccessibleSectionException;-><init>()V

    throw p0
.end method

.method public static getMaxUnitBuffer()[B
    .locals 1

    const/16 v0, 0x8

    .line 290
    new-array v0, v0, [B

    return-object v0
.end method

.method public static getNative()Lat/stefl/commons/io/Endianness;
    .locals 1

    .line 346
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-static {v0}, Lat/stefl/commons/io/Endianness;->getByByteOrder(Ljava/nio/ByteOrder;)Lat/stefl/commons/io/Endianness;

    move-result-object v0

    return-object v0
.end method

.method public static swap(I)I
    .locals 2

    and-int/lit16 v0, p0, 0xff

    shl-int/lit8 v0, v0, 0x18

    const v1, 0xff00

    and-int/2addr v1, p0

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/high16 v1, 0xff0000

    and-int/2addr v1, p0

    ushr-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/high16 v1, -0x1000000

    and-int/2addr p0, v1

    ushr-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method public static swap(J)J
    .locals 8

    const-wide/16 v0, 0xff

    and-long/2addr v0, p0

    const/16 v2, 0x38

    shl-long/2addr v0, v2

    const-wide/32 v3, 0xff00

    and-long/2addr v3, p0

    const/16 v5, 0x28

    shl-long/2addr v3, v5

    or-long/2addr v0, v3

    const-wide/32 v3, 0xff0000

    and-long/2addr v3, p0

    const/16 v6, 0x18

    shl-long/2addr v3, v6

    or-long/2addr v0, v3

    const-wide v3, 0xff000000L

    and-long/2addr v3, p0

    const/16 v7, 0x8

    shl-long/2addr v3, v7

    or-long/2addr v0, v3

    const-wide v3, 0xff00000000L

    and-long/2addr v3, p0

    ushr-long/2addr v3, v7

    or-long/2addr v0, v3

    const-wide v3, 0xff0000000000L

    and-long/2addr v3, p0

    ushr-long/2addr v3, v6

    or-long/2addr v0, v3

    const-wide/high16 v3, 0xff000000000000L

    and-long/2addr v3, p0

    ushr-long/2addr v3, v5

    or-long/2addr v0, v3

    const-wide/high16 v3, -0x100000000000000L

    and-long/2addr p0, v3

    ushr-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method public static swap(S)S
    .locals 2

    and-int/lit16 v0, p0, 0xff

    shl-int/lit8 v0, v0, 0x8

    const v1, 0xff00

    and-int/2addr p0, v1

    shr-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    int-to-short p0, p0

    return p0
.end method

.method public static swap(I[B)V
    .locals 2

    const/4 v0, 0x0

    .line 320
    array-length v1, p1

    invoke-static {p0, p1, v0, v1}, Lat/stefl/commons/io/Endianness;->swap(I[BII)V

    return-void
.end method

.method public static swap(I[BII)V
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_1

    .line 325
    :cond_0
    rem-int v0, p3, p0

    if-nez v0, :cond_2

    add-int/2addr p3, p2

    :goto_0
    if-ge p2, p3, :cond_1

    .line 331
    invoke-static {p1, p2, p0}, Lat/stefl/commons/io/Endianness;->swap([BII)V

    add-int/2addr p2, p0

    goto :goto_0

    :cond_1
    :goto_1
    return-void

    .line 325
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "unti out of bounds"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static swap([B)V
    .locals 2

    const/4 v0, 0x0

    .line 310
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/io/Endianness;->swap([BII)V

    return-void
.end method

.method public static swap([BII)V
    .locals 0

    add-int/2addr p2, p1

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 315
    invoke-static {p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->swap([BII)V

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lat/stefl/commons/io/Endianness;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 8
    const-class v0, Lat/stefl/commons/io/Endianness;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lat/stefl/commons/io/Endianness;

    return-object p0
.end method

.method public static values()[Lat/stefl/commons/io/Endianness;
    .locals 1

    .line 8
    sget-object v0, Lat/stefl/commons/io/Endianness;->$VALUES:[Lat/stefl/commons/io/Endianness;

    invoke-virtual {v0}, [Lat/stefl/commons/io/Endianness;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lat/stefl/commons/io/Endianness;

    return-object v0
.end method


# virtual methods
.method public abstract getAsChar(BB)C
.end method

.method public abstract getAsChar([B)C
.end method

.method public abstract getAsChar([BI)C
.end method

.method public abstract getAsInt(BBBB)I
.end method

.method public abstract getAsInt([B)I
.end method

.method public abstract getAsInt([BI)I
.end method

.method public abstract getAsLong(BBBBBBBB)J
.end method

.method public abstract getAsLong([B)J
.end method

.method public abstract getAsLong([BI)J
.end method

.method public abstract getAsShort(BB)S
.end method

.method public abstract getAsShort([B)S
.end method

.method public abstract getAsShort([BI)S
.end method

.method public getByteOrder()Ljava/nio/ByteOrder;
    .locals 1

    .line 356
    iget-object v0, p0, Lat/stefl/commons/io/Endianness;->byteOrder:Ljava/nio/ByteOrder;

    return-object v0
.end method

.method public abstract getBytes(C[B)V
.end method

.method public abstract getBytes(C[BI)V
.end method

.method public abstract getBytes(I[B)V
.end method

.method public abstract getBytes(I[BI)V
.end method

.method public abstract getBytes(J[B)V
.end method

.method public abstract getBytes(J[BI)V
.end method

.method public abstract getBytes(S[B)V
.end method

.method public abstract getBytes(S[BI)V
.end method

.method public getBytes(C)[B
    .locals 1

    const/4 v0, 0x2

    .line 385
    new-array v0, v0, [B

    .line 386
    invoke-virtual {p0, p1, v0}, Lat/stefl/commons/io/Endianness;->getBytes(C[B)V

    return-object v0
.end method

.method public getBytes(I)[B
    .locals 1

    const/4 v0, 0x4

    .line 405
    new-array v0, v0, [B

    .line 406
    invoke-virtual {p0, p1, v0}, Lat/stefl/commons/io/Endianness;->getBytes(I[B)V

    return-object v0
.end method

.method public getBytes(J)[B
    .locals 1

    const/16 v0, 0x8

    .line 415
    new-array v0, v0, [B

    .line 416
    invoke-virtual {p0, p1, p2, v0}, Lat/stefl/commons/io/Endianness;->getBytes(J[B)V

    return-object v0
.end method

.method public getBytes(S)[B
    .locals 1

    const/4 v0, 0x2

    .line 395
    new-array v0, v0, [B

    .line 396
    invoke-virtual {p0, p1, v0}, Lat/stefl/commons/io/Endianness;->getBytes(S[B)V

    return-object v0
.end method
