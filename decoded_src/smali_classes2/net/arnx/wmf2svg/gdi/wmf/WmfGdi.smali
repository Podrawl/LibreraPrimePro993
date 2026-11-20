.class public Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;
.super Ljava/lang/Object;
.source "WmfGdi.java"

# interfaces
.implements Lnet/arnx/wmf2svg/gdi/Gdi;
.implements Lnet/arnx/wmf2svg/gdi/wmf/WmfConstants;


# instance fields
.field private dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

.field private defaultBrush:Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;

.field private defaultFont:Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;

.field private defaultPen:Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;

.field private header:[B

.field private objects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/arnx/wmf2svg/gdi/GdiObject;",
            ">;"
        }
    .end annotation
.end field

.field private placeableHeader:[B

.field private records:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->objects:Ljava/util/List;

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    .line 28
    new-instance v0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    invoke-direct {v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;-><init>()V

    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    const v0, 0xffffff

    const/4 v1, 0x0

    .line 37
    invoke-virtual {p0, v1, v0, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->createBrushIndirect(III)Lnet/arnx/wmf2svg/gdi/GdiBrush;

    move-result-object v0

    check-cast v0, Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;

    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->defaultBrush:Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;

    const/4 v0, 0x1

    .line 39
    invoke-virtual {p0, v1, v0, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->createPenIndirect(III)Lnet/arnx/wmf2svg/gdi/GdiPen;

    move-result-object v0

    check-cast v0, Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;

    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->defaultPen:Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;

    const/4 v0, 0x0

    .line 41
    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->defaultFont:Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;

    .line 43
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->defaultBrush:Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;

    invoke-virtual {v0, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->setBrush(Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;)V

    .line 44
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->defaultPen:Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;

    invoke-virtual {v0, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->setPen(Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;)V

    .line 45
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->defaultFont:Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;

    invoke-virtual {v0, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->setFont(Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;)V

    return-void
.end method

.method private setByte([BII)I
    .locals 0

    and-int/lit16 p3, p3, 0xff

    int-to-byte p3, p3

    .line 1062
    aput-byte p3, p1, p2

    add-int/lit8 p2, p2, 0x1

    return p2
.end method

.method private setBytes([BI[B)I
    .locals 2

    const/4 v0, 0x0

    .line 1067
    array-length v1, p3

    invoke-static {p3, v0, p1, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1068
    array-length p1, p3

    add-int/2addr p2, p1

    return p2
.end method

.method private setInt16([BII)I
    .locals 1

    and-int/lit16 v0, p3, 0xff

    int-to-byte v0, v0

    .line 1072
    aput-byte v0, p1, p2

    add-int/lit8 v0, p2, 0x1

    shr-int/lit8 p3, p3, 0x8

    and-int/lit16 p3, p3, 0xff

    int-to-byte p3, p3

    .line 1073
    aput-byte p3, p1, v0

    add-int/lit8 p2, p2, 0x2

    return p2
.end method

.method private setInt32([BII)I
    .locals 2

    and-int/lit16 v0, p3, 0xff

    int-to-byte v0, v0

    .line 1078
    aput-byte v0, p1, p2

    add-int/lit8 v0, p2, 0x1

    shr-int/lit8 v1, p3, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 1079
    aput-byte v1, p1, v0

    add-int/lit8 v0, p2, 0x2

    shr-int/lit8 v1, p3, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 1080
    aput-byte v1, p1, v0

    add-int/lit8 v0, p2, 0x3

    shr-int/lit8 p3, p3, 0x18

    and-int/lit16 p3, p3, 0xff

    int-to-byte p3, p3

    .line 1081
    aput-byte p3, p1, v0

    add-int/lit8 p2, p2, 0x4

    return p2
.end method

.method private setUint16([BII)I
    .locals 1

    and-int/lit16 v0, p3, 0xff

    int-to-byte v0, v0

    .line 1086
    aput-byte v0, p1, p2

    add-int/lit8 v0, p2, 0x1

    shr-int/lit8 p3, p3, 0x8

    and-int/lit16 p3, p3, 0xff

    int-to-byte p3, p3

    .line 1087
    aput-byte p3, p1, v0

    add-int/lit8 p2, p2, 0x2

    return p2
.end method

.method private setUint32([BIJ)I
    .locals 5

    const-wide/16 v0, 0xff

    and-long v2, p3, v0

    long-to-int v2, v2

    int-to-byte v2, v2

    .line 1092
    aput-byte v2, p1, p2

    add-int/lit8 v2, p2, 0x1

    const/16 v3, 0x8

    shr-long v3, p3, v3

    and-long/2addr v3, v0

    long-to-int v3, v3

    int-to-byte v3, v3

    .line 1093
    aput-byte v3, p1, v2

    add-int/lit8 v2, p2, 0x2

    const/16 v3, 0x10

    shr-long v3, p3, v3

    and-long/2addr v3, v0

    long-to-int v3, v3

    int-to-byte v3, v3

    .line 1094
    aput-byte v3, p1, v2

    add-int/lit8 v2, p2, 0x3

    const/16 v3, 0x18

    shr-long/2addr p3, v3

    and-long/2addr p3, v0

    long-to-int p3, p3

    int-to-byte p3, p3

    .line 1095
    aput-byte p3, p1, v2

    add-int/lit8 p2, p2, 0x4

    return p2
.end method


# virtual methods
.method public animatePalette(Lnet/arnx/wmf2svg/gdi/GdiPalette;I[I)V
    .locals 4

    const/16 v0, 0x16

    .line 95
    new-array v0, v0, [B

    const/16 v1, 0xb

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 97
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x436

    .line 98
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 99
    array-length v2, p3

    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 100
    invoke-direct {p0, v0, v1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result p2

    .line 101
    check-cast p1, Lnet/arnx/wmf2svg/gdi/wmf/WmfPalette;

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfPalette;->getID()I

    move-result p1

    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result p1

    .line 102
    :goto_0
    array-length p2, p3

    if-ge v3, p2, :cond_0

    .line 103
    aget p2, p3, v3

    invoke-direct {p0, v0, p1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt32([BII)I

    move-result p1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 105
    :cond_0
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public arc(IIIIIIII)V
    .locals 4

    const/16 v0, 0x16

    .line 109
    new-array v0, v0, [B

    const/16 v1, 0xb

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 111
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x817

    .line 112
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 113
    invoke-direct {p0, v0, v1, p8}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p8

    .line 114
    invoke-direct {p0, v0, p8, p7}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p7

    .line 115
    invoke-direct {p0, v0, p7, p6}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p6

    .line 116
    invoke-direct {p0, v0, p6, p5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p5

    .line 117
    invoke-direct {p0, v0, p5, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 118
    invoke-direct {p0, v0, p4, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 119
    invoke-direct {p0, v0, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 120
    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 121
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public bitBlt([BIIIIIIJ)V
    .locals 4

    .line 125
    array-length v0, p1

    array-length v1, p1

    rem-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x16

    new-array v1, v0, [B

    .line 127
    div-int/lit8 v0, v0, 0x2

    int-to-long v2, v0

    const/4 v0, 0x0

    invoke-direct {p0, v1, v0, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v2

    const/16 v3, 0x922

    .line 128
    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v2

    .line 129
    invoke-direct {p0, v1, v2, p8, p9}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result p8

    .line 130
    invoke-direct {p0, v1, p8, p7}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p7

    .line 131
    invoke-direct {p0, v1, p7, p6}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p6

    .line 132
    invoke-direct {p0, v1, p6, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 133
    invoke-direct {p0, v1, p4, p5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 134
    invoke-direct {p0, v1, p4, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 135
    invoke-direct {p0, v1, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 136
    invoke-direct {p0, v1, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setBytes([BI[B)I

    move-result p2

    .line 137
    array-length p1, p1

    rem-int/lit8 p1, p1, 0x2

    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    invoke-direct {p0, v1, p2, v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    .line 138
    :cond_0
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public chord(IIIIIIII)V
    .locals 4

    const/16 v0, 0x16

    .line 142
    new-array v0, v0, [B

    const/16 v1, 0xb

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 144
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x830

    .line 145
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 146
    invoke-direct {p0, v0, v1, p8}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p8

    .line 147
    invoke-direct {p0, v0, p8, p7}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p7

    .line 148
    invoke-direct {p0, v0, p7, p6}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p6

    .line 149
    invoke-direct {p0, v0, p6, p5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p5

    .line 150
    invoke-direct {p0, v0, p5, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 151
    invoke-direct {p0, v0, p4, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 152
    invoke-direct {p0, v0, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 153
    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 154
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public createBrushIndirect(III)Lnet/arnx/wmf2svg/gdi/GdiBrush;
    .locals 4

    const/16 v0, 0xe

    .line 158
    new-array v0, v0, [B

    const/4 v1, 0x7

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 160
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x2fc

    .line 161
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 162
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 163
    invoke-direct {p0, v0, v1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt32([BII)I

    move-result v1

    .line 164
    invoke-direct {p0, v0, v1, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    .line 165
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 167
    new-instance v0, Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->objects:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1, p1, p2, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;-><init>(IIII)V

    .line 168
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->objects:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public createFontIndirect(IIIIIZZZIIIII[B)Lnet/arnx/wmf2svg/gdi/GdiFont;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p14

    .line 177
    array-length v2, v1

    array-length v3, v1

    rem-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x18

    new-array v3, v2, [B

    .line 179
    div-int/lit8 v2, v2, 0x2

    int-to-long v4, v2

    const/4 v2, 0x0

    invoke-direct {v0, v3, v2, v4, v5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v4

    const/16 v5, 0x2fb

    .line 180
    invoke-direct {v0, v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v4

    move/from16 v5, p1

    .line 181
    invoke-direct {v0, v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v4

    move/from16 v6, p2

    .line 182
    invoke-direct {v0, v3, v4, v6}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v4

    move/from16 v7, p3

    .line 183
    invoke-direct {v0, v3, v4, v7}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v4

    move/from16 v8, p4

    .line 184
    invoke-direct {v0, v3, v4, v8}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v4

    move/from16 v9, p5

    .line 185
    invoke-direct {v0, v3, v4, v9}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v4

    move/from16 v10, p6

    .line 186
    invoke-direct {v0, v3, v4, v10}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    move-result v4

    move/from16 v11, p7

    .line 187
    invoke-direct {v0, v3, v4, v11}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    move-result v4

    move/from16 v12, p8

    .line 188
    invoke-direct {v0, v3, v4, v12}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    move-result v4

    move/from16 v13, p9

    .line 189
    invoke-direct {v0, v3, v4, v13}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    move-result v4

    move/from16 v14, p10

    .line 190
    invoke-direct {v0, v3, v4, v14}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    move-result v4

    move/from16 v15, p11

    .line 191
    invoke-direct {v0, v3, v4, v15}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    move-result v4

    move/from16 v2, p12

    .line 192
    invoke-direct {v0, v3, v4, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    move-result v4

    move/from16 v2, p13

    .line 193
    invoke-direct {v0, v3, v4, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    move-result v4

    .line 194
    invoke-direct {v0, v3, v4, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setBytes([BI[B)I

    move-result v4

    .line 195
    array-length v2, v1

    rem-int/lit8 v2, v2, 0x2

    const/4 v1, 0x1

    if-ne v2, v1, :cond_0

    const/4 v1, 0x0

    invoke-direct {v0, v3, v4, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    .line 196
    :cond_0
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 198
    new-instance v1, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->objects:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    move-object/from16 v16, p14

    move v3, v5

    move v4, v6

    move v5, v7

    move v6, v8

    move v7, v9

    move v8, v10

    move v9, v11

    move v10, v12

    move v11, v13

    move v12, v14

    move v13, v15

    move/from16 v14, p12

    move/from16 v15, p13

    invoke-direct/range {v1 .. v16}, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;-><init>(IIIIIIZZZIIIII[B)V

    .line 201
    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->objects:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v1
.end method

.method public createPalette(I[I)Lnet/arnx/wmf2svg/gdi/GdiPalette;
    .locals 4

    .line 206
    array-length v0, p2

    mul-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, 0xa

    new-array v1, v0, [B

    .line 208
    div-int/lit8 v0, v0, 0x2

    int-to-long v2, v0

    const/4 v0, 0x0

    invoke-direct {p0, v1, v0, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v2

    const/16 v3, 0xf7

    .line 209
    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v2

    .line 210
    invoke-direct {p0, v1, v2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v2

    .line 211
    array-length v3, p2

    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v2

    .line 212
    :goto_0
    array-length v3, p2

    if-ge v0, v3, :cond_0

    .line 213
    aget v3, p2, v0

    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt32([BII)I

    move-result v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 215
    :cond_0
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 217
    new-instance v0, Lnet/arnx/wmf2svg/gdi/wmf/WmfPalette;

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->objects:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1, p1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfPalette;-><init>(II[I)V

    .line 218
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->objects:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public createPatternBrush([B)Lnet/arnx/wmf2svg/gdi/GdiPatternBrush;
    .locals 5

    .line 223
    array-length v0, p1

    array-length v1, p1

    rem-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x6

    new-array v1, v0, [B

    .line 225
    div-int/lit8 v0, v0, 0x2

    int-to-long v2, v0

    const/4 v0, 0x0

    invoke-direct {p0, v1, v0, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v2

    const/16 v3, 0x1f9

    .line 226
    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v2

    .line 227
    invoke-direct {p0, v1, v2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setBytes([BI[B)I

    move-result v2

    .line 228
    array-length v3, p1

    rem-int/lit8 v3, v3, 0x2

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    invoke-direct {p0, v1, v2, v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    .line 229
    :cond_0
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 231
    new-instance v0, Lnet/arnx/wmf2svg/gdi/wmf/WmfPatternBrush;

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->objects:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfPatternBrush;-><init>(I[B)V

    .line 232
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->objects:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public createPenIndirect(III)Lnet/arnx/wmf2svg/gdi/GdiPen;
    .locals 4

    const/16 v0, 0x10

    .line 237
    new-array v0, v0, [B

    const/16 v1, 0x8

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 239
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x2fa

    .line 240
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 241
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 242
    invoke-direct {p0, v0, v1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 243
    invoke-direct {p0, v0, v1, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 244
    invoke-direct {p0, v0, v1, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt32([BII)I

    .line 245
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 247
    new-instance v0, Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->objects:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1, p1, p2, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;-><init>(IIII)V

    .line 248
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->objects:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public createRectRgn(IIII)Lnet/arnx/wmf2svg/gdi/GdiRegion;
    .locals 8

    const/16 v0, 0xe

    .line 253
    new-array v0, v0, [B

    const/4 v1, 0x7

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 255
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x6ff

    .line 256
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 257
    invoke-direct {p0, v0, v1, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 258
    invoke-direct {p0, v0, v1, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 259
    invoke-direct {p0, v0, v1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 260
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 261
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 263
    new-instance v2, Lnet/arnx/wmf2svg/gdi/wmf/WmfRectRegion;

    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->objects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    move v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v2 .. v7}, Lnet/arnx/wmf2svg/gdi/wmf/WmfRectRegion;-><init>(IIIII)V

    .line 264
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->objects:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v2
.end method

.method public deleteObject(Lnet/arnx/wmf2svg/gdi/GdiObject;)V
    .locals 4

    const/16 v0, 0x8

    .line 269
    new-array v0, v0, [B

    const/4 v1, 0x4

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 271
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x1f0

    .line 272
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 273
    move-object v2, p1

    check-cast v2, Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;->getID()I

    move-result v3

    invoke-direct {p0, v0, v1, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    .line 274
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 276
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->objects:Ljava/util/List;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;->getID()I

    move-result v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 278
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    invoke-virtual {v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->getBrush()Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;

    move-result-object v0

    if-ne v0, p1, :cond_0

    .line 279
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->defaultBrush:Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;

    invoke-virtual {p1, v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->setBrush(Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;)V

    return-void

    .line 280
    :cond_0
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    invoke-virtual {v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->getFont()Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;

    move-result-object v0

    if-ne v0, p1, :cond_1

    .line 281
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->defaultFont:Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;

    invoke-virtual {p1, v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->setFont(Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;)V

    return-void

    .line 282
    :cond_1
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    invoke-virtual {v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->getPen()Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;

    move-result-object v0

    if-ne v0, p1, :cond_2

    .line 283
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->defaultPen:Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;

    invoke-virtual {p1, v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->setPen(Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;)V

    :cond_2
    return-void
.end method

.method public dibBitBlt([BIIIIIIJ)V
    .locals 4

    .line 288
    array-length v0, p1

    array-length v1, p1

    rem-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x16

    new-array v1, v0, [B

    .line 290
    div-int/lit8 v0, v0, 0x2

    int-to-long v2, v0

    const/4 v0, 0x0

    invoke-direct {p0, v1, v0, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v2

    const/16 v3, 0x940

    .line 291
    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v2

    .line 292
    invoke-direct {p0, v1, v2, p8, p9}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result p8

    .line 293
    invoke-direct {p0, v1, p8, p7}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p7

    .line 294
    invoke-direct {p0, v1, p7, p6}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p6

    .line 295
    invoke-direct {p0, v1, p6, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 296
    invoke-direct {p0, v1, p4, p5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 297
    invoke-direct {p0, v1, p4, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 298
    invoke-direct {p0, v1, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 299
    invoke-direct {p0, v1, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setBytes([BI[B)I

    move-result p2

    .line 300
    array-length p1, p1

    rem-int/lit8 p1, p1, 0x2

    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    invoke-direct {p0, v1, p2, v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    .line 301
    :cond_0
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public dibCreatePatternBrush([BI)Lnet/arnx/wmf2svg/gdi/GdiPatternBrush;
    .locals 4

    .line 305
    array-length v0, p1

    array-length v1, p1

    rem-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0xa

    new-array v1, v0, [B

    .line 307
    div-int/lit8 v0, v0, 0x2

    int-to-long v2, v0

    const/4 v0, 0x0

    invoke-direct {p0, v1, v0, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v2

    const/16 v3, 0x142

    .line 308
    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v2

    .line 309
    invoke-direct {p0, v1, v2, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt32([BII)I

    move-result p2

    .line 310
    invoke-direct {p0, v1, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setBytes([BI[B)I

    move-result p2

    .line 311
    array-length v2, p1

    rem-int/lit8 v2, v2, 0x2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    invoke-direct {p0, v1, p2, v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    .line 312
    :cond_0
    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 315
    new-instance p2, Lnet/arnx/wmf2svg/gdi/wmf/WmfPatternBrush;

    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->objects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p2, v0, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfPatternBrush;-><init>(I[B)V

    .line 316
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->objects:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p2
.end method

.method public dibStretchBlt([BIIIIIIIIJ)V
    .locals 4

    .line 322
    array-length v0, p1

    array-length v1, p1

    rem-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1a

    new-array v1, v0, [B

    .line 324
    div-int/lit8 v0, v0, 0x2

    int-to-long v2, v0

    const/4 v0, 0x0

    invoke-direct {p0, v1, v0, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v2

    const/16 v3, 0xb41

    .line 325
    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v2

    .line 326
    invoke-direct {p0, v1, v2, p10, p11}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result p10

    .line 327
    invoke-direct {p0, v1, p10, p9}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p9

    .line 328
    invoke-direct {p0, v1, p9, p8}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p8

    .line 329
    invoke-direct {p0, v1, p8, p7}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p7

    .line 330
    invoke-direct {p0, v1, p7, p6}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p6

    .line 331
    invoke-direct {p0, v1, p6, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 332
    invoke-direct {p0, v1, p4, p5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 333
    invoke-direct {p0, v1, p4, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 334
    invoke-direct {p0, v1, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 335
    invoke-direct {p0, v1, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setBytes([BI[B)I

    move-result p2

    .line 336
    array-length p1, p1

    rem-int/lit8 p1, p1, 0x2

    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    invoke-direct {p0, v1, p2, v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    .line 337
    :cond_0
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public ellipse(IIII)V
    .locals 4

    const/16 v0, 0xe

    .line 341
    new-array v0, v0, [B

    const/4 v1, 0x7

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 343
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x418

    .line 344
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 345
    invoke-direct {p0, v0, v1, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 346
    invoke-direct {p0, v0, p4, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 347
    invoke-direct {p0, v0, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 348
    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 349
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public escape([B)V
    .locals 4

    .line 353
    array-length v0, p1

    array-length v1, p1

    rem-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0xa

    new-array v1, v0, [B

    .line 355
    div-int/lit8 v0, v0, 0x2

    int-to-long v2, v0

    const/4 v0, 0x0

    invoke-direct {p0, v1, v0, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v2

    const/16 v3, 0x626

    .line 356
    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v2

    .line 357
    invoke-direct {p0, v1, v2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setBytes([BI[B)I

    move-result v2

    .line 358
    array-length p1, p1

    rem-int/lit8 p1, p1, 0x2

    const/4 v3, 0x1

    if-ne p1, v3, :cond_0

    invoke-direct {p0, v1, v2, v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    .line 359
    :cond_0
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public excludeClipRect(IIII)I
    .locals 4

    const/16 v0, 0xe

    .line 363
    new-array v0, v0, [B

    const/4 v1, 0x7

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 365
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x415

    .line 366
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 367
    invoke-direct {p0, v0, v1, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 368
    invoke-direct {p0, v0, p4, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 369
    invoke-direct {p0, v0, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 370
    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 371
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x3

    return p1
.end method

.method public extFloodFill(IIII)V
    .locals 4

    const/16 v0, 0x10

    .line 378
    new-array v0, v0, [B

    const/16 v1, 0x8

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 380
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x548

    .line 381
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 382
    invoke-direct {p0, v0, v1, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result p4

    .line 383
    invoke-direct {p0, v0, p4, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt32([BII)I

    move-result p3

    .line 384
    invoke-direct {p0, v0, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 385
    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 386
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public extTextOut(III[I[B[I)V
    .locals 7

    if-eqz p4, :cond_1

    .line 390
    array-length v0, p4

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 391
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "rect must be 4 length."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    if-eqz p4, :cond_2

    const/16 v1, 0x8

    goto :goto_1

    :cond_2
    move v1, v0

    :goto_1
    add-int/lit8 v1, v1, 0xe

    .line 393
    array-length v2, p5

    array-length v3, p5

    const/4 v4, 0x2

    rem-int/2addr v3, v4

    add-int/2addr v2, v3

    add-int/2addr v1, v2

    array-length v2, p6

    mul-int/2addr v2, v4

    add-int/2addr v1, v2

    new-array v2, v1, [B

    .line 395
    div-int/2addr v1, v4

    int-to-long v5, v1

    invoke-direct {p0, v2, v0, v5, v6}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v3, 0xa32

    .line 396
    invoke-direct {p0, v2, v1, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 397
    invoke-direct {p0, v2, v1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 398
    invoke-direct {p0, v2, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 399
    array-length v3, p5

    invoke-direct {p0, v2, v1, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 400
    invoke-direct {p0, v2, v1, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    const/4 v1, 0x1

    if-eqz p4, :cond_3

    .line 402
    aget v3, p4, v0

    invoke-direct {p0, v2, p3, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 403
    aget v3, p4, v1

    invoke-direct {p0, v2, p3, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 404
    aget v3, p4, v4

    invoke-direct {p0, v2, p3, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    const/4 v3, 0x3

    .line 405
    aget p4, p4, v3

    invoke-direct {p0, v2, p3, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 407
    :cond_3
    invoke-direct {p0, v2, p3, p5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setBytes([BI[B)I

    move-result p3

    .line 408
    array-length p4, p5

    rem-int/2addr p4, v4

    if-ne p4, v1, :cond_4

    invoke-direct {p0, v2, p3, v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    move-result p3

    :cond_4
    move p4, v0

    .line 409
    :goto_2
    array-length v3, p6

    if-ge p4, v3, :cond_5

    .line 410
    aget v3, p6, p4

    invoke-direct {p0, v2, p3, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    add-int/lit8 p4, p4, 0x1

    goto :goto_2

    .line 412
    :cond_5
    iget-object p3, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 415
    iget-object p3, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    invoke-virtual {p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->getFont()Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;

    move-result-object p3

    if-eqz p3, :cond_6

    .line 416
    iget-object p3, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    invoke-virtual {p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->getFont()Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;

    move-result-object p3

    invoke-virtual {p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->getFaceName()Ljava/lang/String;

    move-result-object p3

    const-string p4, "@"

    invoke-virtual {p3, p4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_6

    move p3, v1

    goto :goto_3

    :cond_6
    move p3, v0

    .line 421
    :goto_3
    iget-object p4, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    invoke-virtual {p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->getTextAlign()I

    move-result p4

    if-nez p3, :cond_c

    .line 424
    iget-object p3, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    invoke-virtual {p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->getFont()Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;

    move-result-object p3

    if-eqz p3, :cond_7

    .line 425
    iget-object p3, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    invoke-virtual {p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->getFont()Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;

    move-result-object p3

    invoke-virtual {p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->getCharset()I

    move-result p3

    invoke-static {p3, p5, p6}, Lnet/arnx/wmf2svg/gdi/GdiUtils;->fixTextDx(I[B[I)[I

    move-result-object p6

    :cond_7
    if-eqz p6, :cond_c

    .line 428
    array-length p3, p6

    if-lez p3, :cond_c

    move p3, v0

    move p5, p3

    .line 429
    :goto_4
    array-length v2, p6

    if-ge p3, v2, :cond_8

    .line 430
    aget v2, p6, p3

    add-int/2addr p5, v2

    add-int/lit8 p3, p3, 0x1

    goto :goto_4

    :cond_8
    and-int/lit8 p3, p4, 0x6

    if-ne p3, v4, :cond_9

    .line 436
    array-length p3, p6

    sub-int/2addr p3, v1

    aget p3, p6, p3

    sub-int/2addr p5, p3

    :goto_5
    sub-int/2addr p1, p5

    goto :goto_6

    :cond_9
    const/4 v2, 0x6

    if-ne p3, v2, :cond_a

    .line 438
    array-length p3, p6

    sub-int/2addr p3, v1

    aget p3, p6, p3

    sub-int/2addr p5, p3

    div-int/2addr p5, v4

    goto :goto_5

    .line 441
    :cond_a
    :goto_6
    array-length p3, p6

    if-ge v0, p3, :cond_b

    .line 442
    aget p3, p6, v0

    add-int/2addr p1, p3

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_b
    and-int/lit8 p3, p4, 0x1

    if-ne p3, v1, :cond_c

    .line 445
    iget-object p3, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    const/4 p4, 0x0

    invoke-virtual {p3, p1, p2, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->moveToEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    :cond_c
    return-void
.end method

.method public fillRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;Lnet/arnx/wmf2svg/gdi/GdiBrush;)V
    .locals 4

    const/16 v0, 0xa

    .line 452
    new-array v0, v0, [B

    const/4 v1, 0x5

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 454
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x419

    .line 455
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 456
    check-cast p2, Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;

    invoke-virtual {p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;->getID()I

    move-result p2

    invoke-direct {p0, v0, v1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result p2

    .line 457
    check-cast p1, Lnet/arnx/wmf2svg/gdi/wmf/WmfRegion;

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfRegion;->getID()I

    move-result p1

    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    .line 458
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public floodFill(III)V
    .locals 4

    const/16 v0, 0x10

    .line 462
    new-array v0, v0, [B

    const/16 v1, 0x8

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 464
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x419

    .line 465
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 466
    invoke-direct {p0, v0, v1, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt32([BII)I

    move-result p3

    .line 467
    invoke-direct {p0, v0, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 468
    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 469
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public footer()V
    .locals 9

    .line 1039
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->header:[B

    const/4 v1, 0x6

    if-eqz v0, :cond_2

    .line 1040
    array-length v0, v0

    int-to-long v2, v0

    .line 1042
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v4, 0x0

    .line 1043
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1044
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 1045
    array-length v7, v6

    int-to-long v7, v7

    add-long/2addr v2, v7

    .line 1046
    array-length v7, v6

    int-to-long v7, v7

    cmp-long v7, v7, v4

    if-lez v7, :cond_0

    array-length v4, v6

    int-to-long v4, v4

    goto :goto_0

    .line 1049
    :cond_1
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->header:[B

    const-wide/16 v6, 0x2

    div-long/2addr v2, v6

    invoke-direct {p0, v0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v0

    .line 1050
    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->header:[B

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->objects:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {p0, v2, v0, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v0

    .line 1051
    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->header:[B

    div-long/2addr v4, v6

    invoke-direct {p0, v2, v0, v4, v5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    .line 1054
    :cond_2
    new-array v0, v1, [B

    const/4 v1, 0x3

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 1056
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    .line 1057
    invoke-direct {p0, v0, v1, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    .line 1058
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public frameRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;Lnet/arnx/wmf2svg/gdi/GdiBrush;II)V
    .locals 4

    const/16 v0, 0xe

    .line 473
    new-array v0, v0, [B

    const/4 v1, 0x7

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 475
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x429

    .line 476
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 477
    invoke-direct {p0, v0, v1, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 478
    invoke-direct {p0, v0, p4, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 479
    check-cast p2, Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;

    invoke-virtual {p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;->getID()I

    move-result p2

    invoke-direct {p0, v0, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result p2

    .line 480
    check-cast p1, Lnet/arnx/wmf2svg/gdi/wmf/WmfRegion;

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfRegion;->getID()I

    move-result p1

    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    .line 481
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public header()V
    .locals 5

    const/16 v0, 0x12

    .line 82
    new-array v0, v0, [B

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 84
    invoke-direct {p0, v0, v2, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    const/16 v3, 0x9

    .line 85
    invoke-direct {p0, v0, v1, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    const/16 v3, 0x300

    .line 86
    invoke-direct {p0, v0, v1, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    const-wide/16 v3, 0x0

    .line 87
    invoke-direct {p0, v0, v1, v3, v4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    .line 88
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 89
    invoke-direct {p0, v0, v1, v3, v4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    .line 90
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    .line 91
    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->header:[B

    return-void
.end method

.method public intersectClipRect(IIII)V
    .locals 4

    const/16 v0, 0x10

    .line 485
    new-array v0, v0, [B

    const/16 v1, 0x8

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 487
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x416

    .line 488
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 489
    invoke-direct {p0, v0, v1, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 490
    invoke-direct {p0, v0, p4, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 491
    invoke-direct {p0, v0, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 492
    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 493
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public invertRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;)V
    .locals 4

    const/16 v0, 0x8

    .line 497
    new-array v0, v0, [B

    const/4 v1, 0x4

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 499
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x12a

    .line 500
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 501
    check-cast p1, Lnet/arnx/wmf2svg/gdi/wmf/WmfRegion;

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfRegion;->getID()I

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    .line 502
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public lineTo(II)V
    .locals 4

    const/16 v0, 0xa

    .line 506
    new-array v0, v0, [B

    const/4 v1, 0x5

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 508
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x213

    .line 509
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 510
    invoke-direct {p0, v0, v1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 511
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 512
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 514
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->moveToEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    return-void
.end method

.method public moveToEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 4

    const/16 v0, 0xa

    .line 518
    new-array v0, v0, [B

    const/4 v1, 0x5

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 520
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x214

    .line 521
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 522
    invoke-direct {p0, v0, v1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 523
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 525
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 527
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    invoke-virtual {v0, p1, p2, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->moveToEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    return-void
.end method

.method public offsetClipRgn(II)V
    .locals 4

    const/16 v0, 0xa

    .line 531
    new-array v0, v0, [B

    const/4 v1, 0x5

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 533
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x220

    .line 534
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 535
    invoke-direct {p0, v0, v1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 536
    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 537
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public offsetViewportOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 4

    const/16 v0, 0xa

    .line 541
    new-array v0, v0, [B

    const/4 v1, 0x5

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 543
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x211

    .line 544
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 545
    invoke-direct {p0, v0, v1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 546
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 548
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 550
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    invoke-virtual {v0, p1, p2, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->offsetViewportOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    return-void
.end method

.method public offsetWindowOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 4

    const/16 v0, 0xa

    .line 554
    new-array v0, v0, [B

    const/4 v1, 0x5

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 556
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x20f

    .line 557
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 558
    invoke-direct {p0, v0, v1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 559
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 561
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 563
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    invoke-virtual {v0, p1, p2, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->offsetWindowOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    return-void
.end method

.method public paintRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;)V
    .locals 4

    const/16 v0, 0x8

    .line 567
    new-array v0, v0, [B

    const/4 v1, 0x4

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 569
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x12b

    .line 570
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 571
    check-cast p1, Lnet/arnx/wmf2svg/gdi/wmf/WmfRegion;

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfRegion;->getID()I

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    .line 572
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public patBlt(IIIIJ)V
    .locals 4

    const/16 v0, 0x12

    .line 576
    new-array v0, v0, [B

    const/16 v1, 0x9

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 578
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x61d

    .line 579
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 580
    invoke-direct {p0, v0, v1, p5, p6}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result p5

    .line 581
    invoke-direct {p0, v0, p5, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 582
    invoke-direct {p0, v0, p4, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 583
    invoke-direct {p0, v0, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 584
    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 585
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public pie(IIIIIIII)V
    .locals 4

    const/16 v0, 0x16

    .line 589
    new-array v0, v0, [B

    const/16 v1, 0xb

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 591
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x81a

    .line 592
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 593
    invoke-direct {p0, v0, v1, p8}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p8

    .line 594
    invoke-direct {p0, v0, p8, p7}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p7

    .line 595
    invoke-direct {p0, v0, p7, p6}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p6

    .line 596
    invoke-direct {p0, v0, p6, p5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p5

    .line 597
    invoke-direct {p0, v0, p5, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 598
    invoke-direct {p0, v0, p4, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 599
    invoke-direct {p0, v0, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 600
    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 601
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public placeableHeader(IIIII)V
    .locals 4

    const/16 v0, 0x16

    .line 61
    new-array v0, v0, [B

    const-wide/32 v1, -0x65393229

    const/4 v3, 0x0

    .line 63
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    .line 64
    invoke-direct {p0, v0, v1, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 65
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p1

    .line 66
    invoke-direct {p0, v0, p1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p1

    .line 67
    invoke-direct {p0, v0, p1, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p1

    .line 68
    invoke-direct {p0, v0, p1, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p1

    .line 69
    invoke-direct {p0, v0, p1, p5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result p1

    const-wide/16 p2, 0x0

    .line 70
    invoke-direct {p0, v0, p1, p2, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result p1

    move p2, v3

    :goto_0
    const/16 p3, 0x14

    if-ge v3, p3, :cond_0

    .line 74
    aget-byte p3, v0, v3

    and-int/lit16 p3, p3, 0xff

    add-int/lit8 p4, v3, 0x1

    aget-byte p4, v0, p4

    and-int/lit16 p4, p4, 0xff

    shl-int/lit8 p4, p4, 0x8

    or-int/2addr p3, p4

    xor-int/2addr p2, p3

    add-int/lit8 v3, v3, 0x2

    goto :goto_0

    .line 77
    :cond_0
    invoke-direct {p0, v0, p1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    .line 78
    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->placeableHeader:[B

    return-void
.end method

.method public polyPolygon([[Lnet/arnx/wmf2svg/gdi/Point;)V
    .locals 7

    const/16 v0, 0x8

    const/4 v1, 0x0

    move v2, v1

    .line 632
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_0

    .line 633
    aget-object v3, p1, v2

    array-length v3, v3

    mul-int/lit8 v3, v3, 0x4

    add-int/lit8 v3, v3, 0x2

    add-int/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 635
    :cond_0
    new-array v2, v0, [B

    .line 637
    div-int/lit8 v0, v0, 0x2

    int-to-long v3, v0

    invoke-direct {p0, v2, v1, v3, v4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v0

    const/16 v3, 0x325

    .line 638
    invoke-direct {p0, v2, v0, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v0

    .line 639
    array-length v3, p1

    invoke-direct {p0, v2, v0, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v0

    move v3, v1

    .line 640
    :goto_1
    array-length v4, p1

    if-ge v3, v4, :cond_1

    .line 641
    aget-object v4, p1, v3

    array-length v4, v4

    invoke-direct {p0, v2, v0, v4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    move v3, v1

    .line 643
    :goto_2
    array-length v4, p1

    if-ge v3, v4, :cond_3

    move v4, v1

    .line 644
    :goto_3
    aget-object v5, p1, v3

    array-length v6, v5

    if-ge v4, v6, :cond_2

    .line 645
    aget-object v5, v5, v4

    iget v5, v5, Lnet/arnx/wmf2svg/gdi/Point;->x:I

    invoke-direct {p0, v2, v0, v5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v0

    .line 646
    aget-object v5, p1, v3

    aget-object v5, v5, v4

    iget v5, v5, Lnet/arnx/wmf2svg/gdi/Point;->y:I

    invoke-direct {p0, v2, v0, v5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v0

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 649
    :cond_3
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public polygon([Lnet/arnx/wmf2svg/gdi/Point;)V
    .locals 4

    .line 605
    array-length v0, p1

    mul-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, 0x8

    new-array v1, v0, [B

    .line 607
    div-int/lit8 v0, v0, 0x2

    int-to-long v2, v0

    const/4 v0, 0x0

    invoke-direct {p0, v1, v0, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v2

    const/16 v3, 0x324

    .line 608
    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v2

    .line 609
    array-length v3, p1

    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v2

    .line 610
    :goto_0
    array-length v3, p1

    if-ge v0, v3, :cond_0

    .line 611
    aget-object v3, p1, v0

    iget v3, v3, Lnet/arnx/wmf2svg/gdi/Point;->x:I

    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v2

    .line 612
    aget-object v3, p1, v0

    iget v3, v3, Lnet/arnx/wmf2svg/gdi/Point;->y:I

    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 614
    :cond_0
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public polyline([Lnet/arnx/wmf2svg/gdi/Point;)V
    .locals 4

    .line 618
    array-length v0, p1

    mul-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, 0x8

    new-array v1, v0, [B

    .line 620
    div-int/lit8 v0, v0, 0x2

    int-to-long v2, v0

    const/4 v0, 0x0

    invoke-direct {p0, v1, v0, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v2

    const/16 v3, 0x325

    .line 621
    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v2

    .line 622
    array-length v3, p1

    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v2

    .line 623
    :goto_0
    array-length v3, p1

    if-ge v0, v3, :cond_0

    .line 624
    aget-object v3, p1, v0

    iget v3, v3, Lnet/arnx/wmf2svg/gdi/Point;->x:I

    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v2

    .line 625
    aget-object v3, p1, v0

    iget v3, v3, Lnet/arnx/wmf2svg/gdi/Point;->y:I

    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 627
    :cond_0
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public realizePalette()V
    .locals 4

    const/4 v0, 0x6

    .line 653
    new-array v0, v0, [B

    const/4 v1, 0x3

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 655
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x35

    .line 656
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    .line 657
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public rectangle(IIII)V
    .locals 4

    const/16 v0, 0xe

    .line 670
    new-array v0, v0, [B

    const/4 v1, 0x7

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 672
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x41b

    .line 673
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 674
    invoke-direct {p0, v0, v1, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 675
    invoke-direct {p0, v0, p4, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 676
    invoke-direct {p0, v0, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 677
    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 678
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public resizePalette(Lnet/arnx/wmf2svg/gdi/GdiPalette;)V
    .locals 4

    const/16 v0, 0x8

    .line 682
    new-array v0, v0, [B

    const/4 v1, 0x4

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 684
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x35

    .line 685
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 686
    check-cast p1, Lnet/arnx/wmf2svg/gdi/wmf/WmfPalette;

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfPalette;->getID()I

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    .line 687
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public restoreDC(I)V
    .locals 4

    const/16 v0, 0x8

    .line 661
    new-array v0, v0, [B

    const/4 v1, 0x4

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 663
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x127

    .line 664
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 665
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 666
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public roundRect(IIIIII)V
    .locals 4

    const/16 v0, 0x12

    .line 691
    new-array v0, v0, [B

    const/16 v1, 0x9

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 693
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x61c

    .line 694
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 695
    invoke-direct {p0, v0, v1, p6}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p6

    .line 696
    invoke-direct {p0, v0, p6, p5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p5

    .line 697
    invoke-direct {p0, v0, p5, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 698
    invoke-direct {p0, v0, p4, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 699
    invoke-direct {p0, v0, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 700
    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 701
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public scaleViewportExtEx(IIIILnet/arnx/wmf2svg/gdi/Size;)V
    .locals 8

    const/16 v0, 0xe

    .line 713
    new-array v0, v0, [B

    const/4 v1, 0x7

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 715
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x412

    .line 716
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 717
    invoke-direct {p0, v0, v1, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 718
    invoke-direct {p0, v0, v1, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 719
    invoke-direct {p0, v0, v1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 720
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 722
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 724
    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-object v7, p5

    invoke-virtual/range {v2 .. v7}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->scaleViewportExtEx(IIIILnet/arnx/wmf2svg/gdi/Size;)V

    return-void
.end method

.method public scaleWindowExtEx(IIIILnet/arnx/wmf2svg/gdi/Size;)V
    .locals 8

    const/16 v0, 0xe

    .line 728
    new-array v0, v0, [B

    const/4 v1, 0x7

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 730
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x410

    .line 731
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 732
    invoke-direct {p0, v0, v1, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 733
    invoke-direct {p0, v0, v1, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 734
    invoke-direct {p0, v0, v1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v1

    .line 735
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 737
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 739
    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-object v7, p5

    invoke-virtual/range {v2 .. v7}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->scaleWindowExtEx(IIIILnet/arnx/wmf2svg/gdi/Size;)V

    return-void
.end method

.method public selectClipRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;)V
    .locals 4

    const/16 v0, 0x8

    .line 743
    new-array v0, v0, [B

    const/4 v1, 0x4

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 745
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x12c

    .line 746
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 747
    check-cast p1, Lnet/arnx/wmf2svg/gdi/wmf/WmfRegion;

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfRegion;->getID()I

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    .line 748
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public selectObject(Lnet/arnx/wmf2svg/gdi/GdiObject;)V
    .locals 4

    const/16 v0, 0x8

    .line 752
    new-array v0, v0, [B

    const/4 v1, 0x4

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 754
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x12d

    .line 755
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 756
    move-object v2, p1

    check-cast v2, Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;->getID()I

    move-result v2

    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    .line 757
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 759
    instance-of v0, p1, Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;

    if-eqz v0, :cond_0

    .line 760
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    check-cast p1, Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->setBrush(Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;)V

    return-void

    .line 761
    :cond_0
    instance-of v0, p1, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;

    if-eqz v0, :cond_1

    .line 762
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    check-cast p1, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->setFont(Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;)V

    return-void

    .line 763
    :cond_1
    instance-of v0, p1, Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;

    if-eqz v0, :cond_2

    .line 764
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    check-cast p1, Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->setPen(Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;)V

    :cond_2
    return-void
.end method

.method public selectPalette(Lnet/arnx/wmf2svg/gdi/GdiPalette;Z)V
    .locals 4

    const/16 v0, 0x8

    .line 769
    new-array v0, v0, [B

    const/4 v1, 0x4

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 771
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x234

    .line 772
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 773
    invoke-direct {p0, v0, v1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 774
    check-cast p1, Lnet/arnx/wmf2svg/gdi/wmf/WmfPalette;

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfPalette;->getID()I

    move-result p1

    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    .line 775
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setBkColor(I)V
    .locals 4

    const/16 v0, 0xa

    .line 779
    new-array v0, v0, [B

    const/4 v1, 0x5

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 781
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x201

    .line 782
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 783
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt32([BII)I

    .line 784
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setBkMode(I)V
    .locals 4

    const/16 v0, 0x8

    .line 788
    new-array v0, v0, [B

    const/4 v1, 0x4

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 790
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x102

    .line 791
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 792
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 793
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setDIBitsToDevice(IIIIIIII[BI)V
    .locals 4

    .line 798
    array-length v0, p9

    array-length v1, p9

    rem-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x18

    new-array v1, v0, [B

    .line 800
    div-int/lit8 v0, v0, 0x2

    int-to-long v2, v0

    const/4 v0, 0x0

    invoke-direct {p0, v1, v0, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v2

    const/16 v3, 0xd33

    .line 801
    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v2

    .line 802
    invoke-direct {p0, v1, v2, p10}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result p10

    .line 803
    invoke-direct {p0, v1, p10, p8}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result p8

    .line 804
    invoke-direct {p0, v1, p8, p7}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result p7

    .line 805
    invoke-direct {p0, v1, p7, p6}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p6

    .line 806
    invoke-direct {p0, v1, p6, p5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p5

    .line 807
    invoke-direct {p0, v1, p5, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 808
    invoke-direct {p0, v1, p3, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 809
    invoke-direct {p0, v1, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 810
    invoke-direct {p0, v1, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p1

    .line 811
    invoke-direct {p0, v1, p1, p9}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setBytes([BI[B)I

    move-result p1

    .line 812
    array-length p2, p9

    rem-int/lit8 p2, p2, 0x2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_0

    invoke-direct {p0, v1, p1, v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    .line 813
    :cond_0
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setLayout(J)V
    .locals 4

    const/16 v0, 0xa

    .line 817
    new-array v0, v0, [B

    const/4 v1, 0x5

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 819
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x149

    .line 820
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 821
    invoke-direct {p0, v0, v1, p1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    .line 822
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setMapMode(I)V
    .locals 4

    const/16 v0, 0x8

    .line 826
    new-array v0, v0, [B

    const/4 v1, 0x4

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 828
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x103

    .line 829
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 830
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 831
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setMapperFlags(J)V
    .locals 4

    const/16 v0, 0xa

    .line 835
    new-array v0, v0, [B

    const/4 v1, 0x5

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 837
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x231

    .line 838
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 839
    invoke-direct {p0, v0, v1, p1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    .line 840
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setPaletteEntries(Lnet/arnx/wmf2svg/gdi/GdiPalette;I[I)V
    .locals 4

    .line 844
    array-length v0, p3

    mul-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, 0x6

    new-array v1, v0, [B

    .line 846
    div-int/lit8 v0, v0, 0x2

    int-to-long v2, v0

    const/4 v0, 0x0

    invoke-direct {p0, v1, v0, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v2

    const/16 v3, 0x37

    .line 847
    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v2

    .line 848
    check-cast p1, Lnet/arnx/wmf2svg/gdi/wmf/WmfPalette;

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfPalette;->getID()I

    move-result p1

    invoke-direct {p0, v1, v2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result p1

    .line 849
    array-length v2, p3

    invoke-direct {p0, v1, p1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result p1

    .line 850
    invoke-direct {p0, v1, p1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result p1

    .line 851
    :goto_0
    array-length p2, p3

    if-ge v0, p2, :cond_0

    .line 852
    aget p2, p3, v0

    invoke-direct {p0, v1, p1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt32([BII)I

    move-result p1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 854
    :cond_0
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setPixel(III)V
    .locals 4

    const/16 v0, 0xe

    .line 858
    new-array v0, v0, [B

    const/4 v1, 0x7

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 860
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x41f

    .line 861
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 862
    invoke-direct {p0, v0, v1, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt32([BII)I

    move-result p3

    .line 863
    invoke-direct {p0, v0, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 864
    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 865
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setPolyFillMode(I)V
    .locals 4

    const/16 v0, 0x8

    .line 869
    new-array v0, v0, [B

    const/4 v1, 0x4

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 871
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x106

    .line 872
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 873
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 874
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setROP2(I)V
    .locals 4

    const/16 v0, 0x8

    .line 887
    new-array v0, v0, [B

    const/4 v1, 0x4

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 889
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x104

    .line 890
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 891
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 892
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setRelAbs(I)V
    .locals 4

    const/16 v0, 0x8

    .line 878
    new-array v0, v0, [B

    const/4 v1, 0x4

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 880
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x105

    .line 881
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 882
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 883
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setStretchBltMode(I)V
    .locals 4

    const/16 v0, 0x8

    .line 896
    new-array v0, v0, [B

    const/4 v1, 0x4

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 898
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x107

    .line 899
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 900
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 901
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setTextAlign(I)V
    .locals 4

    const/16 v0, 0x8

    .line 905
    new-array v0, v0, [B

    const/4 v1, 0x4

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 907
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x12e

    .line 908
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 909
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 910
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 912
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->dc:Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->setTextAlign(I)V

    return-void
.end method

.method public setTextCharacterExtra(I)V
    .locals 4

    const/16 v0, 0x8

    .line 916
    new-array v0, v0, [B

    const/4 v1, 0x4

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 918
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x108

    .line 919
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 920
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 921
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setTextColor(I)V
    .locals 4

    const/16 v0, 0xa

    .line 925
    new-array v0, v0, [B

    const/4 v1, 0x5

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 927
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x209

    .line 928
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 929
    invoke-direct {p0, v0, v1, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt32([BII)I

    .line 930
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setTextJustification(II)V
    .locals 4

    const/16 v0, 0xa

    .line 934
    new-array v0, v0, [B

    const/4 v1, 0x5

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 936
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x209

    .line 937
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v1

    .line 938
    invoke-direct {p0, v0, v1, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 939
    invoke-direct {p0, v0, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 940
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setViewportExtEx(IILnet/arnx/wmf2svg/gdi/Size;)V
    .locals 3

    const/16 p3, 0xa

    .line 944
    new-array p3, p3, [B

    const/4 v0, 0x5

    int-to-long v0, v0

    const/4 v2, 0x0

    .line 946
    invoke-direct {p0, p3, v2, v0, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v0

    const/16 v1, 0x20e

    .line 947
    invoke-direct {p0, p3, v0, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v0

    .line 948
    invoke-direct {p0, p3, v0, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 949
    invoke-direct {p0, p3, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 950
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setViewportOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 3

    const/16 p3, 0xa

    .line 954
    new-array p3, p3, [B

    const/4 v0, 0x5

    int-to-long v0, v0

    const/4 v2, 0x0

    .line 956
    invoke-direct {p0, p3, v2, v0, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v0

    const/16 v1, 0x20d

    .line 957
    invoke-direct {p0, p3, v0, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v0

    .line 958
    invoke-direct {p0, p3, v0, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 959
    invoke-direct {p0, p3, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 960
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setWindowExtEx(IILnet/arnx/wmf2svg/gdi/Size;)V
    .locals 3

    const/16 p3, 0xa

    .line 964
    new-array p3, p3, [B

    const/4 v0, 0x5

    int-to-long v0, v0

    const/4 v2, 0x0

    .line 966
    invoke-direct {p0, p3, v2, v0, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v0

    const/16 v1, 0x20c

    .line 967
    invoke-direct {p0, p3, v0, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v0

    .line 968
    invoke-direct {p0, p3, v0, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 969
    invoke-direct {p0, p3, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 970
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setWindowOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 3

    const/16 p3, 0xa

    .line 974
    new-array p3, p3, [B

    const/4 v0, 0x5

    int-to-long v0, v0

    const/4 v2, 0x0

    .line 976
    invoke-direct {p0, p3, v2, v0, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v0

    const/16 v1, 0x20b

    .line 977
    invoke-direct {p0, p3, v0, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v0

    .line 978
    invoke-direct {p0, p3, v0, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 979
    invoke-direct {p0, p3, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 980
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public seveDC()V
    .locals 4

    const/4 v0, 0x6

    .line 705
    new-array v0, v0, [B

    const/4 v1, 0x3

    int-to-long v1, v1

    const/4 v3, 0x0

    .line 707
    invoke-direct {p0, v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v1

    const/16 v2, 0x1e

    .line 708
    invoke-direct {p0, v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    .line 709
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public stretchBlt([BIIIIIIIIJ)V
    .locals 4

    .line 985
    array-length v0, p1

    array-length v1, p1

    rem-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1a

    new-array v1, v0, [B

    .line 987
    div-int/lit8 v0, v0, 0x2

    int-to-long v2, v0

    const/4 v0, 0x0

    invoke-direct {p0, v1, v0, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v2

    const/16 v3, 0xb23

    .line 988
    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v2

    .line 989
    invoke-direct {p0, v1, v2, p10, p11}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result p10

    .line 990
    invoke-direct {p0, v1, p10, p9}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p9

    .line 991
    invoke-direct {p0, v1, p9, p8}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p8

    .line 992
    invoke-direct {p0, v1, p8, p7}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p7

    .line 993
    invoke-direct {p0, v1, p7, p6}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p6

    .line 994
    invoke-direct {p0, v1, p6, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 995
    invoke-direct {p0, v1, p4, p5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p4

    .line 996
    invoke-direct {p0, v1, p4, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 997
    invoke-direct {p0, v1, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 998
    invoke-direct {p0, v1, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setBytes([BI[B)I

    move-result p2

    .line 999
    array-length p1, p1

    rem-int/lit8 p1, p1, 0x2

    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    invoke-direct {p0, v1, p2, v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    .line 1000
    :cond_0
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public stretchDIBits(IIIIIIII[BIJ)V
    .locals 5

    .line 1005
    array-length v0, p9

    array-length v1, p9

    rem-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1a

    new-array v1, v0, [B

    .line 1007
    div-int/lit8 v0, v0, 0x2

    int-to-long v2, v0

    const/4 v0, 0x0

    invoke-direct {p0, v1, v0, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v2

    const/16 v3, 0xf43

    .line 1008
    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v2

    move-wide/from16 v3, p11

    .line 1009
    invoke-direct {p0, v1, v2, v3, v4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v2

    .line 1010
    invoke-direct {p0, v1, v2, p10}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v2

    .line 1011
    invoke-direct {p0, v1, v2, p8}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p8

    .line 1012
    invoke-direct {p0, v1, p8, p7}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p7

    .line 1013
    invoke-direct {p0, v1, p7, p6}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p6

    .line 1014
    invoke-direct {p0, v1, p6, p5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p5

    .line 1015
    invoke-direct {p0, v1, p5, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 1016
    invoke-direct {p0, v1, p3, p4}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p3

    .line 1017
    invoke-direct {p0, v1, p3, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 1018
    invoke-direct {p0, v1, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p1

    .line 1019
    invoke-direct {p0, v1, p1, p9}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setBytes([BI[B)I

    move-result p1

    .line 1020
    array-length p2, p9

    rem-int/lit8 p2, p2, 0x2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_0

    invoke-direct {p0, v1, p1, v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    .line 1021
    :cond_0
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public textOut(II[B)V
    .locals 4

    .line 1025
    array-length v0, p3

    add-int/lit8 v0, v0, 0xa

    array-length v1, p3

    rem-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    new-array v1, v0, [B

    .line 1027
    div-int/lit8 v0, v0, 0x2

    int-to-long v2, v0

    const/4 v0, 0x0

    invoke-direct {p0, v1, v0, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint32([BIJ)I

    move-result v2

    const/16 v3, 0x521

    .line 1028
    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setUint16([BII)I

    move-result v2

    .line 1029
    array-length v3, p3

    invoke-direct {p0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result v2

    .line 1030
    invoke-direct {p0, v1, v2, p3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setBytes([BI[B)I

    move-result v2

    .line 1031
    array-length p3, p3

    rem-int/lit8 p3, p3, 0x2

    const/4 v3, 0x1

    if-ne p3, v3, :cond_0

    invoke-direct {p0, v1, v2, v0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setByte([BII)I

    move-result v2

    .line 1032
    :cond_0
    invoke-direct {p0, v1, v2, p2}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    move-result p2

    .line 1033
    invoke-direct {p0, v1, p2, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->setInt16([BII)I

    .line 1034
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public write(Ljava/io/OutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->footer()V

    .line 50
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->placeableHeader:[B

    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 51
    :cond_0
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->header:[B

    if-eqz v0, :cond_1

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 53
    :cond_1
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfGdi;->records:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 54
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 55
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write([B)V

    goto :goto_0

    .line 57
    :cond_2
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    return-void
.end method
