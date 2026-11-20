.class public Lat/stefl/svm/enumeration/SVMConstants;
.super Ljava/lang/Object;
.source "SVMConstants.java"


# static fields
.field public static final ENDIANNESS:Lat/stefl/commons/io/Endianness;

.field public static final MAGIC_NUMBER:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x6

    .line 7
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lat/stefl/svm/enumeration/SVMConstants;->MAGIC_NUMBER:[B

    .line 9
    sget-object v0, Lat/stefl/commons/io/Endianness;->LITTLE:Lat/stefl/commons/io/Endianness;

    sput-object v0, Lat/stefl/svm/enumeration/SVMConstants;->ENDIANNESS:Lat/stefl/commons/io/Endianness;

    return-void

    nop

    :array_0
    .array-data 1
        0x56t
        0x43t
        0x4ct
        0x4dt
        0x54t
        0x46t
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
