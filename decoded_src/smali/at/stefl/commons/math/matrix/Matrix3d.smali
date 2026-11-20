.class public Lat/stefl/commons/math/matrix/Matrix3d;
.super Ljava/lang/Object;
.source "Matrix3d.java"


# static fields
.field public static final IDENTITY:Lat/stefl/commons/math/matrix/Matrix3d;


# instance fields
.field private m00:D

.field private m01:D

.field private m02:D

.field private m10:D

.field private m11:D

.field private m12:D

.field private m20:D

.field private m21:D

.field private m22:D


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 9
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix3d;

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>(D)V

    sput-object v0, Lat/stefl/commons/math/matrix/Matrix3d;->IDENTITY:Lat/stefl/commons/math/matrix/Matrix3d;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(D)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 19
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 20
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-void
.end method

.method public constructor <init>(DD)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 25
    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    return-void
.end method

.method public constructor <init>(DDD)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 30
    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 31
    iput-wide p5, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    return-void
.end method

.method public constructor <init>(DDDD)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 36
    iput-wide p7, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 37
    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 38
    iput-wide p5, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    return-void
.end method

.method public constructor <init>(DDDDD)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 43
    iput-wide p7, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 44
    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 45
    iput-wide p9, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 46
    iput-wide p5, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    return-void
.end method

.method public constructor <init>(DDDDDD)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 52
    iput-wide p7, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 53
    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 54
    iput-wide p9, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 55
    iput-wide p5, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 56
    iput-wide p11, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    return-void
.end method

.method public constructor <init>(DDDDDDD)V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 62
    iput-wide p7, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 63
    iput-wide p13, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 64
    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 65
    iput-wide p9, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 66
    iput-wide p5, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 67
    iput-wide p11, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    return-void
.end method

.method public constructor <init>(DDDDDDDD)V
    .locals 0

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 73
    iput-wide p7, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 74
    iput-wide p13, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 75
    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 76
    iput-wide p9, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    move-wide p1, p15

    .line 77
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    .line 78
    iput-wide p5, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 79
    iput-wide p11, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    return-void
.end method

.method public constructor <init>(DDDDDDDDD)V
    .locals 0

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 85
    iput-wide p7, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 86
    iput-wide p13, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 87
    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 88
    iput-wide p9, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    move-wide p1, p15

    .line 89
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    .line 90
    iput-wide p5, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 91
    iput-wide p11, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    move-wide/from16 p1, p17

    .line 92
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-void
.end method

.method public constructor <init>(DDDDDDLat/stefl/commons/math/vector/Vector3d;)V
    .locals 0

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 195
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 196
    iput-wide p7, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 197
    invoke-virtual {p13}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 198
    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 199
    iput-wide p9, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 200
    invoke-virtual {p13}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    .line 201
    iput-wide p5, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 202
    iput-wide p11, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    .line 203
    invoke-virtual {p13}, Lat/stefl/commons/math/vector/Vector3d;->getZ()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-void
.end method

.method public constructor <init>(DDDLat/stefl/commons/math/vector/Vector3d;DDD)V
    .locals 0

    .line 181
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 182
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 183
    invoke-virtual {p7}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 184
    iput-wide p8, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 185
    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 186
    invoke-virtual {p7}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 187
    iput-wide p10, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    .line 188
    iput-wide p5, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 189
    invoke-virtual {p7}, Lat/stefl/commons/math/vector/Vector3d;->getZ()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    .line 190
    iput-wide p12, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-void
.end method

.method public constructor <init>(DDDLat/stefl/commons/math/vector/Vector3d;Lat/stefl/commons/math/vector/Vector3d;)V
    .locals 0

    .line 233
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 234
    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 235
    invoke-virtual {p7}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 236
    invoke-virtual {p8}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 237
    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 238
    invoke-virtual {p7}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 239
    invoke-virtual {p8}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    .line 240
    iput-wide p5, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 241
    invoke-virtual {p7}, Lat/stefl/commons/math/vector/Vector3d;->getZ()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    .line 242
    invoke-virtual {p8}, Lat/stefl/commons/math/vector/Vector3d;->getZ()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/matrix/Matrix2d;)V
    .locals 2

    .line 257
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 258
    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix2d;->getM00()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 259
    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix2d;->getM01()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 260
    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix2d;->getM10()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 261
    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix2d;->getM11()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 262
    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector3d;DDDDDD)V
    .locals 2

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 169
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 170
    iput-wide p2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 171
    iput-wide p8, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 172
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide p2

    iput-wide p2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 173
    iput-wide p4, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 174
    iput-wide p10, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    .line 175
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getZ()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 176
    iput-wide p6, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    .line 177
    iput-wide p12, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector3d;DDDLat/stefl/commons/math/vector/Vector3d;)V
    .locals 2

    .line 220
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 221
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 222
    iput-wide p2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 223
    invoke-virtual {p8}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide p2

    iput-wide p2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 224
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide p2

    iput-wide p2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 225
    iput-wide p4, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 226
    invoke-virtual {p8}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide p2

    iput-wide p2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    .line 227
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getZ()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 228
    iput-wide p6, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    .line 229
    invoke-virtual {p8}, Lat/stefl/commons/math/vector/Vector3d;->getZ()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector3d;Lat/stefl/commons/math/vector/Vector3d;DDD)V
    .locals 2

    .line 207
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 208
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 209
    invoke-virtual {p2}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 210
    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 211
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide p3

    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 212
    invoke-virtual {p2}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide p3

    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 213
    iput-wide p5, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    .line 214
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getZ()D

    move-result-wide p3

    iput-wide p3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 215
    invoke-virtual {p2}, Lat/stefl/commons/math/vector/Vector3d;->getZ()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    .line 216
    iput-wide p7, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector3d;Lat/stefl/commons/math/vector/Vector3d;Lat/stefl/commons/math/vector/Vector3d;)V
    .locals 2

    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 247
    invoke-virtual {p2}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 248
    invoke-virtual {p3}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 249
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 250
    invoke-virtual {p2}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 251
    invoke-virtual {p3}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    .line 252
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getZ()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 253
    invoke-virtual {p2}, Lat/stefl/commons/math/vector/Vector3d;->getZ()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    .line 254
    invoke-virtual {p3}, Lat/stefl/commons/math/vector/Vector3d;->getZ()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-void
.end method

.method public varargs constructor <init>([D)V
    .locals 10

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    array-length v0, p1

    const/4 v1, 0x7

    const/4 v2, 0x6

    const/4 v3, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    packed-switch v0, :pswitch_data_0

    .line 154
    aget-wide v8, p1, v8

    iput-wide v8, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 155
    aget-wide v8, p1, v5

    iput-wide v8, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 156
    aget-wide v8, p1, v2

    iput-wide v8, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 157
    aget-wide v7, p1, v7

    iput-wide v7, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 158
    aget-wide v4, p1, v4

    iput-wide v4, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 159
    aget-wide v0, p1, v1

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    .line 160
    aget-wide v0, p1, v6

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 161
    aget-wide v0, p1, v3

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    const/16 v0, 0x8

    .line 162
    aget-wide v0, p1, v0

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-void

    .line 144
    :pswitch_0
    aget-wide v8, p1, v8

    iput-wide v8, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 145
    aget-wide v8, p1, v5

    iput-wide v8, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 146
    aget-wide v8, p1, v2

    iput-wide v8, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 147
    aget-wide v7, p1, v7

    iput-wide v7, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 148
    aget-wide v4, p1, v4

    iput-wide v4, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 149
    aget-wide v0, p1, v1

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    .line 150
    aget-wide v0, p1, v6

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 151
    aget-wide v0, p1, v3

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    return-void

    .line 135
    :pswitch_1
    aget-wide v0, p1, v8

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 136
    aget-wide v0, p1, v5

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 137
    aget-wide v0, p1, v2

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 138
    aget-wide v0, p1, v7

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 139
    aget-wide v0, p1, v4

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 140
    aget-wide v0, p1, v6

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 141
    aget-wide v0, p1, v3

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    return-void

    .line 127
    :pswitch_2
    aget-wide v0, p1, v8

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 128
    aget-wide v0, p1, v5

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 129
    aget-wide v0, p1, v7

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 130
    aget-wide v0, p1, v4

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 131
    aget-wide v0, p1, v6

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 132
    aget-wide v0, p1, v3

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    return-void

    .line 120
    :pswitch_3
    aget-wide v0, p1, v8

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 121
    aget-wide v0, p1, v5

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 122
    aget-wide v0, p1, v7

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 123
    aget-wide v0, p1, v4

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 124
    aget-wide v0, p1, v6

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    return-void

    .line 114
    :pswitch_4
    aget-wide v0, p1, v8

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 115
    aget-wide v0, p1, v5

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 116
    aget-wide v0, p1, v7

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 117
    aget-wide v0, p1, v6

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    return-void

    .line 109
    :pswitch_5
    aget-wide v0, p1, v8

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 110
    aget-wide v0, p1, v7

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 111
    aget-wide v0, p1, v6

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    return-void

    .line 105
    :pswitch_6
    aget-wide v0, p1, v8

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 106
    aget-wide v0, p1, v7

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    return-void

    .line 100
    :pswitch_7
    aget-wide v0, p1, v8

    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 101
    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 102
    iput-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    :pswitch_8
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public add(D)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 3

    .line 417
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix3d;

    invoke-direct {v0}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>()V

    .line 419
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 420
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 421
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 422
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 423
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 424
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    .line 425
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 426
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    .line 427
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-object v0
.end method

.method public add(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 5

    .line 433
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix3d;

    invoke-direct {v0}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>()V

    .line 435
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 436
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 437
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 438
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 439
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 440
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    .line 441
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 442
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    .line 443
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-object v0
.end method

.method public determinant()D
    .locals 23

    move-object/from16 v0, p0

    .line 403
    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v3, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    mul-double v5, v1, v3

    iget-wide v7, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    mul-double/2addr v5, v7

    iget-wide v9, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v11, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    mul-double v13, v9, v11

    move-wide v15, v1

    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    mul-double/2addr v13, v1

    add-double/2addr v5, v13

    iget-wide v13, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    move-wide/from16 v17, v1

    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    mul-double v19, v13, v1

    move-wide/from16 v21, v1

    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    mul-double v19, v19, v1

    add-double v5, v5, v19

    mul-double/2addr v13, v3

    mul-double v13, v13, v17

    mul-double v9, v9, v21

    mul-double/2addr v9, v7

    add-double/2addr v13, v9

    mul-double v3, v15, v11

    mul-double/2addr v3, v1

    add-double/2addr v13, v3

    sub-double/2addr v5, v13

    return-wide v5
.end method

.method public div(D)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 3

    .line 528
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix3d;

    invoke-direct {v0}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>()V

    .line 530
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 531
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 532
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 533
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 534
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 535
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    .line 536
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 537
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    .line 538
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 277
    :cond_1
    instance-of v2, p1, Lat/stefl/commons/math/matrix/Matrix3d;

    if-nez v2, :cond_2

    return v0

    .line 278
    :cond_2
    check-cast p1, Lat/stefl/commons/math/matrix/Matrix3d;

    .line 280
    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v4, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    cmpl-double v2, v2, v4

    if-nez v2, :cond_3

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    iget-wide v4, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    cmpl-double v2, v2, v4

    if-nez v2, :cond_3

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    iget-wide v4, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    cmpl-double v2, v2, v4

    if-nez v2, :cond_3

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v4, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    cmpl-double v2, v2, v4

    if-nez v2, :cond_3

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    iget-wide v4, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    cmpl-double v2, v2, v4

    if-nez v2, :cond_3

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    iget-wide v4, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    cmpl-double v2, v2, v4

    if-nez v2, :cond_3

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    iget-wide v4, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    cmpl-double v2, v2, v4

    if-nez v2, :cond_3

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    iget-wide v4, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    cmpl-double v2, v2, v4

    if-nez v2, :cond_3

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    iget-wide v4, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    cmpl-double p1, v2, v4

    if-nez p1, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public getColumn0()Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 338
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    iget-wide v5, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public getColumn1()Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 342
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    iget-wide v5, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public getColumn2()Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 346
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    iget-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    iget-wide v5, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public getGLTransformMatrix()[D
    .locals 18

    move-object/from16 v0, p0

    .line 350
    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v3, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    iget-wide v5, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    iget-wide v7, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v9, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    iget-wide v11, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    iget-wide v13, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    move-wide v15, v1

    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    const/16 v0, 0x10

    new-array v0, v0, [D

    const/16 v17, 0x0

    aput-wide v15, v0, v17

    const/4 v15, 0x1

    aput-wide v3, v0, v15

    const/4 v3, 0x2

    aput-wide v5, v0, v3

    const/4 v3, 0x3

    const-wide/16 v4, 0x0

    aput-wide v4, v0, v3

    const/4 v3, 0x4

    aput-wide v7, v0, v3

    const/4 v3, 0x5

    aput-wide v9, v0, v3

    const/4 v3, 0x6

    aput-wide v11, v0, v3

    const/4 v3, 0x7

    aput-wide v4, v0, v3

    const/16 v3, 0x8

    aput-wide v4, v0, v3

    const/16 v3, 0x9

    aput-wide v4, v0, v3

    const/16 v3, 0xa

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    aput-wide v6, v0, v3

    const/16 v3, 0xb

    aput-wide v4, v0, v3

    const/16 v3, 0xc

    aput-wide v13, v0, v3

    const/16 v3, 0xd

    aput-wide v1, v0, v3

    const/16 v1, 0xe

    aput-wide v4, v0, v1

    const/16 v1, 0xf

    aput-wide v6, v0, v1

    return-object v0
.end method

.method public getM00()D
    .locals 2

    .line 302
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    return-wide v0
.end method

.method public getM01()D
    .locals 2

    .line 314
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    return-wide v0
.end method

.method public getM02()D
    .locals 2

    .line 326
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    return-wide v0
.end method

.method public getM10()D
    .locals 2

    .line 306
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    return-wide v0
.end method

.method public getM11()D
    .locals 2

    .line 318
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    return-wide v0
.end method

.method public getM12()D
    .locals 2

    .line 330
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    return-wide v0
.end method

.method public getM20()D
    .locals 2

    .line 310
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    return-wide v0
.end method

.method public getM21()D
    .locals 2

    .line 322
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    return-wide v0
.end method

.method public getM22()D
    .locals 2

    .line 334
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-wide v0
.end method

.method public hashCode()I
    .locals 6

    .line 289
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    .line 290
    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    const-wide/16 v4, 0x25

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 291
    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    const-wide/16 v4, 0x29

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 292
    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    const-wide/16 v4, 0x2b

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 293
    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    const-wide/16 v4, 0x2f

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 294
    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    const-wide/16 v4, 0x35

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 295
    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    const-wide/16 v4, 0x3b

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 296
    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    const-wide/16 v4, 0x3d

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 297
    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    const-wide/16 v4, 0x43

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    long-to-int v2, v0

    const/16 v3, 0x20

    shr-long/2addr v0, v3

    long-to-int v0, v0

    xor-int/2addr v0, v2

    return v0
.end method

.method public mul(D)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 3

    .line 481
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix3d;

    invoke-direct {v0}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>()V

    .line 483
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 484
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 485
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 486
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 487
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 488
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    .line 489
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 490
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    .line 491
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-object v0
.end method

.method public mul(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 512
    new-instance v2, Lat/stefl/commons/math/matrix/Matrix3d;

    invoke-direct {v2}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>()V

    .line 514
    iget-wide v3, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v5, v1, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    mul-double/2addr v3, v5

    iget-wide v5, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v7, v1, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    mul-double v9, v5, v7

    add-double/2addr v3, v9

    iget-wide v9, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    iget-wide v11, v1, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    mul-double v13, v9, v11

    add-double/2addr v3, v13

    iput-wide v3, v2, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 515
    iget-wide v3, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    iget-wide v13, v1, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    mul-double/2addr v3, v13

    move-wide v15, v3

    iget-wide v3, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    mul-double/2addr v7, v3

    add-double/2addr v7, v15

    move-wide v15, v3

    iget-wide v3, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    mul-double v17, v3, v11

    add-double v7, v7, v17

    iput-wide v7, v2, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 516
    iget-wide v7, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    mul-double/2addr v7, v13

    iget-wide v13, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    move-wide/from16 v17, v3

    iget-wide v3, v1, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    mul-double/2addr v3, v13

    add-double/2addr v7, v3

    iget-wide v3, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    mul-double/2addr v11, v3

    add-double/2addr v7, v11

    iput-wide v7, v2, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 517
    iget-wide v7, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v11, v1, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    mul-double/2addr v11, v7

    move-wide/from16 v19, v3

    iget-wide v3, v1, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    mul-double/2addr v5, v3

    add-double/2addr v11, v5

    iget-wide v5, v1, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    mul-double v21, v9, v5

    add-double v11, v11, v21

    iput-wide v11, v2, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 518
    iget-wide v11, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    move-wide/from16 v21, v3

    iget-wide v3, v1, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    mul-double v23, v11, v3

    mul-double v15, v15, v21

    add-double v23, v23, v15

    mul-double v15, v17, v5

    move-wide/from16 v21, v3

    add-double v3, v23, v15

    iput-wide v3, v2, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 519
    iget-wide v3, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    mul-double v15, v3, v21

    move-wide/from16 v21, v3

    iget-wide v3, v1, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    mul-double/2addr v13, v3

    add-double/2addr v15, v13

    mul-double v3, v19, v5

    add-double/2addr v3, v15

    iput-wide v3, v2, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    .line 520
    iget-wide v3, v1, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    mul-double/2addr v7, v3

    iget-wide v3, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v5, v1, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    mul-double/2addr v3, v5

    add-double/2addr v7, v3

    iget-wide v3, v1, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    mul-double/2addr v9, v3

    add-double/2addr v7, v9

    iput-wide v7, v2, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 521
    iget-wide v7, v1, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    mul-double/2addr v11, v7

    iget-wide v9, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    mul-double/2addr v9, v5

    add-double/2addr v11, v9

    mul-double v5, v17, v3

    add-double/2addr v11, v5

    iput-wide v11, v2, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    mul-double v5, v21, v7

    .line 522
    iget-wide v7, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    iget-wide v9, v1, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    mul-double/2addr v7, v9

    add-double/2addr v5, v7

    mul-double v3, v3, v19

    add-double/2addr v5, v3

    iput-wide v5, v2, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-object v2
.end method

.method public mul(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;
    .locals 8

    .line 497
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v2

    mul-double/2addr v0, v2

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v4

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    add-double/2addr v0, v2

    .line 498
    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v4

    mul-double/2addr v2, v4

    iget-wide v4, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v6

    mul-double/2addr v4, v6

    add-double/2addr v2, v4

    iget-wide v4, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    add-double/2addr v2, v4

    .line 500
    new-instance p1, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {p1, v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object p1
.end method

.method public mul(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 11

    .line 504
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide v2

    mul-double/2addr v0, v2

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide v4

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getZ()D

    move-result-wide v4

    mul-double/2addr v2, v4

    add-double v5, v0, v2

    .line 505
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide v2

    mul-double/2addr v0, v2

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide v7

    mul-double/2addr v2, v7

    add-double/2addr v0, v2

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getZ()D

    move-result-wide v7

    mul-double/2addr v2, v7

    add-double v7, v0, v2

    .line 506
    iget-wide v0, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide v2

    mul-double/2addr v0, v2

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide v9

    mul-double/2addr v2, v9

    add-double/2addr v0, v2

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getZ()D

    move-result-wide v9

    mul-double/2addr v2, v9

    add-double v9, v0, v2

    .line 508
    new-instance v4, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct/range {v4 .. v10}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v4
.end method

.method public negate()Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 23

    move-object/from16 v0, p0

    .line 408
    new-instance v1, Lat/stefl/commons/math/matrix/Matrix3d;

    iget-wide v2, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    neg-double v2, v2

    iget-wide v4, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    neg-double v4, v4

    iget-wide v6, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    neg-double v6, v6

    iget-wide v8, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    neg-double v8, v8

    iget-wide v10, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    neg-double v10, v10

    iget-wide v12, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    neg-double v12, v12

    iget-wide v14, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    neg-double v14, v14

    move-object/from16 v16, v1

    move-wide/from16 v17, v2

    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    neg-double v1, v1

    move-wide/from16 v19, v1

    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    neg-double v1, v1

    move-wide/from16 v21, v1

    move-object/from16 v1, v16

    move-wide/from16 v2, v17

    move-wide/from16 v16, v19

    move-wide/from16 v18, v21

    invoke-direct/range {v1 .. v19}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>(DDDDDDDDD)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public setColumn0(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 14

    .line 391
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix3d;

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v4, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    iget-wide v6, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    iget-wide v8, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    iget-wide v10, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    iget-wide v12, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    move-object v1, p1

    invoke-direct/range {v0 .. v13}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>(Lat/stefl/commons/math/vector/Vector3d;DDDDDD)V

    return-object v0
.end method

.method public setColumn1(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 14

    .line 395
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix3d;

    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    iget-wide v5, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    iget-wide v8, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    iget-wide v10, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    iget-wide v12, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    move-object v7, p1

    invoke-direct/range {v0 .. v13}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>(DDDLat/stefl/commons/math/vector/Vector3d;DDD)V

    return-object v0
.end method

.method public setColumn2(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 14

    .line 399
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix3d;

    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    iget-wide v5, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    iget-wide v7, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v9, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    iget-wide v11, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    move-object v13, p1

    invoke-direct/range {v0 .. v13}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>(DDDDDDLat/stefl/commons/math/vector/Vector3d;)V

    return-object v0
.end method

.method public setM00(D)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 22

    move-object/from16 v0, p0

    .line 355
    new-instance v1, Lat/stefl/commons/math/matrix/Matrix3d;

    iget-wide v4, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    iget-wide v6, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    iget-wide v8, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v10, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    iget-wide v12, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    iget-wide v14, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    iget-wide v2, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    move-object/from16 v16, v1

    move-wide/from16 v17, v2

    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    move-wide/from16 v20, v1

    move-object/from16 v1, v16

    move-wide/from16 v16, v17

    move-wide/from16 v18, v20

    move-wide/from16 v2, p1

    invoke-direct/range {v1 .. v19}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>(DDDDDDDDD)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public setM01(D)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 22

    move-object/from16 v0, p0

    .line 367
    new-instance v1, Lat/stefl/commons/math/matrix/Matrix3d;

    iget-wide v2, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v4, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    iget-wide v6, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    iget-wide v10, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    iget-wide v12, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    iget-wide v14, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    iget-wide v8, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    move-object/from16 v16, v1

    move-wide/from16 v17, v2

    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    move-wide/from16 v20, v17

    move-wide/from16 v18, v1

    move-wide/from16 v2, v20

    move-object/from16 v1, v16

    move-wide/from16 v16, v8

    move-wide/from16 v8, p1

    invoke-direct/range {v1 .. v19}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>(DDDDDDDDD)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public setM02(D)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 22

    move-object/from16 v0, p0

    .line 379
    new-instance v1, Lat/stefl/commons/math/matrix/Matrix3d;

    iget-wide v2, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v4, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    iget-wide v6, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    iget-wide v8, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v10, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    iget-wide v12, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    iget-wide v14, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    move-object/from16 v16, v1

    move-wide/from16 v17, v2

    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    move-wide/from16 v20, v17

    move-wide/from16 v18, v1

    move-wide/from16 v2, v20

    move-object/from16 v1, v16

    move-wide/from16 v16, v14

    move-wide/from16 v14, p1

    invoke-direct/range {v1 .. v19}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>(DDDDDDDDD)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public setM10(D)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 22

    move-object/from16 v0, p0

    .line 359
    new-instance v1, Lat/stefl/commons/math/matrix/Matrix3d;

    iget-wide v2, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v6, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    iget-wide v8, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v10, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    iget-wide v12, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    iget-wide v14, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    iget-wide v4, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    move-object/from16 v16, v1

    move-wide/from16 v17, v2

    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    move-wide/from16 v20, v17

    move-wide/from16 v18, v1

    move-wide/from16 v2, v20

    move-object/from16 v1, v16

    move-wide/from16 v16, v4

    move-wide/from16 v4, p1

    invoke-direct/range {v1 .. v19}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>(DDDDDDDDD)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public setM11(D)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 22

    move-object/from16 v0, p0

    .line 371
    new-instance v1, Lat/stefl/commons/math/matrix/Matrix3d;

    iget-wide v2, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v4, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    iget-wide v6, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    iget-wide v8, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v12, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    iget-wide v14, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    iget-wide v10, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    move-object/from16 v16, v1

    move-wide/from16 v17, v2

    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    move-wide/from16 v20, v17

    move-wide/from16 v18, v1

    move-wide/from16 v2, v20

    move-object/from16 v1, v16

    move-wide/from16 v16, v10

    move-wide/from16 v10, p1

    invoke-direct/range {v1 .. v19}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>(DDDDDDDDD)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public setM12(D)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 22

    move-object/from16 v0, p0

    .line 383
    new-instance v1, Lat/stefl/commons/math/matrix/Matrix3d;

    iget-wide v2, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v4, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    iget-wide v6, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    iget-wide v8, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v10, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    iget-wide v12, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    iget-wide v14, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    move-object/from16 v16, v1

    move-wide/from16 v17, v2

    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    move-wide/from16 v20, v17

    move-wide/from16 v18, v1

    move-wide/from16 v2, v20

    move-object/from16 v1, v16

    move-wide/from16 v16, p1

    invoke-direct/range {v1 .. v19}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>(DDDDDDDDD)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public setM20(D)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 22

    move-object/from16 v0, p0

    .line 363
    new-instance v1, Lat/stefl/commons/math/matrix/Matrix3d;

    iget-wide v2, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v4, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    iget-wide v8, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v10, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    iget-wide v12, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    iget-wide v14, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    iget-wide v6, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    move-object/from16 v16, v1

    move-wide/from16 v17, v2

    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    move-wide/from16 v20, v17

    move-wide/from16 v18, v1

    move-wide/from16 v2, v20

    move-object/from16 v1, v16

    move-wide/from16 v16, v6

    move-wide/from16 v6, p1

    invoke-direct/range {v1 .. v19}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>(DDDDDDDDD)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public setM21(D)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 22

    move-object/from16 v0, p0

    .line 375
    new-instance v1, Lat/stefl/commons/math/matrix/Matrix3d;

    iget-wide v2, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v4, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    iget-wide v6, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    iget-wide v8, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v10, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    iget-wide v14, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    iget-wide v12, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    move-object/from16 v16, v1

    move-wide/from16 v17, v2

    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    move-wide/from16 v20, v17

    move-wide/from16 v18, v1

    move-wide/from16 v2, v20

    move-object/from16 v1, v16

    move-wide/from16 v16, v12

    move-wide/from16 v12, p1

    invoke-direct/range {v1 .. v19}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>(DDDDDDDDD)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public setM22(D)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 22

    move-object/from16 v0, p0

    .line 387
    new-instance v1, Lat/stefl/commons/math/matrix/Matrix3d;

    iget-wide v2, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v4, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    iget-wide v6, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    iget-wide v8, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v10, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    iget-wide v12, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    iget-wide v14, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    move-object/from16 v16, v1

    move-wide/from16 v17, v2

    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    move-wide/from16 v20, v1

    move-object/from16 v1, v16

    move-wide/from16 v2, v17

    move-wide/from16 v18, p1

    move-wide/from16 v16, v20

    invoke-direct/range {v1 .. v19}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>(DDDDDDDDD)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public sub(D)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 3

    .line 449
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix3d;

    invoke-direct {v0}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>()V

    .line 451
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 452
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 453
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 454
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 455
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 456
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    .line 457
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 458
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    .line 459
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-object v0
.end method

.method public sub(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 5

    .line 465
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix3d;

    invoke-direct {v0}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>()V

    .line 467
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    .line 468
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    .line 469
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    .line 470
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    .line 471
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    .line 472
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    .line 473
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    .line 474
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    .line 475
    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    iget-wide v3, p1, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 267
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v3, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "]"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v4, Lat/stefl/commons/util/string/StringUtil;->NEW_LINE:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v4, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v4, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v4, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v4, Lat/stefl/commons/util/string/StringUtil;->NEW_LINE:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v4, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v4, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public transpose()Lat/stefl/commons/math/matrix/Matrix3d;
    .locals 23

    move-object/from16 v0, p0

    .line 413
    new-instance v1, Lat/stefl/commons/math/matrix/Matrix3d;

    iget-wide v2, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m00:D

    iget-wide v4, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m01:D

    iget-wide v6, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m02:D

    iget-wide v8, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m10:D

    iget-wide v10, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m11:D

    iget-wide v12, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m12:D

    iget-wide v14, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m20:D

    move-object/from16 v16, v1

    move-wide/from16 v17, v2

    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m21:D

    move-wide/from16 v19, v1

    iget-wide v1, v0, Lat/stefl/commons/math/matrix/Matrix3d;->m22:D

    move-wide/from16 v21, v1

    move-object/from16 v1, v16

    move-wide/from16 v2, v17

    move-wide/from16 v16, v19

    move-wide/from16 v18, v21

    invoke-direct/range {v1 .. v19}, Lat/stefl/commons/math/matrix/Matrix3d;-><init>(DDDDDDDDD)V

    move-object/from16 v16, v1

    return-object v16
.end method
