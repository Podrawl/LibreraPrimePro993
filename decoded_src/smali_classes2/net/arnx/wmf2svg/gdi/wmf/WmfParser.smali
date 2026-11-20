.class public Lnet/arnx/wmf2svg/gdi/wmf/WmfParser;
.super Ljava/lang/Object;
.source "WmfParser.java"

# interfaces
.implements Lnet/arnx/wmf2svg/gdi/wmf/WmfConstants;


# static fields
.field private static log:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    const-class v0, Lnet/arnx/wmf2svg/gdi/wmf/WmfParser;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lnet/arnx/wmf2svg/gdi/wmf/WmfParser;->log:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public parse(Ljava/io/InputStream;Lnet/arnx/wmf2svg/gdi/Gdi;)V
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/arnx/wmf2svg/gdi/wmf/WmfParseException;
        }
    .end annotation

    .line 50
    :try_start_0
    new-instance v15, Lnet/arnx/wmf2svg/io/DataInput;

    new-instance v0, Ljava/io/BufferedInputStream;

    move-object/from16 v1, p1

    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-direct {v15, v0, v1}, Lnet/arnx/wmf2svg/io/DataInput;-><init>(Ljava/io/InputStream;Ljava/nio/ByteOrder;)V

    .line 55
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readUint32()J

    move-result-wide v0
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_1

    const-wide/32 v2, -0x65393229

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    .line 58
    :try_start_1
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    .line 59
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 60
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 61
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 62
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 63
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v5

    .line 64
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readUint32()J

    .line 65
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-object/from16 v0, p2

    .line 67
    invoke-interface/range {v0 .. v5}, Lnet/arnx/wmf2svg/gdi/Gdi;->placeableHeader(IIIII)V

    move-object v2, v0

    .line 69
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v0

    .line 70
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v1

    goto :goto_0

    :cond_0
    move-object/from16 v2, p2

    const-wide/32 v3, 0xffff

    and-long/2addr v3, v0

    long-to-int v3, v3

    const-wide/32 v4, -0x10000

    and-long/2addr v0, v4

    const/16 v4, 0x10

    shr-long/2addr v0, v4

    long-to-int v1, v0

    move v0, v3

    .line 76
    :goto_0
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    .line 77
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readUint32()J

    .line 78
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v3

    .line 79
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readUint32()J

    .line 80
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    const/4 v4, 0x1

    if-ne v0, v4, :cond_2a

    const/16 v0, 0x9

    if-ne v1, v0, :cond_2a

    .line 86
    invoke-interface {v2}, Lnet/arnx/wmf2svg/gdi/Gdi;->header()V

    .line 88
    new-array v0, v3, [Lnet/arnx/wmf2svg/gdi/GdiObject;

    .line 91
    :goto_1
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readUint32()J

    move-result-wide v5

    long-to-int v1, v5

    add-int/lit8 v5, v1, -0x3

    .line 92
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v6

    if-nez v6, :cond_1

    .line 725
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->close()V

    .line 727
    invoke-interface {v2}, Lnet/arnx/wmf2svg/gdi/Gdi;->footer()V

    return-void

    :cond_1
    const/4 v7, 0x0

    .line 98
    invoke-virtual {v15, v7}, Lnet/arnx/wmf2svg/io/DataInput;->setCount(I)V

    const/16 v8, 0x213

    if-eq v6, v8, :cond_27

    const/16 v8, 0x214

    const/4 v9, 0x0

    if-eq v6, v8, :cond_26

    const/16 v8, 0x324

    if-eq v6, v8, :cond_24

    const/16 v8, 0x325

    if-eq v6, v8, :cond_22

    const/16 v8, 0x415

    if-eq v6, v8, :cond_21

    const/16 v8, 0x416

    if-eq v6, v8, :cond_20

    const/16 v8, 0x418

    if-eq v6, v8, :cond_1f

    const/16 v8, 0x419

    if-eq v6, v8, :cond_1e

    const/16 v8, 0x61c

    if-eq v6, v8, :cond_1d

    const/16 v8, 0x61d

    if-eq v6, v8, :cond_1c

    sparse-switch v6, :sswitch_data_0

    packed-switch v6, :pswitch_data_0

    packed-switch v6, :pswitch_data_1

    packed-switch v6, :pswitch_data_2

    packed-switch v6, :pswitch_data_3

    .line 716
    sget-object v1, Lnet/arnx/wmf2svg/gdi/wmf/WmfParser;->log:Ljava/util/logging/Logger;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "unsuppored id find: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " (size="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, ")"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    goto :goto_3

    .line 691
    :pswitch_0
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v1

    .line 692
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readInt32()I

    move-result v6

    .line 693
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v8

    move v9, v7

    :goto_2
    if-ge v9, v3, :cond_3

    .line 695
    aget-object v10, v0, v9

    if-nez v10, :cond_2

    .line 696
    invoke-interface {v2, v1, v6, v8}, Lnet/arnx/wmf2svg/gdi/Gdi;->createBrushIndirect(III)Lnet/arnx/wmf2svg/gdi/GdiBrush;

    move-result-object v1

    aput-object v1, v0, v9

    goto :goto_3

    :cond_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_3
    :goto_3
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    goto/16 :goto_1d

    .line 663
    :pswitch_1
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 664
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    move v6, v3

    .line 665
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 666
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v8

    move v9, v5

    .line 667
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v5

    .line 668
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readByte()I

    move-result v10

    if-ne v10, v4, :cond_4

    move v10, v6

    move v6, v4

    goto :goto_4

    :cond_4
    move v10, v6

    move v6, v7

    .line 669
    :goto_4
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readByte()I

    move-result v11

    if-ne v11, v4, :cond_5

    move v11, v7

    move v7, v4

    goto :goto_5

    :cond_5
    move v11, v7

    .line 670
    :goto_5
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readByte()I

    move-result v12

    if-ne v12, v4, :cond_6

    move v12, v4

    move v4, v8

    move v8, v12

    goto :goto_6

    :cond_6
    move v12, v4

    move v4, v8

    move v8, v11

    :goto_6
    move v13, v9

    .line 671
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readByte()I

    move-result v9

    move v14, v10

    .line 672
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readByte()I

    move-result v10

    move/from16 v16, v11

    .line 673
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readByte()I

    move-result v11

    move/from16 v17, v12

    .line 674
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readByte()I

    move-result v12

    move/from16 v18, v13

    .line 675
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->readByte()I

    move-result v13

    mul-int/lit8 v19, v18, 0x2

    .line 676
    invoke-virtual {v15}, Lnet/arnx/wmf2svg/io/DataInput;->getCount()I

    move-result v20

    move-object/from16 p1, v0

    sub-int v0, v19, v20

    invoke-virtual {v15, v0}, Lnet/arnx/wmf2svg/io/DataInput;->readBytes(I)[B

    move-result-object v0

    move-object/from16 v17, v15

    move/from16 v19, v18

    move-object/from16 v18, p1

    move v15, v14

    move-object v14, v0

    move-object/from16 v0, p2

    .line 678
    invoke-interface/range {v0 .. v14}, Lnet/arnx/wmf2svg/gdi/Gdi;->createFontIndirect(IIIIIZZZIIIII[B)Lnet/arnx/wmf2svg/gdi/GdiFont;

    move-result-object v1

    move/from16 v7, v16

    :goto_7
    if-ge v7, v15, :cond_a

    .line 683
    aget-object v2, v18, v7

    if-nez v2, :cond_7

    .line 684
    aput-object v1, v18, v7

    goto/16 :goto_9

    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    :pswitch_2
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 650
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v1

    .line 651
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 652
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    .line 653
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt32()I

    move-result v3

    move/from16 v7, v16

    :goto_8
    if-ge v7, v15, :cond_a

    .line 655
    aget-object v4, v18, v7

    if-nez v4, :cond_8

    .line 656
    invoke-interface {v0, v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/Gdi;->createPenIndirect(III)Lnet/arnx/wmf2svg/gdi/GdiPen;

    move-result-object v1

    aput-object v1, v18, v7

    goto/16 :goto_9

    :cond_8
    add-int/lit8 v7, v7, 0x1

    goto :goto_8

    :pswitch_3
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 277
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 278
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 279
    invoke-interface {v0, v2, v1, v9}, Lnet/arnx/wmf2svg/gdi/Gdi;->offsetWindowOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    goto/16 :goto_9

    :pswitch_4
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 271
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 272
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 273
    invoke-interface {v0, v2, v1, v9}, Lnet/arnx/wmf2svg/gdi/Gdi;->setViewportExtEx(IILnet/arnx/wmf2svg/gdi/Size;)V

    goto/16 :goto_9

    :pswitch_5
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 265
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 266
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 267
    invoke-interface {v0, v2, v1, v9}, Lnet/arnx/wmf2svg/gdi/Gdi;->setViewportOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    goto/16 :goto_9

    :pswitch_6
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 259
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 260
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 261
    invoke-interface {v0, v2, v1, v9}, Lnet/arnx/wmf2svg/gdi/Gdi;->setWindowExtEx(IILnet/arnx/wmf2svg/gdi/Size;)V

    goto/16 :goto_9

    :pswitch_7
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 253
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 254
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 255
    invoke-interface {v0, v2, v1, v9}, Lnet/arnx/wmf2svg/gdi/Gdi;->setWindowOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    goto/16 :goto_9

    :pswitch_8
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 247
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 248
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 249
    invoke-interface {v0, v2, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->setTextJustification(II)V

    goto/16 :goto_9

    :pswitch_9
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 183
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt32()I

    move-result v1

    .line 184
    invoke-interface {v0, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->setTextColor(I)V

    goto/16 :goto_9

    :pswitch_a
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 472
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 473
    invoke-interface {v0, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->setTextAlign(I)V

    goto/16 :goto_9

    :pswitch_b
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 467
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v1

    .line 468
    aget-object v1, v18, v1

    invoke-interface {v0, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->selectObject(Lnet/arnx/wmf2svg/gdi/GdiObject;)V

    goto/16 :goto_9

    :pswitch_c
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 461
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v1

    if-lez v1, :cond_9

    .line 462
    aget-object v1, v18, v1

    move-object v9, v1

    check-cast v9, Lnet/arnx/wmf2svg/gdi/GdiRegion;

    .line 463
    :cond_9
    invoke-interface {v0, v9}, Lnet/arnx/wmf2svg/gdi/Gdi;->selectClipRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;)V

    goto/16 :goto_9

    :pswitch_d
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 456
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v1

    .line 457
    aget-object v1, v18, v1

    check-cast v1, Lnet/arnx/wmf2svg/gdi/GdiRegion;

    invoke-interface {v0, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->paintRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;)V

    goto/16 :goto_9

    :pswitch_e
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 451
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v1

    .line 452
    aget-object v1, v18, v1

    check-cast v1, Lnet/arnx/wmf2svg/gdi/GdiRegion;

    invoke-interface {v0, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->invertRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;)V

    goto/16 :goto_9

    :pswitch_f
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 146
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 147
    invoke-interface {v0, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->setTextCharacterExtra(I)V

    goto/16 :goto_9

    :pswitch_10
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 141
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 142
    invoke-interface {v0, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->setStretchBltMode(I)V

    goto/16 :goto_9

    :pswitch_11
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 136
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 137
    invoke-interface {v0, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->setPolyFillMode(I)V

    goto :goto_9

    :pswitch_12
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 131
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 132
    invoke-interface {v0, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->setRelAbs(I)V

    goto :goto_9

    :pswitch_13
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 126
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 127
    invoke-interface {v0, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->setROP2(I)V

    goto :goto_9

    :pswitch_14
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 121
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 122
    invoke-interface {v0, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->setMapMode(I)V

    goto :goto_9

    :pswitch_15
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 116
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 117
    invoke-interface {v0, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->setBkMode(I)V

    :cond_a
    :goto_9
    move-object/from16 v13, v17

    :goto_a
    const/4 v12, 0x1

    goto/16 :goto_1d

    :sswitch_0
    move-object/from16 v18, v0

    move-object v0, v2

    move/from16 v19, v5

    move/from16 v16, v7

    move-object/from16 v17, v15

    move v15, v3

    .line 601
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readUint32()J

    move-result-wide v11

    .line 602
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v10

    .line 603
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v8

    .line 604
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v7

    .line 605
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v6

    .line 606
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v5

    .line 607
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 608
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 609
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 610
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    mul-int/lit8 v9, v19, 0x2

    .line 612
    invoke-virtual/range {v17 .. v17}, Lnet/arnx/wmf2svg/io/DataInput;->getCount()I

    move-result v13

    sub-int/2addr v9, v13

    move-object/from16 v13, v17

    invoke-virtual {v13, v9}, Lnet/arnx/wmf2svg/io/DataInput;->readBytes(I)[B

    move-result-object v9

    .line 614
    invoke-interface/range {v0 .. v12}, Lnet/arnx/wmf2svg/gdi/Gdi;->stretchDIBits(IIIIIIII[BIJ)V

    goto/16 :goto_b

    :sswitch_1
    move-object/from16 v18, v0

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 545
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v10

    .line 546
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v8

    .line 547
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v7

    .line 548
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v6

    .line 549
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v5

    .line 550
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 551
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 552
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 553
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    mul-int/lit8 v0, v19, 0x2

    .line 555
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->getCount()I

    move-result v9

    sub-int/2addr v0, v9

    invoke-virtual {v13, v0}, Lnet/arnx/wmf2svg/io/DataInput;->readBytes(I)[B

    move-result-object v9

    move-object/from16 v0, p2

    .line 557
    invoke-interface/range {v0 .. v10}, Lnet/arnx/wmf2svg/gdi/Gdi;->setDIBitsToDevice(IIIIIIII[BI)V

    goto/16 :goto_b

    :sswitch_2
    move-object/from16 v18, v0

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 585
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint32()J

    move-result-wide v10

    .line 586
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v9

    .line 587
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v8

    .line 588
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v6

    .line 589
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v7

    .line 590
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v5

    .line 591
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 592
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 593
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    mul-int/lit8 v0, v19, 0x2

    .line 595
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->getCount()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {v13, v0}, Lnet/arnx/wmf2svg/io/DataInput;->readBytes(I)[B

    move-result-object v1

    move-object/from16 v0, p2

    .line 597
    invoke-interface/range {v0 .. v11}, Lnet/arnx/wmf2svg/gdi/Gdi;->dibStretchBlt([BIIIIIIIIJ)V

    goto :goto_b

    :sswitch_3
    move-object/from16 v18, v0

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 430
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint32()J

    move-result-wide v10

    .line 431
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v9

    .line 432
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v8

    .line 433
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v7

    .line 434
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v6

    .line 435
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v5

    .line 436
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 437
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 438
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    mul-int/lit8 v0, v19, 0x2

    .line 440
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->getCount()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {v13, v0}, Lnet/arnx/wmf2svg/io/DataInput;->readBytes(I)[B

    move-result-object v1

    move-object/from16 v0, p2

    .line 442
    invoke-interface/range {v0 .. v11}, Lnet/arnx/wmf2svg/gdi/Gdi;->stretchBlt([BIIIIIIIIJ)V

    :goto_b
    move-object/from16 v0, p2

    goto/16 :goto_a

    :sswitch_4
    move-object/from16 v18, v0

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 517
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    move v0, v1

    .line 518
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 519
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 520
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v4

    add-int/lit8 v5, v0, -0x7

    and-int/lit8 v6, v4, 0x6

    if-lez v6, :cond_b

    .line 525
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v5

    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v6

    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v7

    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v8

    filled-new-array {v5, v6, v7, v8}, [I

    move-result-object v5

    add-int/lit8 v0, v0, -0xb

    move-object/from16 v21, v5

    move v5, v0

    move v0, v4

    move-object/from16 v4, v21

    goto :goto_c

    :cond_b
    move v0, v4

    move-object v4, v9

    .line 528
    :goto_c
    invoke-virtual {v13, v3}, Lnet/arnx/wmf2svg/io/DataInput;->readBytes(I)[B

    move-result-object v6

    .line 529
    rem-int/lit8 v7, v3, 0x2

    const/4 v12, 0x1

    if-ne v7, v12, :cond_c

    .line 530
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readByte()I

    :cond_c
    add-int/lit8 v3, v3, 0x1

    .line 532
    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v5, v3

    if-lez v5, :cond_d

    .line 536
    new-array v9, v5, [I

    move/from16 v7, v16

    :goto_d
    if-ge v7, v5, :cond_d

    .line 538
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    aput v3, v9, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_d

    :cond_d
    move v3, v0

    move-object v5, v6

    move-object v6, v9

    move-object/from16 v0, p2

    .line 541
    invoke-interface/range {v0 .. v6}, Lnet/arnx/wmf2svg/gdi/Gdi;->extTextOut(III[I[B[I)V

    goto/16 :goto_14

    :sswitch_5
    move-object/from16 v18, v0

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 563
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint32()J

    move-result-wide v8

    .line 564
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v7

    .line 565
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v6

    .line 566
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v0

    if-nez v0, :cond_e

    .line 568
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v0

    move v4, v12

    goto :goto_e

    :cond_e
    move/from16 v4, v16

    :goto_e
    move v5, v0

    .line 571
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v0

    .line 572
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 573
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    if-eqz v4, :cond_f

    const/4 v1, 0x0

    move v4, v0

    move-object/from16 v0, p2

    .line 576
    invoke-interface/range {v0 .. v9}, Lnet/arnx/wmf2svg/gdi/Gdi;->dibBitBlt([BIIIIIIJ)V

    goto/16 :goto_14

    :cond_f
    move v4, v0

    mul-int/lit8 v0, v19, 0x2

    .line 578
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->getCount()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {v13, v0}, Lnet/arnx/wmf2svg/io/DataInput;->readBytes(I)[B

    move-result-object v1

    move-object/from16 v0, p2

    .line 580
    invoke-interface/range {v0 .. v9}, Lnet/arnx/wmf2svg/gdi/Gdi;->dibBitBlt([BIIIIIIJ)V

    goto/16 :goto_14

    :sswitch_6
    move-object/from16 v18, v0

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 501
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint32()J

    move-result-wide v8

    .line 502
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v7

    .line 503
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v6

    .line 504
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v5

    .line 505
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 506
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 507
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    mul-int/lit8 v0, v19, 0x2

    .line 509
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->getCount()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {v13, v0}, Lnet/arnx/wmf2svg/io/DataInput;->readBytes(I)[B

    move-result-object v1

    move-object/from16 v0, p2

    .line 511
    invoke-interface/range {v0 .. v9}, Lnet/arnx/wmf2svg/gdi/Gdi;->bitBlt([BIIIIIIJ)V

    goto/16 :goto_14

    :sswitch_7
    move-object/from16 v18, v0

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 489
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v8

    .line 490
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v7

    .line 491
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v6

    .line 492
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v5

    .line 493
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 494
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 495
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 496
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    move-object/from16 v0, p2

    .line 497
    invoke-interface/range {v0 .. v8}, Lnet/arnx/wmf2svg/gdi/Gdi;->chord(IIIIIIII)V

    goto/16 :goto_14

    :sswitch_8
    move-object/from16 v18, v0

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 418
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v8

    .line 419
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v7

    .line 420
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v6

    .line 421
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v5

    .line 422
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 423
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 424
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 425
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    move-object/from16 v0, p2

    .line 426
    invoke-interface/range {v0 .. v8}, Lnet/arnx/wmf2svg/gdi/Gdi;->pie(IIIIIIII)V

    goto/16 :goto_14

    :sswitch_9
    move-object/from16 v18, v0

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 477
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v8

    .line 478
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v7

    .line 479
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v6

    .line 480
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v5

    .line 481
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 482
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 483
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 484
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    move-object/from16 v0, p2

    .line 485
    invoke-interface/range {v0 .. v8}, Lnet/arnx/wmf2svg/gdi/Gdi;->arc(IIIIIIII)V

    goto/16 :goto_1d

    :sswitch_a
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 703
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 704
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 705
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 706
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    move/from16 v7, v16

    :goto_f
    if-ge v7, v15, :cond_28

    .line 708
    aget-object v5, v18, v7

    if-nez v5, :cond_10

    .line 709
    invoke-interface {v0, v4, v3, v2, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->createRectRgn(IIII)Lnet/arnx/wmf2svg/gdi/GdiRegion;

    move-result-object v1

    aput-object v1, v18, v7

    goto/16 :goto_1d

    :cond_10
    add-int/lit8 v7, v7, 0x1

    goto :goto_f

    :sswitch_b
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    mul-int/lit8 v5, v19, 0x2

    .line 446
    invoke-virtual {v13, v5}, Lnet/arnx/wmf2svg/io/DataInput;->readBytes(I)[B

    move-result-object v1

    .line 447
    invoke-interface {v0, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->escape([B)V

    goto/16 :goto_1d

    :sswitch_c
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 372
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v1

    .line 373
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt32()I

    move-result v2

    .line 374
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 375
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 376
    invoke-interface {v0, v4, v3, v2, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->extFloodFill(IIII)V

    goto/16 :goto_1d

    :sswitch_d
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 359
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    new-array v2, v1, [[Lnet/arnx/wmf2svg/gdi/Point;

    move/from16 v7, v16

    :goto_10
    if-ge v7, v1, :cond_11

    .line 361
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    new-array v3, v3, [Lnet/arnx/wmf2svg/gdi/Point;

    aput-object v3, v2, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_10

    :cond_11
    move/from16 v7, v16

    :goto_11
    if-ge v7, v1, :cond_13

    move/from16 v3, v16

    .line 364
    :goto_12
    aget-object v4, v2, v7

    array-length v5, v4

    if-ge v3, v5, :cond_12

    .line 365
    new-instance v5, Lnet/arnx/wmf2svg/gdi/Point;

    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v6

    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v8

    invoke-direct {v5, v6, v8}, Lnet/arnx/wmf2svg/gdi/Point;-><init>(II)V

    aput-object v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_12
    add-int/lit8 v7, v7, 0x1

    goto :goto_11

    .line 368
    :cond_13
    invoke-interface {v0, v2}, Lnet/arnx/wmf2svg/gdi/Gdi;->polyPolygon([[Lnet/arnx/wmf2svg/gdi/Point;)V

    goto/16 :goto_1d

    :sswitch_e
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 348
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 349
    invoke-virtual {v13, v1}, Lnet/arnx/wmf2svg/io/DataInput;->readBytes(I)[B

    move-result-object v2

    .line 350
    rem-int/lit8 v1, v1, 0x2

    if-ne v1, v12, :cond_14

    .line 351
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readByte()I

    .line 353
    :cond_14
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 354
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 355
    invoke-interface {v0, v3, v1, v2}, Lnet/arnx/wmf2svg/gdi/Gdi;->textOut(II[B)V

    goto/16 :goto_1d

    :sswitch_f
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 338
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v1

    new-array v2, v1, [I

    .line 339
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v3

    .line 340
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v4

    move/from16 v7, v16

    :goto_13
    if-ge v7, v1, :cond_15

    .line 342
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt32()I

    move-result v5

    aput v5, v2, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_13

    .line 344
    :cond_15
    aget-object v1, v18, v4

    check-cast v1, Lnet/arnx/wmf2svg/gdi/GdiPalette;

    invoke-interface {v0, v1, v3, v2}, Lnet/arnx/wmf2svg/gdi/Gdi;->animatePalette(Lnet/arnx/wmf2svg/gdi/GdiPalette;I[I)V

    goto/16 :goto_1d

    :sswitch_10
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 330
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 331
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 332
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v3

    .line 333
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v4

    .line 334
    aget-object v4, v18, v4

    check-cast v4, Lnet/arnx/wmf2svg/gdi/GdiRegion;

    aget-object v3, v18, v3

    check-cast v3, Lnet/arnx/wmf2svg/gdi/GdiBrush;

    invoke-interface {v0, v4, v3, v2, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->frameRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;Lnet/arnx/wmf2svg/gdi/GdiBrush;II)V

    goto/16 :goto_1d

    :sswitch_11
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 388
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt32()I

    move-result v1

    .line 389
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 390
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 391
    invoke-interface {v0, v3, v2, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->setPixel(III)V

    goto/16 :goto_1d

    :sswitch_12
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 380
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 381
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 382
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 383
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 384
    invoke-interface {v0, v4, v3, v2, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->rectangle(IIII)V

    goto/16 :goto_1d

    :sswitch_13
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 291
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 292
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 293
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 294
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    const/4 v5, 0x0

    .line 295
    invoke-interface/range {v0 .. v5}, Lnet/arnx/wmf2svg/gdi/Gdi;->scaleViewportExtEx(IIIILnet/arnx/wmf2svg/gdi/Size;)V

    :goto_14
    move-object/from16 v0, p2

    goto/16 :goto_1d

    :sswitch_14
    move-object/from16 v18, v0

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 283
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 284
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 285
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 286
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    const/4 v5, 0x0

    move-object/from16 v0, p2

    .line 287
    invoke-interface/range {v0 .. v5}, Lnet/arnx/wmf2svg/gdi/Gdi;->scaleWindowExtEx(IIIILnet/arnx/wmf2svg/gdi/Size;)V

    goto/16 :goto_1d

    :sswitch_15
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 223
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    if-eqz v1, :cond_16

    move v4, v12

    goto :goto_15

    :cond_16
    move/from16 v4, v16

    :goto_15
    mul-int/lit8 v5, v19, 0x2

    .line 224
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->getCount()I

    move-result v1

    sub-int/2addr v5, v1

    if-lez v5, :cond_28

    .line 225
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v1

    .line 226
    aget-object v1, v18, v1

    check-cast v1, Lnet/arnx/wmf2svg/gdi/GdiPalette;

    invoke-interface {v0, v1, v4}, Lnet/arnx/wmf2svg/gdi/Gdi;->selectPalette(Lnet/arnx/wmf2svg/gdi/GdiPalette;Z)V

    goto/16 :goto_1d

    :sswitch_16
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 218
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint32()J

    move-result-wide v1

    .line 219
    invoke-interface {v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/Gdi;->setMapperFlags(J)V

    goto/16 :goto_1d

    :sswitch_17
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 212
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v1

    .line 213
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v2

    .line 214
    aget-object v2, v18, v2

    check-cast v2, Lnet/arnx/wmf2svg/gdi/GdiRegion;

    aget-object v1, v18, v1

    check-cast v1, Lnet/arnx/wmf2svg/gdi/GdiBrush;

    invoke-interface {v0, v2, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->fillRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;Lnet/arnx/wmf2svg/gdi/GdiBrush;)V

    goto/16 :goto_1d

    :sswitch_18
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 206
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 207
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 208
    invoke-interface {v0, v2, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->offsetClipRgn(II)V

    goto/16 :goto_1d

    :sswitch_19
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 188
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 189
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 190
    invoke-interface {v0, v2, v1, v9}, Lnet/arnx/wmf2svg/gdi/Gdi;->offsetViewportOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    goto/16 :goto_1d

    :sswitch_1a
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 178
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt32()I

    move-result v1

    .line 179
    invoke-interface {v0, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->setBkColor(I)V

    goto/16 :goto_1d

    :sswitch_1b
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    mul-int/lit8 v5, v19, 0x2

    .line 639
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->getCount()I

    move-result v1

    sub-int/2addr v5, v1

    invoke-virtual {v13, v5}, Lnet/arnx/wmf2svg/io/DataInput;->readBytes(I)[B

    move-result-object v1

    move/from16 v7, v16

    :goto_16
    if-ge v7, v15, :cond_28

    .line 642
    aget-object v2, v18, v7

    if-nez v2, :cond_17

    .line 643
    invoke-interface {v0, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->createPatternBrush([B)Lnet/arnx/wmf2svg/gdi/GdiPatternBrush;

    move-result-object v1

    aput-object v1, v18, v7

    goto/16 :goto_1d

    :cond_17
    add-int/lit8 v7, v7, 0x1

    goto :goto_16

    :sswitch_1c
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 618
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v1

    .line 619
    aget-object v2, v18, v1

    invoke-interface {v0, v2}, Lnet/arnx/wmf2svg/gdi/Gdi;->deleteObject(Lnet/arnx/wmf2svg/gdi/GdiObject;)V

    .line 620
    aput-object v9, v18, v1

    goto/16 :goto_1d

    :sswitch_1d
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 173
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint32()J

    move-result-wide v1

    .line 174
    invoke-interface {v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/Gdi;->setLayout(J)V

    goto/16 :goto_1d

    :sswitch_1e
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 161
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt32()I

    move-result v1

    mul-int/lit8 v5, v19, 0x2

    .line 162
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->getCount()I

    move-result v2

    sub-int/2addr v5, v2

    invoke-virtual {v13, v5}, Lnet/arnx/wmf2svg/io/DataInput;->readBytes(I)[B

    move-result-object v2

    move/from16 v7, v16

    :goto_17
    if-ge v7, v15, :cond_28

    .line 165
    aget-object v3, v18, v7

    if-nez v3, :cond_18

    .line 166
    invoke-interface {v0, v2, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->dibCreatePatternBrush([BI)Lnet/arnx/wmf2svg/gdi/GdiPatternBrush;

    move-result-object v1

    aput-object v1, v18, v7

    goto/16 :goto_1d

    :cond_18
    add-int/lit8 v7, v7, 0x1

    goto :goto_17

    :sswitch_1f
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 156
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v1

    .line 157
    aget-object v1, v18, v1

    check-cast v1, Lnet/arnx/wmf2svg/gdi/GdiPalette;

    invoke-interface {v0, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->resizePalette(Lnet/arnx/wmf2svg/gdi/GdiPalette;)V

    goto/16 :goto_1d

    :sswitch_20
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 151
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 152
    invoke-interface {v0, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->restoreDC(I)V

    goto/16 :goto_1d

    :sswitch_21
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 624
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v1

    .line 625
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v2

    new-array v3, v2, [I

    move/from16 v7, v16

    :goto_18
    if-ge v7, v2, :cond_19

    .line 627
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt32()I

    move-result v4

    aput v4, v3, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_18

    :cond_19
    move/from16 v7, v16

    :goto_19
    if-ge v7, v15, :cond_28

    .line 631
    aget-object v2, v18, v7

    if-nez v2, :cond_1a

    .line 632
    invoke-interface {v0, v1, v3}, Lnet/arnx/wmf2svg/gdi/Gdi;->createPalette(I[I)Lnet/arnx/wmf2svg/gdi/GdiPalette;

    move-result-object v1

    aput-object v1, v18, v7

    goto/16 :goto_1d

    :cond_1a
    add-int/lit8 v7, v7, 0x1

    goto :goto_19

    :sswitch_22
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 106
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v1

    new-array v2, v1, [I

    .line 107
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v3

    .line 108
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint16()I

    move-result v4

    move/from16 v7, v16

    :goto_1a
    if-ge v7, v1, :cond_1b

    .line 110
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt32()I

    move-result v5

    aput v5, v2, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_1a

    .line 112
    :cond_1b
    aget-object v1, v18, v4

    check-cast v1, Lnet/arnx/wmf2svg/gdi/GdiPalette;

    invoke-interface {v0, v1, v3, v2}, Lnet/arnx/wmf2svg/gdi/Gdi;->setPaletteEntries(Lnet/arnx/wmf2svg/gdi/GdiPalette;I[I)V

    goto/16 :goto_1d

    :sswitch_23
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 102
    invoke-interface {v0}, Lnet/arnx/wmf2svg/gdi/Gdi;->realizePalette()V

    goto/16 :goto_1d

    :sswitch_24
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 414
    invoke-interface {v0}, Lnet/arnx/wmf2svg/gdi/Gdi;->seveDC()V

    goto/16 :goto_1d

    :cond_1c
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 405
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readUint32()J

    move-result-wide v5

    .line 406
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 407
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 408
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 409
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 410
    invoke-interface/range {v0 .. v6}, Lnet/arnx/wmf2svg/gdi/Gdi;->patBlt(IIIIJ)V

    goto/16 :goto_14

    :cond_1d
    move-object/from16 v18, v0

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 395
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v6

    .line 396
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v5

    .line 397
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 398
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 399
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 400
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    move-object/from16 v0, p2

    .line 401
    invoke-interface/range {v0 .. v6}, Lnet/arnx/wmf2svg/gdi/Gdi;->roundRect(IIIIII)V

    goto/16 :goto_1d

    :cond_1e
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 323
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt32()I

    move-result v1

    .line 324
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 325
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 326
    invoke-interface {v0, v3, v2, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->floodFill(III)V

    goto/16 :goto_1d

    :cond_1f
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 315
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 316
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 317
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 318
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 319
    invoke-interface {v0, v4, v3, v2, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->ellipse(IIII)V

    goto/16 :goto_1d

    :cond_20
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 307
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 308
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 309
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 310
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 311
    invoke-interface {v0, v4, v3, v2, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->intersectClipRect(IIII)V

    goto/16 :goto_1d

    :cond_21
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 299
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 300
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 301
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v3

    .line 302
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    .line 303
    invoke-interface {v0, v4, v3, v2, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->excludeClipRect(IIII)I

    goto/16 :goto_1d

    :cond_22
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 239
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    new-array v2, v1, [Lnet/arnx/wmf2svg/gdi/Point;

    move/from16 v7, v16

    :goto_1b
    if-ge v7, v1, :cond_23

    .line 241
    new-instance v3, Lnet/arnx/wmf2svg/gdi/Point;

    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v5

    invoke-direct {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/Point;-><init>(II)V

    aput-object v3, v2, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_1b

    .line 243
    :cond_23
    invoke-interface {v0, v2}, Lnet/arnx/wmf2svg/gdi/Gdi;->polyline([Lnet/arnx/wmf2svg/gdi/Point;)V

    goto/16 :goto_1d

    :cond_24
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 231
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    new-array v2, v1, [Lnet/arnx/wmf2svg/gdi/Point;

    move/from16 v7, v16

    :goto_1c
    if-ge v7, v1, :cond_25

    .line 233
    new-instance v3, Lnet/arnx/wmf2svg/gdi/Point;

    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v4

    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v5

    invoke-direct {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/Point;-><init>(II)V

    aput-object v3, v2, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_1c

    .line 235
    :cond_25
    invoke-interface {v0, v2}, Lnet/arnx/wmf2svg/gdi/Gdi;->polygon([Lnet/arnx/wmf2svg/gdi/Point;)V

    goto :goto_1d

    :cond_26
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 200
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 201
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 202
    invoke-interface {v0, v2, v1, v9}, Lnet/arnx/wmf2svg/gdi/Gdi;->moveToEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    goto :goto_1d

    :cond_27
    move-object/from16 v18, v0

    move-object v0, v2

    move v12, v4

    move/from16 v19, v5

    move/from16 v16, v7

    move-object v13, v15

    move v15, v3

    .line 194
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v1

    .line 195
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readInt16()I

    move-result v2

    .line 196
    invoke-interface {v0, v2, v1}, Lnet/arnx/wmf2svg/gdi/Gdi;->lineTo(II)V

    :cond_28
    :goto_1d
    mul-int/lit8 v5, v19, 0x2

    .line 720
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->getCount()I

    move-result v1

    sub-int/2addr v5, v1

    move/from16 v7, v16

    :goto_1e
    if-ge v7, v5, :cond_29

    .line 722
    invoke-virtual {v13}, Lnet/arnx/wmf2svg/io/DataInput;->readByte()I

    add-int/lit8 v7, v7, 0x1

    goto :goto_1e

    :cond_29
    move-object v2, v0

    move v4, v12

    move v3, v15

    move-object/from16 v0, v18

    move-object v15, v13

    goto/16 :goto_1

    .line 83
    :cond_2a
    new-instance v0, Lnet/arnx/wmf2svg/gdi/wmf/WmfParseException;

    const-string v1, "invalid file format."

    invoke-direct {v0, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfParseException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    return-void

    .line 729
    :catch_1
    new-instance v0, Lnet/arnx/wmf2svg/gdi/wmf/WmfParseException;

    const-string v1, "input file size is zero."

    invoke-direct {v0, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfParseException;-><init>(Ljava/lang/String;)V

    throw v0

    :sswitch_data_0
    .sparse-switch
        0x1e -> :sswitch_24
        0x35 -> :sswitch_23
        0x37 -> :sswitch_22
        0xf7 -> :sswitch_21
        0x127 -> :sswitch_20
        0x139 -> :sswitch_1f
        0x142 -> :sswitch_1e
        0x149 -> :sswitch_1d
        0x1f0 -> :sswitch_1c
        0x1f9 -> :sswitch_1b
        0x201 -> :sswitch_1a
        0x211 -> :sswitch_19
        0x220 -> :sswitch_18
        0x228 -> :sswitch_17
        0x231 -> :sswitch_16
        0x234 -> :sswitch_15
        0x410 -> :sswitch_14
        0x412 -> :sswitch_13
        0x41b -> :sswitch_12
        0x41f -> :sswitch_11
        0x429 -> :sswitch_10
        0x436 -> :sswitch_f
        0x521 -> :sswitch_e
        0x538 -> :sswitch_d
        0x548 -> :sswitch_c
        0x626 -> :sswitch_b
        0x6ff -> :sswitch_a
        0x817 -> :sswitch_9
        0x81a -> :sswitch_8
        0x830 -> :sswitch_7
        0x922 -> :sswitch_6
        0x940 -> :sswitch_5
        0xa32 -> :sswitch_4
        0xb23 -> :sswitch_3
        0xb41 -> :sswitch_2
        0xd33 -> :sswitch_1
        0xf43 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x102
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x12a
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x209
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x2fa
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
