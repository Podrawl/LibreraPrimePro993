.class public Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;
.super Ljava/lang/Object;
.source "SvgGdi.java"

# interfaces
.implements Lnet/arnx/wmf2svg/gdi/Gdi;


# static fields
.field private static log:Ljava/util/logging/Logger;


# instance fields
.field private brushNo:I

.field private buffer:Ljava/lang/StringBuffer;

.field private clipPathNo:I

.field private compatible:Z

.field private dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

.field private defaultBrush:Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

.field private defaultFont:Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

.field private defaultPen:Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

.field private defsNode:Lorg/w3c/dom/Element;

.field private doc:Lorg/w3c/dom/Document;

.field private fontNo:I

.field private maskNo:I

.field private nameMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lnet/arnx/wmf2svg/gdi/GdiObject;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private parentNode:Lorg/w3c/dom/Element;

.field private patternNo:I

.field private penNo:I

.field private props:Ljava/util/Properties;

.field private replaceSymbolFont:Z

.field private rgnNo:I

.field private saveDC:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lnet/arnx/wmf2svg/gdi/svg/SvgDc;",
            ">;"
        }
    .end annotation
.end field

.field private styleNode:Lorg/w3c/dom/Element;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 60
    const-class v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->log:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/arnx/wmf2svg/gdi/svg/SvgGdiException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 105
    invoke-direct {p0, v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/arnx/wmf2svg/gdi/svg/SvgGdiException;
        }
    .end annotation

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 64
    iput-boolean v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->replaceSymbolFont:Z

    .line 66
    new-instance v1, Ljava/util/Properties;

    invoke-direct {v1}, Ljava/util/Properties;-><init>()V

    iput-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->props:Ljava/util/Properties;

    .line 70
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->saveDC:Ljava/util/LinkedList;

    const/4 v1, 0x0

    .line 72
    iput-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    .line 74
    iput-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    .line 76
    iput-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->styleNode:Lorg/w3c/dom/Element;

    .line 78
    iput-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defsNode:Lorg/w3c/dom/Element;

    .line 80
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->brushNo:I

    .line 82
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->fontNo:I

    .line 84
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->penNo:I

    .line 86
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->patternNo:I

    .line 88
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->rgnNo:I

    .line 90
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->clipPathNo:I

    .line 92
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->maskNo:I

    .line 94
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->nameMap:Ljava/util/Map;

    .line 96
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    .line 109
    iput-boolean p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->compatible:Z

    .line 111
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object p1

    .line 114
    :try_start_0
    invoke-virtual {p1}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object p1
    :try_end_0
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_0 .. :try_end_0} :catch_3

    .line 119
    invoke-virtual {p1}, Ljavax/xml/parsers/DocumentBuilder;->getDOMImplementation()Lorg/w3c/dom/DOMImplementation;

    move-result-object p1

    .line 120
    const-string v0, "http://www.w3.org/2000/svg"

    const-string v2, "svg"

    invoke-interface {p1, v0, v2, v1}, Lorg/w3c/dom/DOMImplementation;->createDocument(Ljava/lang/String;Ljava/lang/String;Lorg/w3c/dom/DocumentType;)Lorg/w3c/dom/Document;

    move-result-object p1

    iput-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    .line 124
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "SvgGdi.properties"

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 125
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->props:Ljava/util/Properties;

    invoke-virtual {p1, v1}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_0

    .line 130
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :cond_0
    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    .line 127
    :catch_1
    :try_start_3
    new-instance p1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdiException;

    const-string v0, "properties format error: SvgGDI.properties"

    invoke-direct {p1, v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdiException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    if-eqz v1, :cond_1

    .line 130
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    .line 134
    :catch_2
    :cond_1
    throw p1

    :catch_3
    move-exception p1

    .line 116
    new-instance v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdiException;

    invoke-direct {v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdiException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private appendText(Lorg/w3c/dom/Element;Ljava/lang/String;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1345
    iget-boolean v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->compatible:Z

    if-eqz v2, :cond_0

    .line 1346
    const-string v2, "\\r\\n|[\\t\\r\\n ]"

    const-string v3, "\u00a0"

    move-object/from16 v4, p2

    invoke-virtual {v4, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object/from16 v4, p2

    move-object v2, v4

    .line 1348
    :goto_0
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v3

    .line 1349
    iget-boolean v4, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->replaceSymbolFont:Z

    if-eqz v4, :cond_12

    if-eqz v3, :cond_12

    .line 1350
    const-string v4, "Symbol"

    invoke-virtual {v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getFaceName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    .line 1353
    invoke-virtual {v2}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    move v6, v5

    .line 1354
    :goto_1
    array-length v7, v2

    const-string v8, "sans-serif"

    const-string v9, "serif"

    const-string v10, "font-family"

    const-string v11, "tspan"

    const/4 v12, 0x2

    const/4 v13, 0x1

    if-ge v4, v7, :cond_e

    .line 1356
    aget-char v7, v2, v4

    const/16 v14, 0x22

    if-eq v7, v14, :cond_8

    const/16 v14, 0x24

    if-eq v7, v14, :cond_7

    const/16 v14, 0x27

    if-eq v7, v14, :cond_6

    const/16 v14, 0x2a

    if-eq v7, v14, :cond_5

    const/16 v14, 0x2d

    if-eq v7, v14, :cond_4

    const/16 v14, 0x5c

    if-eq v7, v14, :cond_3

    const/16 v14, 0x5e

    if-eq v7, v14, :cond_2

    const/16 v14, 0x7e

    if-eq v7, v14, :cond_1

    const/16 v14, 0x3c3

    packed-switch v7, :pswitch_data_0

    packed-switch v7, :pswitch_data_1

    const/16 v14, 0x2192

    packed-switch v7, :pswitch_data_2

    const/16 v15, 0x2122

    const/16 v16, 0xa9

    const/16 v17, 0xae

    packed-switch v7, :pswitch_data_3

    move v7, v3

    goto/16 :goto_4

    .line 1512
    :pswitch_0
    aput-char v14, v2, v4

    goto/16 :goto_3

    :pswitch_1
    const/16 v7, 0x23ad

    .line 1511
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_2
    const/16 v7, 0x23ac

    .line 1510
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_3
    const/16 v7, 0x23ab

    .line 1509
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_4
    const/16 v7, 0x23a6

    .line 1508
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_5
    const/16 v7, 0x23a5

    .line 1507
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_6
    const/16 v7, 0x23a4

    .line 1506
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_7
    const/16 v7, 0x23a0

    .line 1505
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_8
    const/16 v7, 0x239f

    .line 1504
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_9
    const/16 v7, 0x239e

    .line 1503
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_a
    const/16 v7, 0x2321

    .line 1502
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_b
    const/16 v7, 0x23ae

    .line 1501
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_c
    const/16 v7, 0x2320

    .line 1500
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_d
    const/16 v7, 0x222b

    .line 1499
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_e
    const/16 v7, 0x3009

    .line 1498
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_f
    const v7, 0xf8ff

    .line 1497
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_10
    const/16 v7, 0x23aa

    .line 1496
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_11
    const/16 v7, 0x23a9

    .line 1495
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_12
    const/16 v7, 0x23a8

    .line 1494
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_13
    const/16 v7, 0x23a7

    .line 1493
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_14
    const/16 v7, 0x23a3

    .line 1492
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_15
    const/16 v7, 0x23a2

    .line 1491
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_16
    const/16 v7, 0x23a1

    .line 1490
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_17
    const/16 v7, 0x239d

    .line 1489
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_18
    const/16 v7, 0x239c

    .line 1488
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_19
    const/16 v7, 0x239b

    .line 1487
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_1a
    const/16 v7, 0x2211

    .line 1486
    aput-char v7, v2, v4

    goto/16 :goto_3

    .line 1485
    :pswitch_1b
    aput-char v15, v2, v4

    goto :goto_2

    .line 1484
    :pswitch_1c
    aput-char v16, v2, v4

    goto :goto_2

    .line 1483
    :pswitch_1d
    aput-char v17, v2, v4

    :goto_2
    move v7, v12

    goto/16 :goto_4

    :pswitch_1e
    const/16 v7, 0x3008

    .line 1482
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_1f
    const/16 v7, 0x25ca

    .line 1481
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_20
    const/16 v7, 0x21d3

    .line 1480
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_21
    const/16 v7, 0x21d2

    .line 1479
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_22
    const/16 v7, 0x21d1

    .line 1478
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_23
    const/16 v7, 0x21d0

    .line 1477
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_24
    const/16 v7, 0x21d4

    .line 1476
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_25
    const/16 v7, 0x2228

    .line 1475
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_26
    const/16 v7, 0x2227

    .line 1474
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_27
    const/16 v7, 0xac

    .line 1473
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_28
    const/16 v7, 0x22c5

    .line 1472
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_29
    const/16 v7, 0x221a

    .line 1471
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_2a
    const/16 v7, 0x220f

    .line 1470
    aput-char v7, v2, v4

    goto/16 :goto_3

    .line 1469
    :pswitch_2b
    aput-char v15, v2, v4

    goto/16 :goto_3

    .line 1468
    :pswitch_2c
    aput-char v16, v2, v4

    goto/16 :goto_3

    .line 1467
    :pswitch_2d
    aput-char v17, v2, v4

    goto/16 :goto_3

    :pswitch_2e
    const/16 v7, 0x2207

    .line 1466
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_2f
    const/16 v7, 0x2220

    .line 1465
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_30
    const/16 v7, 0x2209

    .line 1464
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_31
    const/16 v7, 0x2208

    .line 1463
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_32
    const/16 v7, 0x2286

    .line 1462
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_33
    const/16 v7, 0x2282

    .line 1461
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_34
    const/16 v7, 0x2284

    .line 1460
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_35
    const/16 v7, 0x2287

    .line 1459
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_36
    const/16 v7, 0x2283

    .line 1458
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_37
    const/16 v7, 0x222a

    .line 1457
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_38
    const/16 v7, 0x2229

    .line 1456
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_39
    const/16 v7, 0x2205

    .line 1455
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_3a
    const/16 v7, 0x2295

    .line 1454
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_3b
    const/16 v7, 0x2297

    .line 1453
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_3c
    const/16 v7, 0x2118

    .line 1452
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_3d
    const/16 v7, 0x211c

    .line 1451
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_3e
    const/16 v7, 0x2111

    .line 1450
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_3f
    const/16 v7, 0x2135

    .line 1449
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_40
    const/16 v7, 0x21b5

    .line 1448
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_41
    const/16 v7, 0x23af

    .line 1447
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_42
    const/16 v7, 0x23d0

    .line 1446
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_43
    const/16 v7, 0x2026

    .line 1445
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_44
    const/16 v7, 0x2248

    .line 1444
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_45
    const/16 v7, 0x2261

    .line 1443
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_46
    const/16 v7, 0x2260

    .line 1442
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_47
    const/16 v7, 0xf7

    .line 1441
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_48
    const/16 v7, 0x2022

    .line 1440
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_49
    const/16 v7, 0x2202

    .line 1439
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_4a
    const/16 v7, 0x221d

    .line 1438
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_4b
    const/16 v7, 0xd7

    .line 1437
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_4c
    const/16 v7, 0x2265

    .line 1436
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_4d
    const/16 v7, 0x2033

    .line 1435
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_4e
    const/16 v7, 0x2193

    .line 1434
    aput-char v7, v2, v4

    goto/16 :goto_3

    .line 1433
    :pswitch_4f
    aput-char v14, v2, v4

    goto/16 :goto_3

    :pswitch_50
    const/16 v7, 0x2191

    .line 1432
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_51
    const/16 v7, 0x2190

    .line 1431
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_52
    const/16 v7, 0x2194

    .line 1430
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_53
    const/16 v7, 0x2660

    .line 1429
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_54
    const/16 v7, 0x2665

    .line 1428
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_55
    const/16 v7, 0x2666

    .line 1427
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_56
    const/16 v7, 0x2663

    .line 1426
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_57
    const/16 v7, 0x192

    .line 1425
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_58
    const/16 v7, 0x221e

    .line 1424
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_59
    const/16 v7, 0x2044

    .line 1423
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_5a
    const/16 v7, 0x2264

    .line 1422
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_5b
    const/16 v7, 0x2032

    .line 1421
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_5c
    const/16 v7, 0x3d2

    .line 1420
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_5d
    const/16 v7, 0x20ac

    .line 1419
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_5e
    const/16 v7, 0x3b6

    .line 1417
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_5f
    const/16 v7, 0x3c8

    .line 1416
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_60
    const/16 v7, 0x3be

    .line 1415
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_61
    const/16 v7, 0x3c9

    .line 1414
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_62
    const/16 v7, 0x3d6

    .line 1413
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_63
    const/16 v7, 0x3c5

    .line 1412
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_64
    const/16 v7, 0x3c4

    .line 1411
    aput-char v7, v2, v4

    goto/16 :goto_3

    .line 1410
    :pswitch_65
    aput-char v14, v2, v4

    goto/16 :goto_3

    :pswitch_66
    const/16 v7, 0x3c1

    .line 1409
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_67
    const/16 v7, 0x3b8

    .line 1408
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_68
    const/16 v7, 0x3c0

    .line 1407
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_69
    const/16 v7, 0x3bf

    .line 1406
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_6a
    const/16 v7, 0x3bd

    .line 1405
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_6b
    const/16 v7, 0x3bc

    .line 1404
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_6c
    const/16 v7, 0x3bb

    .line 1403
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_6d
    const/16 v7, 0x3ba

    .line 1402
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_6e
    const/16 v7, 0x3d5

    .line 1401
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_6f
    const/16 v7, 0x3b9

    .line 1400
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_70
    const/16 v7, 0x3b7

    .line 1399
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_71
    const/16 v7, 0x3b3

    .line 1398
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_72
    const/16 v7, 0x3c6

    .line 1397
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_73
    const/16 v7, 0x3b5

    .line 1396
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_74
    const/16 v7, 0x3b4

    .line 1395
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_75
    const/16 v7, 0x3c7

    .line 1394
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_76
    const/16 v7, 0x3b2

    .line 1393
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_77
    const/16 v7, 0x3b1

    .line 1392
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_78
    const v7, 0xf8e5

    .line 1391
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_79
    const/16 v7, 0x396

    .line 1388
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_7a
    const/16 v7, 0x3a8

    .line 1387
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_7b
    const/16 v7, 0x39e

    .line 1386
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_7c
    const/16 v7, 0x3a9

    .line 1385
    aput-char v7, v2, v4

    goto/16 :goto_3

    .line 1384
    :pswitch_7d
    aput-char v14, v2, v4

    goto/16 :goto_3

    :pswitch_7e
    const/16 v7, 0x3a5

    .line 1383
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_7f
    const/16 v7, 0x3a4

    .line 1382
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_80
    const/16 v7, 0x3a3

    .line 1381
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_81
    const/16 v7, 0x3a1

    .line 1380
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_82
    const/16 v7, 0x398

    .line 1379
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_83
    const/16 v7, 0x3a0

    .line 1378
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_84
    const/16 v7, 0x39f

    .line 1377
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_85
    const/16 v7, 0x39d

    .line 1376
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_86
    const/16 v7, 0x39c

    .line 1375
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_87
    const/16 v7, 0x39b

    .line 1374
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_88
    const/16 v7, 0x39a

    .line 1373
    aput-char v7, v2, v4

    goto/16 :goto_3

    :pswitch_89
    const/16 v7, 0x3d1

    .line 1372
    aput-char v7, v2, v4

    goto :goto_3

    :pswitch_8a
    const/16 v7, 0x399

    .line 1371
    aput-char v7, v2, v4

    goto :goto_3

    :pswitch_8b
    const/16 v7, 0x397

    .line 1370
    aput-char v7, v2, v4

    goto :goto_3

    :pswitch_8c
    const/16 v7, 0x393

    .line 1369
    aput-char v7, v2, v4

    goto :goto_3

    :pswitch_8d
    const/16 v7, 0x3a6

    .line 1368
    aput-char v7, v2, v4

    goto :goto_3

    :pswitch_8e
    const/16 v7, 0x395

    .line 1367
    aput-char v7, v2, v4

    goto :goto_3

    :pswitch_8f
    const/16 v7, 0x394

    .line 1366
    aput-char v7, v2, v4

    goto :goto_3

    :pswitch_90
    const/16 v7, 0x3a7

    .line 1365
    aput-char v7, v2, v4

    goto :goto_3

    :pswitch_91
    const/16 v7, 0x392

    .line 1364
    aput-char v7, v2, v4

    goto :goto_3

    :pswitch_92
    const/16 v7, 0x391

    .line 1363
    aput-char v7, v2, v4

    goto :goto_3

    :pswitch_93
    const/16 v7, 0x2245

    .line 1362
    aput-char v7, v2, v4

    goto :goto_3

    :cond_1
    const/16 v7, 0x223c

    .line 1418
    aput-char v7, v2, v4

    goto :goto_3

    :cond_2
    const/16 v7, 0x22a5

    .line 1390
    aput-char v7, v2, v4

    goto :goto_3

    :cond_3
    const/16 v7, 0x2234

    .line 1389
    aput-char v7, v2, v4

    goto :goto_3

    :cond_4
    const/16 v7, 0x2212

    .line 1361
    aput-char v7, v2, v4

    goto :goto_3

    :cond_5
    const/16 v7, 0x2217

    .line 1360
    aput-char v7, v2, v4

    goto :goto_3

    :cond_6
    const/16 v7, 0x220d

    .line 1359
    aput-char v7, v2, v4

    goto :goto_3

    :cond_7
    const/16 v7, 0x2203

    .line 1358
    aput-char v7, v2, v4

    goto :goto_3

    :cond_8
    const/16 v7, 0x2200

    .line 1357
    aput-char v7, v2, v4

    :goto_3
    move v7, v13

    :goto_4
    if-eq v7, v6, :cond_d

    if-ge v5, v4, :cond_c

    .line 1518
    iget-object v14, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    sub-int v15, v4, v5

    invoke-static {v2, v5, v15}, Ljava/lang/String;->valueOf([CII)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v14, v5}, Lorg/w3c/dom/Document;->createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;

    move-result-object v5

    if-nez v6, :cond_9

    .line 1520
    invoke-interface {v1, v5}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto :goto_5

    :cond_9
    if-ne v6, v13, :cond_a

    .line 1522
    iget-object v6, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {v6, v11}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v6

    .line 1523
    invoke-interface {v6, v10, v9}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1524
    invoke-interface {v6, v5}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 1525
    invoke-interface {v1, v6}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto :goto_5

    :cond_a
    if-ne v6, v12, :cond_b

    .line 1527
    iget-object v6, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {v6, v11}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v6

    .line 1528
    invoke-interface {v6, v10, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1529
    invoke-interface {v6, v5}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 1530
    invoke-interface {v1, v6}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :cond_b
    :goto_5
    move v5, v4

    :cond_c
    move v6, v7

    :cond_d
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    .line 1538
    :cond_e
    array-length v3, v2

    if-ge v5, v3, :cond_11

    .line 1539
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    array-length v4, v2

    sub-int/2addr v4, v5

    invoke-static {v2, v5, v4}, Ljava/lang/String;->valueOf([CII)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Lorg/w3c/dom/Document;->createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;

    move-result-object v2

    if-nez v6, :cond_f

    .line 1541
    invoke-interface {v1, v2}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void

    :cond_f
    if-ne v6, v13, :cond_10

    .line 1543
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {v3, v11}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 1544
    invoke-interface {v3, v10, v9}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1545
    invoke-interface {v3, v2}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 1546
    invoke-interface {v1, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void

    :cond_10
    if-ne v6, v12, :cond_11

    .line 1548
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {v3, v11}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 1549
    invoke-interface {v3, v10, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1550
    invoke-interface {v3, v2}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 1551
    invoke-interface {v1, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :cond_11
    return-void

    .line 1558
    :cond_12
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {v3, v2}, Lorg/w3c/dom/Document;->createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void

    :pswitch_data_0
    .packed-switch 0x40
        :pswitch_93
        :pswitch_92
        :pswitch_91
        :pswitch_90
        :pswitch_8f
        :pswitch_8e
        :pswitch_8d
        :pswitch_8c
        :pswitch_8b
        :pswitch_8a
        :pswitch_89
        :pswitch_88
        :pswitch_87
        :pswitch_86
        :pswitch_85
        :pswitch_84
        :pswitch_83
        :pswitch_82
        :pswitch_81
        :pswitch_80
        :pswitch_7f
        :pswitch_7e
        :pswitch_7d
        :pswitch_7c
        :pswitch_7b
        :pswitch_7a
        :pswitch_79
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x60
        :pswitch_78
        :pswitch_77
        :pswitch_76
        :pswitch_75
        :pswitch_74
        :pswitch_73
        :pswitch_72
        :pswitch_71
        :pswitch_70
        :pswitch_6f
        :pswitch_6e
        :pswitch_6d
        :pswitch_6c
        :pswitch_6b
        :pswitch_6a
        :pswitch_69
        :pswitch_68
        :pswitch_67
        :pswitch_66
        :pswitch_65
        :pswitch_64
        :pswitch_63
        :pswitch_62
        :pswitch_61
        :pswitch_60
        :pswitch_5f
        :pswitch_5e
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0xa0
        :pswitch_5d
        :pswitch_5c
        :pswitch_5b
        :pswitch_5a
        :pswitch_59
        :pswitch_58
        :pswitch_57
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_53
        :pswitch_52
        :pswitch_51
        :pswitch_50
        :pswitch_4f
        :pswitch_4e
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0xb2
        :pswitch_4d
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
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

.method private bmpToSvg([BIIIIIIIIIJ)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p6

    move/from16 v5, p7

    move/from16 v6, p8

    move/from16 v7, p9

    if-eqz v1, :cond_a

    .line 1563
    array-length v8, v1

    if-nez v8, :cond_0

    goto/16 :goto_2

    .line 1567
    :cond_0
    invoke-direct/range {p0 .. p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dibToBmp([B)[B

    move-result-object v1

    if-gez v3, :cond_1

    const/4 v8, 0x1

    goto :goto_0

    :cond_1
    const/4 v8, 0x0

    :goto_0
    const-string v9, "png"

    invoke-static {v1, v9, v8}, Lnet/arnx/wmf2svg/util/ImageUtil;->convert([BLjava/lang/String;Z)[B

    move-result-object v1

    if-eqz v1, :cond_a

    .line 1568
    array-length v8, v1

    if-nez v8, :cond_2

    goto/16 :goto_2

    .line 1572
    :cond_2
    new-instance v8, Ljava/lang/StringBuffer;

    const-string v9, "data:image/png;base64,"

    invoke-direct {v8, v9}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 1573
    invoke-static {v1}, Lnet/arnx/wmf2svg/util/Base64;->encode([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1574
    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_a

    .line 1575
    const-string v8, ""

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    goto/16 :goto_2

    .line 1579
    :cond_3
    iget-object v9, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v10, "image"

    invoke-interface {v9, v10}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v9

    .line 1580
    iget-object v10, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move/from16 v11, p2

    int-to-double v11, v11

    invoke-virtual {v10, v11, v12}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v10

    double-to-int v10, v10

    .line 1581
    iget-object v11, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move/from16 v12, p3

    int-to-double v12, v12

    invoke-virtual {v11, v12, v13}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v11

    double-to-int v11, v11

    .line 1582
    iget-object v12, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double v13, v2

    invoke-virtual {v12, v13, v14}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v12

    double-to-int v12, v12

    .line 1583
    iget-object v13, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double v14, v3

    invoke-virtual {v13, v14, v15}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide v13

    double-to-int v13, v13

    .line 1585
    const-string v14, ")"

    const-string v15, ", "

    move/from16 p1, v12

    const-string v12, "transform"

    if-gez p1, :cond_4

    if-gez v13, :cond_4

    move/from16 p2, v13

    .line 1586
    new-instance v13, Ljava/lang/StringBuilder;

    move-object/from16 p10, v1

    const-string v1, "scale(-1, -1) translate("

    invoke-direct {v13, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    neg-int v1, v10

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    neg-int v10, v11

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v9, v12, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    move-object/from16 p10, v1

    move/from16 p2, v13

    if-gez p1, :cond_5

    .line 1588
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v13, "scale(-1, 1) translate("

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    neg-int v10, v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v9, v12, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    if-gez p2, :cond_6

    .line 1590
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v13, "scale(1, -1) translate("

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    neg-int v10, v11

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v9, v12, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1592
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v10, "x"

    invoke-interface {v9, v10, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1593
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v10, "y"

    invoke-interface {v9, v10, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1596
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p1 .. p1}, Ljava/lang/Math;->abs(I)I

    move-result v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v10, "width"

    invoke-interface {v9, v10, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1597
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p2 .. p2}, Ljava/lang/Math;->abs(I)I

    move-result v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v10, "height"

    invoke-interface {v9, v10, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v4, :cond_7

    if-nez v5, :cond_7

    if-ne v6, v2, :cond_7

    if-eq v7, v3, :cond_8

    .line 1600
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "viewBox"

    invoke-interface {v9, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1601
    const-string v1, "preserveAspectRatio"

    const-string v2, "none"

    invoke-interface {v9, v1, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1604
    :cond_8
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move-wide/from16 v2, p11

    invoke-virtual {v1, v2, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getRopFilter(J)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_9

    .line 1606
    const-string v2, "filter"

    invoke-interface {v9, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1609
    :cond_9
    const-string v1, "xlink:href"

    move-object/from16 v2, p10

    invoke-interface {v9, v1, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1610
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {v1, v9}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :cond_a
    :goto_2
    return-void
.end method

.method private dibToBmp([B)[B
    .locals 21

    move-object/from16 v0, p1

    .line 1614
    array-length v1, v0

    const/16 v2, 0xe

    add-int/2addr v1, v2

    new-array v3, v1, [B

    const/16 v4, 0x42

    const/4 v5, 0x0

    .line 1617
    aput-byte v4, v3, v5

    const/16 v4, 0x4d

    const/4 v6, 0x1

    .line 1618
    aput-byte v4, v3, v6

    int-to-long v7, v1

    const-wide/16 v9, 0xff

    and-long v11, v7, v9

    long-to-int v1, v11

    int-to-byte v1, v1

    const/4 v4, 0x2

    .line 1621
    aput-byte v1, v3, v4

    const/16 v1, 0x8

    shr-long v11, v7, v1

    and-long/2addr v11, v9

    long-to-int v11, v11

    int-to-byte v11, v11

    const/4 v12, 0x3

    .line 1622
    aput-byte v11, v3, v12

    const/16 v11, 0x10

    shr-long v13, v7, v11

    and-long/2addr v13, v9

    long-to-int v13, v13

    int-to-byte v13, v13

    const/4 v14, 0x4

    .line 1623
    aput-byte v13, v3, v14

    const/16 v13, 0x18

    shr-long/2addr v7, v13

    and-long/2addr v7, v9

    long-to-int v7, v7

    int-to-byte v7, v7

    const/4 v8, 0x5

    .line 1624
    aput-byte v7, v3, v8

    const/4 v7, 0x6

    .line 1627
    aput-byte v5, v3, v7

    const/4 v7, 0x7

    .line 1628
    aput-byte v5, v3, v7

    .line 1631
    aput-byte v5, v3, v1

    const/16 v7, 0x9

    .line 1632
    aput-byte v5, v3, v7

    .line 1638
    aget-byte v7, v0, v5

    and-int/lit16 v7, v7, 0xff

    aget-byte v8, v0, v6

    and-int/lit16 v8, v8, 0xff

    shl-int/2addr v8, v1

    add-int/2addr v7, v8

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/2addr v4, v11

    add-int/2addr v7, v4

    aget-byte v4, v0, v12

    and-int/lit16 v4, v4, 0xff

    shl-int/2addr v4, v13

    add-int/2addr v7, v4

    int-to-long v7, v7

    const-wide/16 v15, 0xe

    add-long/2addr v7, v15

    .line 1642
    aget-byte v4, v0, v2

    and-int/lit16 v4, v4, 0xff

    const/16 v12, 0xf

    aget-byte v12, v0, v12

    and-int/lit16 v12, v12, 0xff

    shl-int/2addr v12, v1

    add-int/2addr v4, v12

    const/16 v12, 0x20

    .line 1644
    aget-byte v12, v0, v12

    and-int/lit16 v12, v12, 0xff

    const/16 v15, 0x21

    aget-byte v15, v0, v15

    and-int/lit16 v15, v15, 0xff

    shl-int/2addr v15, v1

    add-int/2addr v12, v15

    const/16 v15, 0x22

    aget-byte v15, v0, v15

    and-int/lit16 v15, v15, 0xff

    shl-int/2addr v15, v11

    add-int/2addr v12, v15

    const/16 v15, 0x23

    aget-byte v15, v0, v15

    and-int/lit16 v15, v15, 0xff

    shl-int/2addr v15, v13

    add-int/2addr v12, v15

    move-wide v15, v9

    int-to-long v9, v12

    const-wide/16 v17, 0x4

    const-wide/16 v19, 0x0

    if-eq v4, v6, :cond_2

    if-eq v4, v14, :cond_1

    if-eq v4, v1, :cond_0

    goto :goto_1

    :cond_0
    cmp-long v4, v9, v19

    if-nez v4, :cond_3

    const-wide/16 v9, 0x100

    goto :goto_0

    :cond_1
    cmp-long v4, v9, v19

    if-nez v4, :cond_3

    const-wide/16 v9, 0x10

    goto :goto_0

    :cond_2
    cmp-long v4, v9, v19

    if-nez v4, :cond_3

    const-wide/16 v9, 0x2

    :cond_3
    :goto_0
    mul-long v9, v9, v17

    add-long/2addr v7, v9

    :goto_1
    and-long v9, v7, v15

    long-to-int v4, v9

    int-to-byte v4, v4

    const/16 v6, 0xa

    .line 1659
    aput-byte v4, v3, v6

    shr-long v9, v7, v1

    and-long/2addr v9, v15

    long-to-int v1, v9

    int-to-byte v1, v1

    const/16 v4, 0xb

    .line 1660
    aput-byte v1, v3, v4

    shr-long v9, v7, v11

    and-long/2addr v9, v15

    long-to-int v1, v9

    int-to-byte v1, v1

    const/16 v4, 0xc

    .line 1661
    aput-byte v1, v3, v4

    shr-long v6, v7, v13

    and-long/2addr v6, v15

    long-to-int v1, v6

    int-to-byte v1, v1

    const/16 v4, 0xd

    .line 1662
    aput-byte v1, v3, v4

    .line 1664
    array-length v1, v0

    invoke-static {v0, v5, v3, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v3
.end method

.method private getClassString(Lnet/arnx/wmf2svg/gdi/GdiObject;)Ljava/lang/String;
    .locals 1

    if-nez p1, :cond_0

    .line 1338
    const-string p1, ""

    return-object p1

    .line 1341
    :cond_0
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->nameMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method private getClassString(Lnet/arnx/wmf2svg/gdi/GdiObject;Lnet/arnx/wmf2svg/gdi/GdiObject;)Ljava/lang/String;
    .locals 1

    .line 1322
    invoke-direct {p0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getClassString(Lnet/arnx/wmf2svg/gdi/GdiObject;)Ljava/lang/String;

    move-result-object p1

    .line 1323
    invoke-direct {p0, p2}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getClassString(Lnet/arnx/wmf2svg/gdi/GdiObject;)Ljava/lang/String;

    move-result-object p2

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 1325
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    if-eqz p1, :cond_1

    return-object p1

    :cond_1
    if-eqz p2, :cond_2

    return-object p2

    .line 1333
    :cond_2
    const-string p1, ""

    return-object p1
.end method

.method private init()V
    .locals 4

    .line 213
    new-instance v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-direct {v0, p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;-><init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;)V

    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    .line 215
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {v0}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v0

    .line 216
    const-string v1, "xmlns"

    const-string v2, "http://www.w3.org/2000/svg"

    invoke-interface {v0, v1, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    const-string v1, "xmlns:xlink"

    const-string v2, "http://www.w3.org/1999/xlink"

    invoke-interface {v0, v1, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v2, "defs"

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    iput-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defsNode:Lorg/w3c/dom/Element;

    .line 220
    invoke-interface {v0, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 222
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v2, "style"

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    iput-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->styleNode:Lorg/w3c/dom/Element;

    .line 223
    const-string v2, "type"

    const-string v3, "text/css"

    invoke-interface {v1, v2, v3}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->styleNode:Lorg/w3c/dom/Element;

    invoke-interface {v0, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 226
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v1, "g"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    .line 227
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {v0}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v0

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {v0, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    const v0, 0xffffff

    const/4 v1, 0x0

    .line 229
    invoke-virtual {p0, v1, v0, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->createBrushIndirect(III)Lnet/arnx/wmf2svg/gdi/GdiBrush;

    move-result-object v0

    check-cast v0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defaultBrush:Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    const/4 v0, 0x1

    .line 231
    invoke-virtual {p0, v1, v0, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->createPenIndirect(III)Lnet/arnx/wmf2svg/gdi/GdiPen;

    move-result-object v0

    check-cast v0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defaultPen:Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    const/4 v0, 0x0

    .line 233
    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defaultFont:Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    .line 235
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defaultBrush:Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    invoke-virtual {v0, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setBrush(Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;)V

    .line 236
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defaultPen:Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    invoke-virtual {v0, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setPen(Lnet/arnx/wmf2svg/gdi/svg/SvgPen;)V

    .line 237
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defaultFont:Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    invoke-virtual {v0, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setFont(Lnet/arnx/wmf2svg/gdi/svg/SvgFont;)V

    return-void
.end method


# virtual methods
.method public animatePalette(Lnet/arnx/wmf2svg/gdi/GdiPalette;I[I)V
    .locals 0

    .line 242
    sget-object p1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->log:Ljava/util/logging/Logger;

    const-string p2, "not implemented: animatePalette"

    invoke-virtual {p1, p2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    return-void
.end method

.method public arc(IIIIIIII)V
    .locals 25

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    sub-int v9, v3, v1

    .line 248
    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    int-to-double v9, v9

    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    div-double/2addr v9, v11

    sub-int v13, v4, v2

    .line 249
    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v13

    int-to-double v13, v13

    div-double/2addr v13, v11

    const-wide/16 v11, 0x0

    cmpg-double v15, v9, v11

    if-lez v15, :cond_5

    cmpg-double v15, v13, v11

    if-gtz v15, :cond_0

    goto/16 :goto_2

    .line 252
    :cond_0
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    move-wide v15, v11

    int-to-double v11, v1

    add-double/2addr v11, v9

    .line 253
    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-double v1, v1

    add-double/2addr v1, v13

    if-ne v5, v7, :cond_2

    if-ne v6, v8, :cond_2

    cmpl-double v3, v9, v13

    .line 257
    const-string v4, "cy"

    const-string v5, "cx"

    const-string v6, ""

    if-nez v3, :cond_1

    .line 258
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v7, "circle"

    invoke-interface {v3, v7}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 259
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v8, v11, v12}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v11

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v5, v7}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v7, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v1

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v4, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2, v9, v10}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "r"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 263
    :cond_1
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v7, "ellipse"

    invoke-interface {v3, v7}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 264
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v8, v11, v12}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v11

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v5, v7}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v7, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v1

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v4, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2, v9, v10}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "rx"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2, v13, v14}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ry"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_2
    int-to-double v3, v6

    sub-double/2addr v3, v1

    mul-double/2addr v3, v9

    int-to-double v5, v5

    sub-double/2addr v5, v11

    mul-double/2addr v5, v13

    .line 270
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v3

    .line 271
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double/2addr v5, v9

    .line 272
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    mul-double/2addr v3, v13

    move-wide/from16 p1, v1

    int-to-double v1, v8

    sub-double v1, v1, p1

    mul-double/2addr v1, v9

    int-to-double v7, v7

    sub-double/2addr v7, v11

    mul-double/2addr v7, v13

    .line 274
    invoke-static {v1, v2, v7, v8}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v1

    .line 275
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    mul-double/2addr v7, v9

    .line 276
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    mul-double/2addr v1, v13

    sub-double v17, v7, v5

    move-wide/from16 p3, v1

    neg-double v1, v3

    mul-double v19, v17, v1

    sub-double v21, p3, v3

    move-wide/from16 p5, v1

    neg-double v1, v5

    mul-double v23, v21, v1

    move-wide/from16 p7, v1

    sub-double v1, v19, v23

    mul-double v17, v17, p7

    mul-double v21, v21, p5

    move-wide/from16 p5, v3

    add-double v3, v17, v21

    .line 278
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v1

    .line 280
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v4, "path"

    invoke-interface {v3, v4}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 281
    new-instance v4, Ljava/lang/StringBuilder;

    move-wide/from16 v17, v15

    const-string v15, "M "

    invoke-direct {v4, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v15, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    add-double/2addr v5, v11

    invoke-virtual {v15, v5, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move-wide/from16 p7, v1

    add-double v1, p5, p1

    invoke-virtual {v6, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v1

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " A "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    .line 282
    invoke-virtual {v2, v9, v10}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v9

    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2, v13, v14}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide v9

    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " 0 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    cmpl-double v4, p7, v17

    if-lez v4, :cond_3

    .line 283
    const-string v4, "1"

    goto :goto_0

    :cond_3
    const-string v4, "0"

    :goto_0
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    add-double/2addr v7, v11

    .line 284
    invoke-virtual {v2, v7, v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v6

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    add-double v4, p3, p1

    invoke-virtual {v2, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 281
    const-string v2, "d"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 287
    :goto_1
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 288
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getClassString(Lnet/arnx/wmf2svg/gdi/GdiObject;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "class"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 290
    :cond_4
    const-string v1, "fill"

    const-string v2, "none"

    invoke-interface {v3, v1, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 291
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {v1, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :cond_5
    :goto_2
    return-void
.end method

.method public bitBlt([BIIIIIIJ)V
    .locals 13

    const/4 v10, 0x0

    move/from16 v8, p4

    move/from16 v9, p5

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-wide/from16 v11, p8

    .line 296
    invoke-direct/range {v0 .. v12}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->bmpToSvg([BIIIIIIIIIJ)V

    return-void
.end method

.method public chord(IIIIIIII)V
    .locals 25

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    sub-int v9, v3, v1

    .line 301
    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    int-to-double v9, v9

    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    div-double/2addr v9, v11

    sub-int v13, v4, v2

    .line 302
    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v13

    int-to-double v13, v13

    div-double/2addr v13, v11

    const-wide/16 v11, 0x0

    cmpg-double v15, v9, v11

    if-lez v15, :cond_6

    cmpg-double v15, v13, v11

    if-gtz v15, :cond_0

    goto/16 :goto_2

    .line 305
    :cond_0
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    move-wide v15, v11

    int-to-double v11, v1

    add-double/2addr v11, v9

    .line 306
    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-double v1, v1

    add-double/2addr v1, v13

    if-ne v5, v7, :cond_2

    if-ne v6, v8, :cond_2

    cmpl-double v3, v9, v13

    .line 310
    const-string v4, "cy"

    const-string v5, "cx"

    const-string v6, ""

    if-nez v3, :cond_1

    .line 311
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v7, "circle"

    invoke-interface {v3, v7}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 312
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v8, v11, v12}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v11

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v5, v7}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v7, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v1

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v4, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 314
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2, v9, v10}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "r"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 316
    :cond_1
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v7, "ellipse"

    invoke-interface {v3, v7}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 317
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v8, v11, v12}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v11

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v5, v7}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 318
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v7, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v1

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v4, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 319
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2, v9, v10}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "rx"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 320
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2, v13, v14}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ry"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_2
    int-to-double v3, v6

    sub-double/2addr v3, v1

    mul-double/2addr v3, v9

    int-to-double v5, v5

    sub-double/2addr v5, v11

    mul-double/2addr v5, v13

    .line 323
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v3

    .line 324
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double/2addr v5, v9

    .line 325
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    mul-double/2addr v3, v13

    move-wide/from16 p1, v1

    int-to-double v1, v8

    sub-double v1, v1, p1

    mul-double/2addr v1, v9

    int-to-double v7, v7

    sub-double/2addr v7, v11

    mul-double/2addr v7, v13

    .line 327
    invoke-static {v1, v2, v7, v8}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v1

    .line 328
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    mul-double/2addr v7, v9

    .line 329
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    mul-double/2addr v1, v13

    sub-double v17, v7, v5

    move-wide/from16 p3, v1

    neg-double v1, v3

    mul-double v19, v17, v1

    sub-double v21, p3, v3

    move-wide/from16 p5, v1

    neg-double v1, v5

    mul-double v23, v21, v1

    move-wide/from16 p7, v1

    sub-double v1, v19, v23

    mul-double v17, v17, p7

    mul-double v21, v21, p5

    move-wide/from16 p5, v3

    add-double v3, v17, v21

    .line 331
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v1

    .line 333
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v4, "path"

    invoke-interface {v3, v4}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 334
    new-instance v4, Ljava/lang/StringBuilder;

    move-wide/from16 v17, v15

    const-string v15, "M "

    invoke-direct {v4, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v15, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    add-double/2addr v5, v11

    invoke-virtual {v15, v5, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move-wide/from16 p7, v1

    add-double v1, p5, p1

    invoke-virtual {v6, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v1

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " A "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    .line 335
    invoke-virtual {v2, v9, v10}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v9

    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2, v13, v14}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide v9

    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " 0 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    cmpl-double v4, p7, v17

    if-lez v4, :cond_3

    .line 336
    const-string v4, "1"

    goto :goto_0

    :cond_3
    const-string v4, "0"

    :goto_0
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    add-double/2addr v7, v11

    .line 337
    invoke-virtual {v2, v7, v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v6

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    add-double v4, p3, p1

    invoke-virtual {v2, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Z"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 334
    const-string v2, "d"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    :goto_1
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    if-nez v1, :cond_4

    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 341
    :cond_4
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getClassString(Lnet/arnx/wmf2svg/gdi/GdiObject;Lnet/arnx/wmf2svg/gdi/GdiObject;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "class"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    .line 343
    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getStyle()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_5

    .line 344
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pattern"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->patternNo:I

    add-int/lit8 v4, v2, 0x1

    iput v4, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->patternNo:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 345
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "url(#"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ")"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "fill"

    invoke-interface {v3, v4, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defsNode:Lorg/w3c/dom/Element;

    iget-object v4, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v4

    invoke-virtual {v4, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->createFillPattern(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-interface {v2, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 350
    :cond_5
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {v1, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :cond_6
    :goto_2
    return-void
.end method

.method public createBrushIndirect(III)Lnet/arnx/wmf2svg/gdi/GdiBrush;
    .locals 1

    .line 354
    new-instance v0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    invoke-direct {v0, p0, p1, p2, p3}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;-><init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;III)V

    .line 355
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->nameMap:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 356
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "brush"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->brushNo:I

    add-int/lit8 p3, p2, 0x1

    iput p3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->brushNo:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 357
    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->nameMap:Ljava/util/Map;

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 358
    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->styleNode:Lorg/w3c/dom/Element;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;

    move-result-object p1

    invoke-interface {p2, p1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :cond_0
    return-object v0
.end method

.method public createFontIndirect(IIIIIZZZIIIII[B)Lnet/arnx/wmf2svg/gdi/GdiFont;
    .locals 16

    .line 367
    new-instance v0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move/from16 v13, p12

    move/from16 v14, p13

    move-object/from16 v15, p14

    invoke-direct/range {v0 .. v15}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;-><init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;IIIIIZZZIIIII[B)V

    .line 370
    iget-object v2, v1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->nameMap:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 371
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "font"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->fontNo:I

    add-int/lit8 v4, v3, 0x1

    iput v4, v1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->fontNo:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 372
    iget-object v3, v1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->nameMap:Ljava/util/Map;

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 373
    iget-object v3, v1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->styleNode:Lorg/w3c/dom/Element;

    invoke-virtual {v0, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;

    move-result-object v2

    invoke-interface {v3, v2}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :cond_0
    return-object v0
.end method

.method public createPalette(I[I)Lnet/arnx/wmf2svg/gdi/GdiPalette;
    .locals 1

    .line 379
    new-instance v0, Lnet/arnx/wmf2svg/gdi/svg/SvgPalette;

    invoke-direct {v0, p0, p1, p2}, Lnet/arnx/wmf2svg/gdi/svg/SvgPalette;-><init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;I[I)V

    return-object v0
.end method

.method public createPatternBrush([B)Lnet/arnx/wmf2svg/gdi/GdiPatternBrush;
    .locals 1

    .line 383
    new-instance v0, Lnet/arnx/wmf2svg/gdi/svg/SvgPatternBrush;

    invoke-direct {v0, p0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgPatternBrush;-><init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;[B)V

    return-object v0
.end method

.method public createPenIndirect(III)Lnet/arnx/wmf2svg/gdi/GdiPen;
    .locals 1

    .line 387
    new-instance v0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    invoke-direct {v0, p0, p1, p2, p3}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;-><init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;III)V

    .line 388
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->nameMap:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 389
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "pen"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->penNo:I

    add-int/lit8 p3, p2, 0x1

    iput p3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->penNo:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 390
    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->nameMap:Ljava/util/Map;

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 391
    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->styleNode:Lorg/w3c/dom/Element;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;

    move-result-object p1

    invoke-interface {p2, p1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :cond_0
    return-object v0
.end method

.method public createRectRgn(IIII)Lnet/arnx/wmf2svg/gdi/GdiRegion;
    .locals 6

    .line 397
    new-instance v0, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;-><init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;IIII)V

    .line 398
    iget-object p1, v1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->nameMap:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 399
    iget-object p1, v1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->nameMap:Ljava/util/Map;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "rgn"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, v1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->rgnNo:I

    add-int/lit8 p4, p3, 0x1

    iput p4, v1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->rgnNo:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 400
    iget-object p1, v1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defsNode:Lorg/w3c/dom/Element;

    invoke-virtual {v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->createElement()Lorg/w3c/dom/Element;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :cond_0
    return-object v0
.end method

.method public deleteObject(Lnet/arnx/wmf2svg/gdi/GdiObject;)V
    .locals 1

    .line 406
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v0

    if-ne v0, p1, :cond_0

    .line 407
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defaultBrush:Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    invoke-virtual {p1, v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setBrush(Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;)V

    return-void

    .line 408
    :cond_0
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v0

    if-ne v0, p1, :cond_1

    .line 409
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defaultFont:Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    invoke-virtual {p1, v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setFont(Lnet/arnx/wmf2svg/gdi/svg/SvgFont;)V

    return-void

    .line 410
    :cond_1
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v0

    if-ne v0, p1, :cond_2

    .line 411
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defaultPen:Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    invoke-virtual {p1, v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setPen(Lnet/arnx/wmf2svg/gdi/svg/SvgPen;)V

    :cond_2
    return-void
.end method

.method public dibBitBlt([BIIIIIIJ)V
    .locals 0

    .line 417
    invoke-virtual/range {p0 .. p9}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->bitBlt([BIIIIIIJ)V

    return-void
.end method

.method public dibCreatePatternBrush([BI)Lnet/arnx/wmf2svg/gdi/GdiPatternBrush;
    .locals 0

    .line 422
    new-instance p2, Lnet/arnx/wmf2svg/gdi/svg/SvgPatternBrush;

    invoke-direct {p2, p0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgPatternBrush;-><init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;[B)V

    return-object p2
.end method

.method public dibStretchBlt([BIIIIIIIIJ)V
    .locals 13

    const/4 v10, 0x0

    move-object v0, p0

    move-object v9, p1

    move v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move/from16 v8, p9

    move-wide/from16 v11, p10

    .line 428
    invoke-virtual/range {v0 .. v12}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->stretchDIBits(IIIIIIII[BIJ)V

    return-void
.end method

.method public ellipse(IIII)V
    .locals 7

    .line 432
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v1, "ellipse"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 434
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    const/4 v2, 0x2

    if-nez v1, :cond_0

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 435
    :cond_0
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    .line 436
    invoke-virtual {v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v3

    .line 435
    invoke-direct {p0, v1, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getClassString(Lnet/arnx/wmf2svg/gdi/GdiObject;Lnet/arnx/wmf2svg/gdi/GdiObject;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "class"

    invoke-interface {v0, v3, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 437
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    .line 438
    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getStyle()I

    move-result v1

    if-ne v1, v2, :cond_1

    .line 439
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "pattern"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->patternNo:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->patternNo:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 440
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "url(#"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "fill"

    invoke-interface {v0, v4, v3}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 441
    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defsNode:Lorg/w3c/dom/Element;

    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v4

    invoke-virtual {v4, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->createFillPattern(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-interface {v3, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 445
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    add-int v5, p1, p3

    div-int/2addr v5, v2

    int-to-double v5, v5

    invoke-virtual {v4, v5, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v4

    double-to-int v4, v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "cx"

    invoke-interface {v0, v4, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 446
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    add-int v5, p2, p4

    div-int/2addr v5, v2

    int-to-double v5, v5

    invoke-virtual {v4, v5, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v4

    double-to-int v4, v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "cy"

    invoke-interface {v0, v4, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 447
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    sub-int/2addr p3, p1

    div-int/2addr p3, v2

    int-to-double v5, p3

    invoke-virtual {v4, v5, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v4

    double-to-int p1, v4

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "rx"

    invoke-interface {v0, p3, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 448
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    sub-int/2addr p4, p2

    div-int/2addr p4, v2

    int-to-double v1, p4

    invoke-virtual {p3, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide p2

    double-to-int p2, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ry"

    invoke-interface {v0, p2, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 449
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {p1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void
.end method

.method public escape([B)V
    .locals 0

    return-void
.end method

.method public excludeClipRect(IIII)I
    .locals 7

    .line 456
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getMask()Lorg/w3c/dom/Element;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 458
    invoke-interface {v0, v1}, Lorg/w3c/dom/Element;->cloneNode(Z)Lorg/w3c/dom/Node;

    move-result-object v0

    check-cast v0, Lorg/w3c/dom/Element;

    .line 459
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mask"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->maskNo:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->maskNo:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 460
    const-string v2, "id"

    invoke-interface {v0, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 461
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defsNode:Lorg/w3c/dom/Element;

    invoke-interface {v1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 463
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v2, "rect"

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    .line 464
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double v5, p1

    invoke-virtual {v4, v5, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v4

    double-to-int v4, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "x"

    invoke-interface {v1, v4, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 465
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double v5, p2

    invoke-virtual {v4, v5, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v4

    double-to-int v4, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "y"

    invoke-interface {v1, v4, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 466
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    sub-int/2addr p3, p1

    int-to-double v5, p3

    invoke-virtual {v4, v5, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v4

    double-to-int p1, v4

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "width"

    invoke-interface {v1, p3, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 467
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    sub-int/2addr p4, p2

    int-to-double v2, p4

    invoke-virtual {p3, v2, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide p2

    double-to-int p2, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "height"

    invoke-interface {v1, p2, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 468
    const-string p1, "fill"

    const-string p2, "black"

    invoke-interface {v1, p1, p2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    invoke-interface {v0, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 470
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {p1, v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setMask(Lorg/w3c/dom/Element;)V

    const/4 p1, 0x3

    return p1

    :cond_0
    return v1
.end method

.method public extFloodFill(IIII)V
    .locals 0

    .line 481
    sget-object p1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->log:Ljava/util/logging/Logger;

    const-string p2, "not implemented: extFloodFill"

    invoke-virtual {p1, p2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    return-void
.end method

.method public extTextOut(III[I[B[I)V
    .locals 29

    move-object/from16 v0, p0

    move/from16 v1, p3

    move-object/from16 v2, p5

    .line 485
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v4, "text"

    invoke-interface {v3, v4}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 489
    iget-object v4, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_1

    .line 490
    iget-object v4, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v4

    invoke-direct {v0, v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getClassString(Lnet/arnx/wmf2svg/gdi/GdiObject;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "class"

    invoke-interface {v3, v7, v4}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 491
    iget-object v4, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v4

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getFaceName()Ljava/lang/String;

    move-result-object v4

    const-string v7, "@"

    invoke-virtual {v4, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 493
    iget-object v4, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v4

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getEscapement()I

    move-result v4

    add-int/lit16 v4, v4, -0xa8c

    move v7, v5

    goto :goto_0

    .line 495
    :cond_0
    iget-object v4, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v4

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getEscapement()I

    move-result v4

    move v7, v6

    goto :goto_0

    :cond_1
    move v4, v6

    move v7, v4

    .line 498
    :goto_0
    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getTextColor()I

    move-result v8

    invoke-static {v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgObject;->toColor(I)Ljava/lang/String;

    move-result-object v8

    const-string v9, "fill"

    invoke-interface {v3, v9, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 501
    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 502
    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getTextAlign()I

    move-result v8

    and-int/lit8 v10, v8, 0x6

    const/4 v11, 0x6

    const/4 v12, 0x2

    if-ne v10, v12, :cond_2

    .line 505
    iget-object v13, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const-string v14, "text-anchor: end; "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_2
    if-ne v10, v11, :cond_3

    .line 507
    iget-object v13, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const-string v14, "text-anchor: middle; "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 510
    :cond_3
    :goto_1
    iget-boolean v13, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->compatible:Z

    const-string v14, "dominant-baseline: alphabetic; "

    const/16 v15, 0x18

    if-eqz v13, :cond_4

    .line 511
    iget-object v13, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_2

    :cond_4
    if-eqz v7, :cond_5

    .line 514
    const-string v13, "writing-mode"

    const-string v14, "tb"

    invoke-interface {v3, v13, v14}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    and-int/lit8 v13, v8, 0x18

    if-ne v13, v15, :cond_6

    .line 517
    iget-object v13, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_2

    .line 519
    :cond_6
    iget-object v13, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const-string v14, "dominant-baseline: text-before-edge; "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_2
    and-int/lit16 v13, v8, 0x100

    const/16 v14, 0x100

    if-eq v13, v14, :cond_7

    and-int/lit16 v13, v1, 0x80

    if-lez v13, :cond_8

    .line 525
    :cond_7
    iget-object v13, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const-string v14, "unicode-bidi: bidi-override; direction: rtl; "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 528
    :cond_8
    iget-object v13, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v13}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getTextSpace()I

    move-result v13

    if-lez v13, :cond_9

    .line 529
    iget-object v13, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const-string v14, "word-spacing: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v13

    iget-object v14, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v14}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getTextSpace()I

    move-result v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v13

    const-string v14, "; "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 532
    :cond_9
    iget-object v13, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v13}, Ljava/lang/StringBuffer;->length()I

    move-result v13

    if-lez v13, :cond_a

    .line 533
    iget-object v13, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v13}, Ljava/lang/StringBuffer;->length()I

    move-result v14

    sub-int/2addr v14, v5

    invoke-virtual {v13, v14}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 534
    iget-object v13, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v13}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v14, "style"

    invoke-interface {v3, v14, v13}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 537
    :cond_a
    const-string v13, "stroke"

    const-string v14, "none"

    invoke-interface {v3, v13, v14}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    and-int/lit8 v13, v8, 0x1

    if-ne v13, v5, :cond_b

    .line 540
    iget-object v14, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v14}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getCurrentX()I

    move-result v14

    move/from16 v16, v15

    .line 541
    iget-object v15, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v15}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getCurrentY()I

    move-result v15

    goto :goto_3

    :cond_b
    move/from16 v16, v15

    move/from16 v14, p1

    move/from16 v15, p2

    :goto_3
    move/from16 v17, v5

    .line 545
    iget-object v5, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move/from16 v19, v7

    int-to-double v6, v14

    invoke-virtual {v5, v6, v7}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v5

    double-to-int v5, v5

    .line 547
    const-string v6, " "

    const-string v7, "x"

    if-eqz v19, :cond_d

    .line 548
    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v3, v7, v11}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 549
    iget-object v11, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v11}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v11

    if-eqz v11, :cond_c

    iget-object v11, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v11}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v11

    invoke-virtual {v11}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getFontSize()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v11

    move-object/from16 v1, p6

    move/from16 v23, v4

    move/from16 v24, v5

    move/from16 v22, v8

    goto/16 :goto_a

    :cond_c
    move-object/from16 v1, p6

    move/from16 v23, v4

    move/from16 v24, v5

    move/from16 v22, v8

    const/4 v11, 0x0

    goto/16 :goto_a

    .line 551
    :cond_d
    iget-object v11, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v11}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v11

    if-eqz v11, :cond_e

    .line 552
    iget-object v11, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v11}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v11

    invoke-virtual {v11}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getCharset()I

    move-result v11

    move-object/from16 v12, p6

    invoke-static {v11, v2, v12}, Lnet/arnx/wmf2svg/gdi/GdiUtils;->fixTextDx(I[B[I)[I

    move-result-object v11

    goto :goto_4

    :cond_e
    move-object/from16 v12, p6

    move-object v11, v12

    :goto_4
    if-eqz v11, :cond_15

    .line 555
    array-length v12, v11

    if-lez v12, :cond_15

    const/4 v12, 0x0

    const/16 v21, 0x0

    .line 556
    :goto_5
    array-length v1, v11

    if-ge v12, v1, :cond_f

    .line 557
    aget v1, v11, v12

    add-int v21, v21, v1

    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    :cond_f
    const/4 v1, 0x2

    if-ne v10, v1, :cond_10

    .line 563
    array-length v1, v11

    add-int/lit8 v1, v1, -0x1

    aget v1, v11, v1

    sub-int v1, v21, v1

    :goto_6
    sub-int v1, v14, v1

    goto :goto_7

    :cond_10
    const/4 v1, 0x6

    if-ne v10, v1, :cond_11

    .line 565
    array-length v1, v11

    add-int/lit8 v1, v1, -0x1

    aget v1, v11, v1

    sub-int v1, v21, v1

    const/16 v20, 0x2

    div-int/lit8 v1, v1, 0x2

    goto :goto_6

    :cond_11
    move v1, v14

    .line 568
    :goto_7
    iget-object v12, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    move/from16 p2, v1

    const/4 v1, 0x0

    invoke-virtual {v12, v1}, Ljava/lang/StringBuffer;->setLength(I)V

    move/from16 v1, p2

    move/from16 v22, v8

    const/4 v12, 0x0

    .line 569
    :goto_8
    array-length v8, v11

    if-ge v12, v8, :cond_13

    if-lez v12, :cond_12

    .line 570
    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 571
    :cond_12
    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    move-object/from16 p2, v11

    iget-object v11, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move/from16 v23, v4

    move/from16 v24, v5

    int-to-double v4, v1

    invoke-virtual {v11, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v4

    double-to-int v4, v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 572
    aget v4, p2, v12

    add-int/2addr v1, v4

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v11, p2

    move/from16 v4, v23

    move/from16 v5, v24

    goto :goto_8

    :cond_13
    move/from16 v23, v4

    move/from16 v24, v5

    move-object/from16 p2, v11

    move/from16 v4, v17

    if-ne v13, v4, :cond_14

    .line 575
    iget-object v4, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    const/4 v5, 0x0

    invoke-virtual {v4, v1, v15, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->moveToEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    .line 577
    :cond_14
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v7, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v1, p2

    move/from16 v11, v21

    goto :goto_a

    :cond_15
    move/from16 v23, v4

    move/from16 v24, v5

    move/from16 v22, v8

    move-object/from16 p2, v11

    .line 579
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v1

    if-eqz v1, :cond_16

    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v1

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getFontSize()I

    move-result v1

    array-length v4, v2

    mul-int/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v20, 0x2

    div-int/lit8 v1, v1, 0x2

    goto :goto_9

    :cond_16
    const/4 v1, 0x0

    .line 580
    :goto_9
    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v7, v4}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    move v11, v1

    move-object/from16 v1, p2

    .line 585
    :goto_a
    iget-object v4, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move-object v5, v9

    int-to-double v8, v15

    invoke-virtual {v4, v8, v9}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v8

    double-to-int v4, v8

    .line 587
    const-string v12, "y"

    if-eqz v19, :cond_20

    const/16 p2, 0x3

    .line 588
    iget-object v9, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v9}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v9

    if-eqz v9, :cond_17

    .line 589
    iget-object v9, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v9}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v9

    invoke-virtual {v9}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getCharset()I

    move-result v9

    invoke-static {v9, v2, v1}, Lnet/arnx/wmf2svg/gdi/GdiUtils;->fixTextDx(I[B[I)[I

    move-result-object v1

    .line 592
    :cond_17
    iget-object v9, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const/4 v8, 0x0

    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->setLength(I)V

    if-nez v22, :cond_18

    .line 594
    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    iget-object v9, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v9}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getHeight()I

    move-result v21

    move-object/from16 v25, v5

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->abs(I)I

    move-result v5

    move/from16 v21, v11

    move-object/from16 v26, v12

    int-to-double v11, v5

    invoke-virtual {v9, v11, v12}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide v11

    double-to-int v5, v11

    add-int/2addr v5, v4

    invoke-virtual {v8, v5}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    goto :goto_b

    :cond_18
    move-object/from16 v25, v5

    move/from16 v21, v11

    move-object/from16 v26, v12

    .line 596
    iget-object v5, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    :goto_b
    if-eqz v1, :cond_1e

    .line 599
    array-length v5, v1

    if-lez v5, :cond_1e

    const/4 v5, 0x0

    const/4 v8, 0x0

    .line 600
    :goto_c
    array-length v9, v1

    const/16 v17, 0x1

    add-int/lit8 v9, v9, -0x1

    if-ge v5, v9, :cond_19

    .line 601
    aget v9, v1, v5

    add-int/2addr v8, v9

    add-int/lit8 v5, v5, 0x1

    goto :goto_c

    :cond_19
    const/4 v5, 0x2

    if-ne v10, v5, :cond_1a

    .line 607
    array-length v5, v1

    add-int/lit8 v5, v5, -0x1

    aget v5, v1, v5

    sub-int v5, v8, v5

    :goto_d
    sub-int v5, v15, v5

    goto :goto_e

    :cond_1a
    const/4 v5, 0x6

    if-ne v10, v5, :cond_1b

    .line 609
    array-length v5, v1

    add-int/lit8 v5, v5, -0x1

    aget v5, v1, v5

    sub-int v5, v8, v5

    const/16 v20, 0x2

    div-int/lit8 v5, v5, 0x2

    goto :goto_d

    :cond_1b
    move v5, v15

    :goto_e
    const/4 v9, 0x0

    .line 612
    :goto_f
    array-length v11, v1

    if-ge v9, v11, :cond_1c

    .line 613
    iget-object v11, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 614
    iget-object v11, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    iget-object v12, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move/from16 v27, v8

    move/from16 v28, v9

    int-to-double v8, v5

    invoke-virtual {v12, v8, v9}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v8

    double-to-int v8, v8

    invoke-virtual {v11, v8}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 615
    aget v8, v1, v28

    add-int/2addr v5, v8

    add-int/lit8 v9, v28, 0x1

    move/from16 v8, v27

    goto :goto_f

    :cond_1c
    move/from16 v27, v8

    const/4 v8, 0x1

    if-ne v13, v8, :cond_1d

    .line 619
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    const/4 v6, 0x0

    invoke-virtual {v1, v14, v5, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->moveToEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    goto :goto_10

    :cond_1d
    const/4 v6, 0x0

    goto :goto_10

    :cond_1e
    const/4 v6, 0x0

    .line 622
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v1

    if-eqz v1, :cond_1f

    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v1

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getFontSize()I

    move-result v1

    array-length v5, v2

    mul-int/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v20, 0x2

    div-int/lit8 v1, v1, 0x2

    move/from16 v27, v1

    goto :goto_10

    :cond_1f
    const/16 v27, 0x0

    .line 624
    :goto_10
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v5, v26

    invoke-interface {v3, v5, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    move/from16 v1, v27

    goto/16 :goto_12

    :cond_20
    move-object/from16 v25, v5

    move/from16 v21, v11

    move-object v5, v12

    const/16 p2, 0x3

    const/4 v6, 0x0

    .line 626
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v1

    if-eqz v1, :cond_21

    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v1

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getFontSize()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    goto :goto_11

    :cond_21
    const/4 v1, 0x0

    .line 627
    :goto_11
    iget-boolean v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->compatible:Z

    if-eqz v8, :cond_24

    and-int/lit8 v8, v22, 0x18

    if-nez v8, :cond_22

    .line 629
    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    const-wide v26, 0x3fec28f5c28f5c29L    # 0.88

    int-to-double v11, v1

    mul-double v11, v11, v26

    invoke-virtual {v8, v11, v12}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide v8

    double-to-int v8, v8

    add-int/2addr v8, v4

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v5, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_12

    :cond_22
    const/16 v9, 0x8

    const-wide v26, 0x3fec28f5c28f5c29L    # 0.88

    if-ne v8, v9, :cond_23

    .line 631
    aget v8, p4, p2

    add-int/2addr v8, v4

    const/16 v17, 0x1

    aget v9, p4, v17

    sub-int/2addr v8, v9

    iget-object v9, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double v11, v1

    mul-double v11, v11, v26

    invoke-virtual {v9, v11, v12}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide v11

    double-to-int v9, v11

    add-int/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v5, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_12

    .line 633
    :cond_23
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v5, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_12

    :cond_24
    and-int/lit8 v8, v22, 0x18

    const/16 v9, 0x8

    if-ne v8, v9, :cond_25

    if-eqz p4, :cond_25

    .line 637
    aget v8, p4, p2

    add-int/2addr v8, v4

    const/16 v17, 0x1

    aget v9, p4, v17

    sub-int/2addr v8, v9

    iget-object v9, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double v11, v1

    invoke-virtual {v9, v11, v12}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide v11

    double-to-int v9, v11

    sub-int/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v5, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_12

    .line 639
    :cond_25
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v5, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 645
    :goto_12
    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBkMode()I

    move-result v8

    const/4 v9, 0x4

    const-string v11, "height"

    const-string v12, "width"

    const-string v13, "rect"

    const/4 v6, 0x2

    if-eq v8, v6, :cond_27

    and-int/lit8 v6, p3, 0x2

    if-lez v6, :cond_26

    goto :goto_13

    :cond_26
    move-object/from16 v6, p4

    move/from16 v19, v9

    const/4 v1, 0x0

    goto/16 :goto_1b

    :cond_27
    :goto_13
    if-nez p4, :cond_31

    .line 646
    iget-object v6, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v6

    if-eqz v6, :cond_31

    .line 647
    new-array v6, v9, [I

    if-eqz v19, :cond_2c

    and-int/lit8 v8, v22, 0x18

    move/from16 v19, v9

    const/16 v9, 0x8

    if-ne v8, v9, :cond_28

    sub-int v14, v14, v21

    const/16 v18, 0x0

    .line 650
    aput v14, v6, v18

    move v9, v15

    move/from16 v8, v21

    :goto_14
    const/4 v14, 0x2

    goto :goto_15

    :cond_28
    move/from16 v9, v16

    const/16 v18, 0x0

    if-ne v8, v9, :cond_29

    move v9, v15

    move/from16 v8, v21

    move/from16 v21, v14

    int-to-double v14, v8

    const-wide v26, 0x3feb333333333333L    # 0.85

    mul-double v14, v14, v26

    double-to-int v14, v14

    sub-int v14, v21, v14

    .line 652
    aput v14, v6, v18

    goto :goto_14

    :cond_29
    move v9, v15

    move/from16 v8, v21

    move/from16 v21, v14

    .line 654
    aput v21, v6, v18

    goto :goto_14

    :goto_15
    if-ne v10, v14, :cond_2a

    sub-int v15, v9, v1

    const/16 v17, 0x1

    .line 657
    aput v15, v6, v17

    goto :goto_18

    :cond_2a
    const/4 v14, 0x6

    const/16 v17, 0x1

    if-ne v10, v14, :cond_2b

    .line 659
    div-int/lit8 v10, v1, 0x2

    sub-int v15, v9, v10

    aput v15, v6, v17

    goto :goto_18

    .line 661
    :cond_2b
    aput v9, v6, v17

    const/16 v17, 0x1

    goto :goto_18

    :cond_2c
    move/from16 v19, v9

    move v9, v15

    move/from16 v8, v21

    move/from16 v21, v14

    const/4 v14, 0x2

    if-ne v10, v14, :cond_2d

    sub-int v14, v21, v8

    const/16 v18, 0x0

    .line 665
    aput v14, v6, v18

    :goto_16
    const/16 v10, 0x18

    goto :goto_17

    :cond_2d
    const/4 v14, 0x6

    const/16 v18, 0x0

    if-ne v10, v14, :cond_2e

    .line 667
    div-int/lit8 v10, v8, 0x2

    sub-int v14, v21, v10

    aput v14, v6, v18

    goto :goto_16

    .line 669
    :cond_2e
    aput v21, v6, v18

    goto :goto_16

    :goto_17
    and-int/lit8 v14, v22, 0x18

    const/16 v15, 0x8

    if-ne v14, v15, :cond_2f

    sub-int v15, v9, v1

    const/16 v17, 0x1

    .line 672
    aput v15, v6, v17

    :goto_18
    const/16 v18, 0x0

    goto :goto_19

    :cond_2f
    const/16 v17, 0x1

    if-ne v14, v10, :cond_30

    int-to-double v14, v1

    const-wide v21, 0x3feb333333333333L    # 0.85

    mul-double v14, v14, v21

    double-to-int v10, v14

    sub-int v15, v9, v10

    .line 674
    aput v15, v6, v17

    goto :goto_18

    .line 676
    :cond_30
    aput v9, v6, v17

    goto :goto_18

    .line 679
    :goto_19
    aget v9, v6, v18

    add-int/2addr v9, v8

    const/16 v20, 0x2

    aput v9, v6, v20

    .line 680
    aget v8, v6, v17

    add-int/2addr v8, v1

    aput v8, v6, p2

    goto :goto_1a

    :cond_31
    move/from16 v19, v9

    move-object/from16 v6, p4

    .line 682
    :goto_1a
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {v1, v13}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    .line 683
    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    const/16 v18, 0x0

    aget v9, v6, v18

    int-to-double v9, v9

    invoke-virtual {v8, v9, v10}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v8

    double-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v7, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 684
    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    const/16 v17, 0x1

    aget v9, v6, v17

    int-to-double v9, v9

    invoke-virtual {v8, v9, v10}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v8

    double-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v5, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 685
    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    const/16 v20, 0x2

    aget v9, v6, v20

    const/16 v18, 0x0

    aget v10, v6, v18

    sub-int/2addr v9, v10

    int-to-double v9, v9

    invoke-virtual {v8, v9, v10}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v8

    double-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v12, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 686
    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    aget v9, v6, p2

    const/16 v17, 0x1

    aget v10, v6, v17

    sub-int/2addr v9, v10

    int-to-double v9, v9

    invoke-virtual {v8, v9, v10}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide v8

    double-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v11, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 687
    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBkColor()I

    move-result v8

    invoke-static {v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgObject;->toColor(I)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v9, v25

    invoke-interface {v1, v9, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1b
    and-int/lit8 v8, p3, 0x4

    .line 691
    const-string v9, ")"

    if-lez v8, :cond_32

    .line 692
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "clipPath"

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v14, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->clipPathNo:I

    add-int/lit8 v15, v14, 0x1

    iput v15, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->clipPathNo:I

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 693
    iget-object v14, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {v14, v10}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v10

    .line 694
    const-string v14, "id"

    invoke-interface {v10, v14, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v15, 0x1

    .line 695
    invoke-interface {v10, v14, v15}, Lorg/w3c/dom/Element;->setIdAttribute(Ljava/lang/String;Z)V

    .line 697
    iget-object v14, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {v14, v13}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v13

    .line 698
    iget-object v14, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move/from16 v17, v15

    const/16 v18, 0x0

    aget v15, v6, v18

    move-object/from16 p4, v1

    int-to-double v1, v15

    invoke-virtual {v14, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v1

    double-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v13, v7, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 699
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    aget v2, v6, v17

    int-to-double v14, v2

    invoke-virtual {v1, v14, v15}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v1

    double-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v13, v5, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 700
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    const/16 v20, 0x2

    aget v2, v6, v20

    const/16 v18, 0x0

    aget v5, v6, v18

    sub-int/2addr v2, v5

    int-to-double v14, v2

    invoke-virtual {v1, v14, v15}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v1

    double-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v13, v12, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 701
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    aget v2, v6, p2

    const/16 v17, 0x1

    aget v5, v6, v17

    sub-int/2addr v2, v5

    int-to-double v5, v2

    invoke-virtual {v1, v5, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide v1

    double-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v13, v11, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 703
    invoke-interface {v10, v13}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 704
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "url(#"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "clip-path"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    move-object v7, v10

    goto :goto_1c

    :cond_32
    move-object/from16 p4, v1

    const/4 v7, 0x0

    .line 708
    :goto_1c
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v1

    if-eqz v1, :cond_33

    .line 709
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v1

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getCharset()I

    move-result v1

    move-object/from16 v2, p5

    invoke-static {v2, v1}, Lnet/arnx/wmf2svg/gdi/GdiUtils;->convertString([BI)Ljava/lang/String;

    move-result-object v1

    goto :goto_1d

    :cond_33
    move-object/from16 v2, p5

    const/4 v15, 0x1

    .line 711
    invoke-static {v2, v15}, Lnet/arnx/wmf2svg/gdi/GdiUtils;->convertString([BI)Ljava/lang/String;

    move-result-object v1

    .line 714
    :goto_1d
    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v2

    if-eqz v2, :cond_34

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v2

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getLang()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_34

    .line 715
    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v2

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getLang()Ljava/lang/String;

    move-result-object v2

    const-string v5, "xml:lang"

    invoke-interface {v3, v5, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 718
    :cond_34
    const-string v2, "xml:space"

    const-string v5, "preserve"

    invoke-interface {v3, v2, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 719
    invoke-direct {v0, v3, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->appendText(Lorg/w3c/dom/Element;Ljava/lang/String;)V

    if-nez p4, :cond_35

    if-eqz v7, :cond_38

    .line 722
    :cond_35
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v2, "g"

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    if-eqz p4, :cond_36

    move-object/from16 v2, p4

    .line 723
    invoke-interface {v1, v2}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :cond_36
    if-eqz v7, :cond_37

    .line 724
    invoke-interface {v1, v7}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 725
    :cond_37
    invoke-interface {v1, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    move-object v3, v1

    :cond_38
    if-eqz v23, :cond_39

    .line 730
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "rotate("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v6, v23

    neg-int v2, v6

    int-to-double v5, v2

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    div-double/2addr v5, v7

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, v24

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "transform"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 732
    :cond_39
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {v1, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void
.end method

.method public fillRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;Lnet/arnx/wmf2svg/gdi/GdiBrush;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    .line 738
    :cond_0
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v1, "use"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 739
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "url(#"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->nameMap:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ")"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, "xlink:href"

    invoke-interface {v0, v3, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 740
    const-string p1, "class"

    invoke-direct {p0, p2}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getClassString(Lnet/arnx/wmf2svg/gdi/GdiObject;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, p1, v3}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 741
    check-cast p2, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    .line 742
    invoke-virtual {p2}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getStyle()I

    move-result p1

    const/4 v3, 0x2

    if-ne p1, v3, :cond_1

    .line 743
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "pattern"

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->patternNo:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->patternNo:I

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 744
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "fill"

    invoke-interface {v0, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 745
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defsNode:Lorg/w3c/dom/Element;

    invoke-virtual {p2, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->createFillPattern(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p1

    invoke-interface {v1, p1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 747
    :cond_1
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {p1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void
.end method

.method public floodFill(III)V
    .locals 0

    .line 752
    sget-object p1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->log:Ljava/util/logging/Logger;

    const-string p2, "not implemented: floodFill"

    invoke-virtual {p1, p2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    return-void
.end method

.method public footer()V
    .locals 5

    .line 1296
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {v0}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v0

    .line 1297
    const-string v1, "width"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Element;->hasAttribute(Ljava/lang/String;)Z

    move-result v2

    const-string v3, ""

    if-nez v2, :cond_0

    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getWindowWidth()I

    move-result v2

    if-eqz v2, :cond_0

    .line 1298
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getWindowWidth()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1300
    :cond_0
    const-string v1, "height"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Element;->hasAttribute(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getWindowHeight()I

    move-result v2

    if-eqz v2, :cond_1

    .line 1301
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getWindowHeight()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1303
    :cond_1
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getWindowWidth()I

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getWindowHeight()I

    move-result v1

    if-eqz v1, :cond_2

    .line 1304
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "0 0 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getWindowWidth()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getWindowHeight()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "viewBox"

    invoke-interface {v0, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1305
    const-string v1, "preserveAspectRatio"

    const-string v2, "none"

    invoke-interface {v0, v1, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1307
    :cond_2
    const-string v1, "stroke-linecap"

    const-string v2, "round"

    invoke-interface {v0, v1, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1308
    const-string v1, "fill-rule"

    const-string v2, "evenodd"

    invoke-interface {v0, v1, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1310
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->styleNode:Lorg/w3c/dom/Element;

    invoke-interface {v1}, Lorg/w3c/dom/Element;->hasChildNodes()Z

    move-result v1

    if-nez v1, :cond_3

    .line 1311
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->styleNode:Lorg/w3c/dom/Element;

    invoke-interface {v0, v1}, Lorg/w3c/dom/Element;->removeChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto :goto_0

    .line 1313
    :cond_3
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->styleNode:Lorg/w3c/dom/Element;

    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v3, "\n"

    invoke-interface {v2, v3}, Lorg/w3c/dom/Document;->createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;

    move-result-object v2

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->styleNode:Lorg/w3c/dom/Element;

    invoke-interface {v3}, Lorg/w3c/dom/Element;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lorg/w3c/dom/Element;->insertBefore(Lorg/w3c/dom/Node;Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 1316
    :goto_0
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defsNode:Lorg/w3c/dom/Element;

    invoke-interface {v1}, Lorg/w3c/dom/Element;->hasChildNodes()Z

    move-result v1

    if-nez v1, :cond_4

    .line 1317
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defsNode:Lorg/w3c/dom/Element;

    invoke-interface {v0, v1}, Lorg/w3c/dom/Element;->removeChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :cond_4
    return-void
.end method

.method public frameRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;Lnet/arnx/wmf2svg/gdi/GdiBrush;II)V
    .locals 0

    .line 757
    sget-object p1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->log:Ljava/util/logging/Logger;

    const-string p2, "not implemented: frameRgn"

    invoke-virtual {p1, p2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    return-void
.end method

.method public getDC()Lnet/arnx/wmf2svg/gdi/svg/SvgDc;
    .locals 1

    .line 172
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    return-object v0
.end method

.method public getDefsElement()Lorg/w3c/dom/Element;
    .locals 1

    .line 184
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defsNode:Lorg/w3c/dom/Element;

    return-object v0
.end method

.method public getDocument()Lorg/w3c/dom/Document;
    .locals 1

    .line 180
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    return-object v0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 176
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->props:Ljava/util/Properties;

    invoke-virtual {v0, p1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getStyleElement()Lorg/w3c/dom/Element;
    .locals 1

    .line 188
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->styleNode:Lorg/w3c/dom/Element;

    return-object v0
.end method

.method public header()V
    .locals 1

    .line 207
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    if-nez v0, :cond_0

    .line 208
    invoke-direct {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->init()V

    :cond_0
    return-void
.end method

.method public intersectClipRect(IIII)V
    .locals 0

    .line 762
    sget-object p1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->log:Ljava/util/logging/Logger;

    const-string p2, "not implemented: intersectClipRect"

    invoke-virtual {p1, p2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    return-void
.end method

.method public invertRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 768
    :cond_0
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v1, "use"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 769
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "url(#"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->nameMap:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ")"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "xlink:href"

    invoke-interface {v0, v1, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 770
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    const-wide/32 v1, 0x550009

    invoke-virtual {p1, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getRopFilter(J)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 772
    const-string v1, "filter"

    invoke-interface {v0, v1, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 774
    :cond_1
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {p1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void
.end method

.method public isCompatible()Z
    .locals 1

    .line 160
    iget-boolean v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->compatible:Z

    return v0
.end method

.method public isReplaceSymbolFont()Z
    .locals 1

    .line 168
    iget-boolean v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->replaceSymbolFont:Z

    return v0
.end method

.method public lineTo(II)V
    .locals 6

    .line 778
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v1, "line"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 779
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 780
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    invoke-direct {p0, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getClassString(Lnet/arnx/wmf2svg/gdi/GdiObject;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "class"

    invoke-interface {v0, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 783
    :cond_0
    const-string v1, "fill"

    const-string v2, "none"

    invoke-interface {v0, v1, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 785
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getCurrentX()I

    move-result v4

    int-to-double v4, v4

    invoke-virtual {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "x1"

    invoke-interface {v0, v3, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 786
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getCurrentY()I

    move-result v4

    int-to-double v4, v4

    invoke-virtual {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "y1"

    invoke-interface {v0, v3, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 787
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double v4, p1

    invoke-virtual {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "x2"

    invoke-interface {v0, v3, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 788
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double v3, p2

    invoke-virtual {v2, v3, v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v2

    double-to-int v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "y2"

    invoke-interface {v0, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 789
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {v1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 791
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->moveToEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    return-void
.end method

.method public moveToEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 1

    .line 795
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1, p2, p3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->moveToEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    return-void
.end method

.method public offsetClipRgn(II)V
    .locals 3

    .line 799
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1, p2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->offsetClipRgn(II)V

    .line 800
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getMask()Lorg/w3c/dom/Element;

    move-result-object p1

    if-eqz p1, :cond_3

    const/4 p2, 0x1

    .line 802
    invoke-interface {p1, p2}, Lorg/w3c/dom/Element;->cloneNode(Z)Lorg/w3c/dom/Node;

    move-result-object p1

    check-cast p1, Lorg/w3c/dom/Element;

    .line 803
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "mask"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->maskNo:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->maskNo:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 804
    const-string v1, "id"

    invoke-interface {p1, v1, p2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 805
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getOffsetClipX()I

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getOffsetClipY()I

    move-result v1

    if-eqz v1, :cond_1

    .line 806
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "translate("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getOffsetClipX()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getOffsetClipY()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "transform"

    invoke-interface {p1, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 808
    :cond_1
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defsNode:Lorg/w3c/dom/Element;

    invoke-interface {v1, p1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 810
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {v1}, Lorg/w3c/dom/Element;->hasChildNodes()Z

    move-result v1

    if-nez v1, :cond_2

    .line 811
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {v1}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v1

    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {v1, v2}, Lorg/w3c/dom/Element;->removeChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 813
    :cond_2
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v2, "g"

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    iput-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    .line 814
    invoke-interface {v1, v0, p2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 815
    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {p2}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object p2

    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {p2, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 817
    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {p2, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setMask(Lorg/w3c/dom/Element;)V

    :cond_3
    return-void
.end method

.method public offsetViewportOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 1

    .line 822
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1, p2, p3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->offsetViewportOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    return-void
.end method

.method public offsetWindowOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 1

    .line 826
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1, p2, p3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->offsetWindowOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    return-void
.end method

.method public paintRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;)V
    .locals 1

    .line 830
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->fillRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;Lnet/arnx/wmf2svg/gdi/GdiBrush;)V

    return-void
.end method

.method public patBlt(IIIIJ)V
    .locals 0

    .line 835
    sget-object p1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->log:Ljava/util/logging/Logger;

    const-string p2, "not implemented: patBlt"

    invoke-virtual {p1, p2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    return-void
.end method

.method public pie(IIIIIIII)V
    .locals 27

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    sub-int v9, v3, v1

    .line 840
    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    int-to-double v9, v9

    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    div-double/2addr v9, v11

    sub-int v13, v4, v2

    .line 841
    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v13

    int-to-double v13, v13

    div-double/2addr v13, v11

    const-wide/16 v11, 0x0

    cmpg-double v15, v9, v11

    if-lez v15, :cond_6

    cmpg-double v15, v13, v11

    if-gtz v15, :cond_0

    goto/16 :goto_2

    .line 844
    :cond_0
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    move-wide v15, v11

    int-to-double v11, v1

    add-double/2addr v11, v9

    .line 845
    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-double v1, v1

    add-double/2addr v1, v13

    if-ne v5, v7, :cond_2

    if-ne v6, v8, :cond_2

    cmpl-double v3, v9, v13

    .line 849
    const-string v4, "cy"

    const-string v5, "cx"

    const-string v6, ""

    if-nez v3, :cond_1

    .line 850
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v7, "circle"

    invoke-interface {v3, v7}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 851
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v8, v11, v12}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v11

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v5, v7}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 852
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v7, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v1

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v4, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 853
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2, v9, v10}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "r"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 855
    :cond_1
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v7, "ellipse"

    invoke-interface {v3, v7}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 856
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v8, v11, v12}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v11

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v5, v7}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 857
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v7, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v1

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v4, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 858
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2, v9, v10}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "rx"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 859
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2, v13, v14}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ry"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_2
    int-to-double v3, v6

    sub-double/2addr v3, v1

    mul-double/2addr v3, v9

    int-to-double v5, v5

    sub-double/2addr v5, v11

    mul-double/2addr v5, v13

    .line 862
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v3

    .line 863
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double/2addr v5, v9

    .line 864
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    mul-double/2addr v3, v13

    move-wide/from16 v17, v13

    int-to-double v13, v8

    sub-double/2addr v13, v1

    mul-double/2addr v13, v9

    int-to-double v7, v7

    sub-double/2addr v7, v11

    mul-double v7, v7, v17

    .line 866
    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v7

    .line 867
    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    mul-double/2addr v13, v9

    .line 868
    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    mul-double v7, v7, v17

    sub-double v19, v13, v5

    move-wide/from16 p1, v7

    neg-double v7, v3

    mul-double v21, v19, v7

    sub-double v23, p1, v3

    move-wide/from16 p3, v3

    neg-double v3, v5

    mul-double v25, v23, v3

    move-wide/from16 p5, v3

    sub-double v3, v21, v25

    mul-double v19, v19, p5

    mul-double v23, v23, v7

    add-double v7, v19, v23

    .line 870
    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v3

    .line 872
    iget-object v7, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v8, "path"

    invoke-interface {v7, v8}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v7

    .line 873
    new-instance v8, Ljava/lang/StringBuilder;

    move-wide/from16 v19, v15

    const-string v15, "M "

    invoke-direct {v8, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v15, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move-wide/from16 p5, v3

    invoke-virtual {v15, v11, v12}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v3

    invoke-virtual {v8, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move-wide v15, v5

    invoke-virtual {v8, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " L "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move-wide/from16 v21, v1

    add-double v1, v15, v11

    .line 874
    invoke-virtual {v5, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v1

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    add-double v5, p3, v21

    invoke-virtual {v2, v5, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " A "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    .line 875
    invoke-virtual {v2, v9, v10}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move-wide/from16 v5, v17

    invoke-virtual {v2, v5, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " 0 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    cmpl-double v3, p5, v19

    if-lez v3, :cond_3

    .line 876
    const-string v3, "1"

    goto :goto_0

    :cond_3
    const-string v3, "0"

    :goto_0
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    add-double/2addr v13, v11

    .line 877
    invoke-virtual {v2, v13, v14}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    add-double v3, p1, v21

    invoke-virtual {v2, v3, v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Z"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 873
    const-string v2, "d"

    invoke-interface {v7, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    move-object v3, v7

    .line 880
    :goto_1
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    if-nez v1, :cond_4

    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 881
    :cond_4
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    .line 882
    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v2

    .line 881
    invoke-direct {v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getClassString(Lnet/arnx/wmf2svg/gdi/GdiObject;Lnet/arnx/wmf2svg/gdi/GdiObject;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "class"

    invoke-interface {v3, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 883
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    .line 884
    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getStyle()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_5

    .line 885
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pattern"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->patternNo:I

    add-int/lit8 v4, v2, 0x1

    iput v4, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->patternNo:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 886
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "url(#"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ")"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "fill"

    invoke-interface {v3, v4, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 887
    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defsNode:Lorg/w3c/dom/Element;

    iget-object v4, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v4

    invoke-virtual {v4, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->createFillPattern(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-interface {v2, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 890
    :cond_5
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {v1, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :cond_6
    :goto_2
    return-void
.end method

.method public placeableHeader(IIIII)V
    .locals 4

    .line 192
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    if-nez v0, :cond_0

    .line 193
    invoke-direct {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->init()V

    .line 196
    :cond_0
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    sub-int/2addr p3, p1

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p1

    sub-int/2addr p4, p2

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p2

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setWindowExtEx(IILnet/arnx/wmf2svg/gdi/Size;)V

    .line 197
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {p1, p5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setDpi(I)V

    .line 199
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {p1}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object p1

    .line 200
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p5, ""

    invoke-direct {p2, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 201
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p3

    int-to-double v0, p3

    iget-object p3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {p3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getDpi()I

    move-result p3

    int-to-double v2, p3

    div-double/2addr v0, v2

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "in"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 200
    const-string v0, "width"

    invoke-interface {p1, v0, p2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 203
    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p4

    int-to-double p4, p4

    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getDpi()I

    move-result v0

    int-to-double v0, v0

    div-double/2addr p4, v0

    invoke-virtual {p2, p4, p5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 202
    const-string p3, "height"

    invoke-interface {p1, p3, p2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public polyPolygon([[Lnet/arnx/wmf2svg/gdi/Point;)V
    .locals 10

    .line 941
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v1, "path"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 943
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 944
    :cond_0
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    .line 945
    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v2

    .line 944
    invoke-direct {p0, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getClassString(Lnet/arnx/wmf2svg/gdi/GdiObject;Lnet/arnx/wmf2svg/gdi/GdiObject;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "class"

    invoke-interface {v0, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 946
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    const/4 v2, 0x2

    if-eqz v1, :cond_1

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    .line 947
    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getStyle()I

    move-result v1

    if-ne v1, v2, :cond_1

    .line 948
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "pattern"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->patternNo:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->patternNo:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 949
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "url(#"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "fill"

    invoke-interface {v0, v4, v3}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 950
    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defsNode:Lorg/w3c/dom/Element;

    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v4

    invoke-virtual {v4, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->createFillPattern(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-interface {v3, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 952
    :cond_1
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPolyFillMode()I

    move-result v1

    if-ne v1, v2, :cond_2

    .line 953
    const-string v1, "fill-rule"

    const-string v2, "nonzero"

    invoke-interface {v0, v1, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 957
    :cond_2
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->setLength(I)V

    move v1, v2

    .line 958
    :goto_0
    array-length v3, p1

    if-ge v1, v3, :cond_8

    .line 959
    const-string v3, " "

    if-eqz v1, :cond_3

    .line 960
    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_3
    move v4, v2

    .line 962
    :goto_1
    aget-object v5, p1, v1

    array-length v5, v5

    if-ge v4, v5, :cond_7

    const/4 v5, 0x1

    if-nez v4, :cond_4

    .line 964
    iget-object v6, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const-string v7, "M "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_2

    :cond_4
    if-ne v4, v5, :cond_5

    .line 966
    iget-object v6, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const-string v7, " L "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 968
    :cond_5
    :goto_2
    iget-object v6, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    iget-object v7, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    aget-object v8, p1, v1

    aget-object v8, v8, v4

    iget v8, v8, Lnet/arnx/wmf2svg/gdi/Point;->x:I

    int-to-double v8, v8

    invoke-virtual {v7, v8, v9}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v7

    double-to-int v7, v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v7, ","

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 969
    iget-object v6, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    iget-object v7, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    aget-object v8, p1, v1

    aget-object v8, v8, v4

    iget v8, v8, Lnet/arnx/wmf2svg/gdi/Point;->y:I

    int-to-double v8, v8

    invoke-virtual {v7, v8, v9}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v7

    double-to-int v7, v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 970
    aget-object v6, p1, v1

    array-length v6, v6

    sub-int/2addr v6, v5

    if-ne v4, v6, :cond_6

    .line 971
    iget-object v5, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const-string v6, "z"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 975
    :cond_8
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "d"

    invoke-interface {v0, v1, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 976
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {p1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void
.end method

.method public polygon([Lnet/arnx/wmf2svg/gdi/Point;)V
    .locals 6

    .line 894
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v1, "polygon"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 896
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 897
    :cond_0
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    .line 898
    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v2

    .line 897
    invoke-direct {p0, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getClassString(Lnet/arnx/wmf2svg/gdi/GdiObject;Lnet/arnx/wmf2svg/gdi/GdiObject;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "class"

    invoke-interface {v0, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 899
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    const/4 v2, 0x2

    if-eqz v1, :cond_1

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    .line 900
    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getStyle()I

    move-result v1

    if-ne v1, v2, :cond_1

    .line 901
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "pattern"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->patternNo:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->patternNo:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 902
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "url(#"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "fill"

    invoke-interface {v0, v4, v3}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 903
    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defsNode:Lorg/w3c/dom/Element;

    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v4

    invoke-virtual {v4, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->createFillPattern(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-interface {v3, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 905
    :cond_1
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPolyFillMode()I

    move-result v1

    if-ne v1, v2, :cond_2

    .line 906
    const-string v1, "fill-rule"

    const-string v2, "nonzero"

    invoke-interface {v0, v1, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 910
    :cond_2
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 911
    :goto_0
    array-length v1, p1

    if-ge v2, v1, :cond_4

    if-eqz v2, :cond_3

    .line 913
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 915
    :cond_3
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    aget-object v4, p1, v2

    iget v4, v4, Lnet/arnx/wmf2svg/gdi/Point;->x:I

    int-to-double v4, v4

    invoke-virtual {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v3, ","

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 916
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    aget-object v4, p1, v2

    iget v4, v4, Lnet/arnx/wmf2svg/gdi/Point;->y:I

    int-to-double v4, v4

    invoke-virtual {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 918
    :cond_4
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "points"

    invoke-interface {v0, v1, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 919
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {p1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void
.end method

.method public polyline([Lnet/arnx/wmf2svg/gdi/Point;)V
    .locals 6

    .line 923
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v1, "polyline"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 924
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 925
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    invoke-direct {p0, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getClassString(Lnet/arnx/wmf2svg/gdi/GdiObject;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "class"

    invoke-interface {v0, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 927
    :cond_0
    const-string v1, "fill"

    const-string v2, "none"

    invoke-interface {v0, v1, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 929
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 930
    :goto_0
    array-length v1, p1

    if-ge v2, v1, :cond_2

    if-eqz v2, :cond_1

    .line 932
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 933
    :cond_1
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    aget-object v4, p1, v2

    iget v4, v4, Lnet/arnx/wmf2svg/gdi/Point;->x:I

    int-to-double v4, v4

    invoke-virtual {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v3, ","

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 934
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    aget-object v4, p1, v2

    iget v4, v4, Lnet/arnx/wmf2svg/gdi/Point;->y:I

    int-to-double v4, v4

    invoke-virtual {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 936
    :cond_2
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "points"

    invoke-interface {v0, v1, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 937
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {p1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void
.end method

.method public realizePalette()V
    .locals 2

    .line 981
    sget-object v0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->log:Ljava/util/logging/Logger;

    const-string v1, "not implemented: realizePalette"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    return-void
.end method

.method public rectangle(IIII)V
    .locals 6

    .line 1002
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v1, "rect"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 1004
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1005
    :cond_0
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    .line 1006
    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v2

    .line 1005
    invoke-direct {p0, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getClassString(Lnet/arnx/wmf2svg/gdi/GdiObject;Lnet/arnx/wmf2svg/gdi/GdiObject;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "class"

    invoke-interface {v0, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1007
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    .line 1008
    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getStyle()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 1009
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pattern"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->patternNo:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->patternNo:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1010
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "url(#"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "fill"

    invoke-interface {v0, v3, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1011
    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defsNode:Lorg/w3c/dom/Element;

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v3

    invoke-virtual {v3, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->createFillPattern(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-interface {v2, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 1015
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double v4, p1

    invoke-virtual {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "x"

    invoke-interface {v0, v3, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1016
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double v4, p2

    invoke-virtual {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "y"

    invoke-interface {v0, v3, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1017
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    sub-int/2addr p3, p1

    int-to-double v4, p3

    invoke-virtual {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v3

    double-to-int p1, v3

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "width"

    invoke-interface {v0, p3, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1018
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    sub-int/2addr p4, p2

    int-to-double v1, p4

    invoke-virtual {p3, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide p2

    double-to-int p2, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "height"

    invoke-interface {v0, p2, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1019
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {p1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void
.end method

.method public resizePalette(Lnet/arnx/wmf2svg/gdi/GdiPalette;)V
    .locals 1

    .line 1024
    sget-object p1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->log:Ljava/util/logging/Logger;

    const-string v0, "not implemented: ResizePalette"

    invoke-virtual {p1, v0}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    return-void
.end method

.method public restoreDC(I)V
    .locals 3

    if-gez p1, :cond_0

    neg-int p1, p1

    goto :goto_0

    .line 985
    :cond_0
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->saveDC:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    sub-int p1, v0, p1

    :goto_0
    const/4 v0, 0x0

    :goto_1
    if-ge v0, p1, :cond_1

    .line 987
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->saveDC:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    iput-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 990
    :cond_1
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {p1}, Lorg/w3c/dom/Element;->hasChildNodes()Z

    move-result p1

    if-nez p1, :cond_2

    .line 991
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {p1}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object p1

    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {p1, v0}, Lorg/w3c/dom/Element;->removeChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 993
    :cond_2
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v0, "g"

    invoke-interface {p1, v0}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p1

    iput-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    .line 994
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getMask()Lorg/w3c/dom/Element;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 996
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "url(#"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "id"

    invoke-interface {p1, v2}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ")"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "mask"

    invoke-interface {v0, v1, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 998
    :cond_3
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {p1}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object p1

    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {p1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void
.end method

.method public roundRect(IIIIII)V
    .locals 6

    .line 1028
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v1, "rect"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 1030
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1031
    :cond_0
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    move-result-object v1

    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    .line 1032
    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v2

    .line 1031
    invoke-direct {p0, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getClassString(Lnet/arnx/wmf2svg/gdi/GdiObject;Lnet/arnx/wmf2svg/gdi/GdiObject;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "class"

    invoke-interface {v0, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1033
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    .line 1034
    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v1

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getStyle()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 1035
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pattern"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->patternNo:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->patternNo:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1036
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "url(#"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "fill"

    invoke-interface {v0, v3, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1037
    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defsNode:Lorg/w3c/dom/Element;

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    move-result-object v3

    invoke-virtual {v3, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->createFillPattern(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-interface {v2, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 1041
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double v4, p1

    invoke-virtual {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "x"

    invoke-interface {v0, v3, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1042
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double v4, p2

    invoke-virtual {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "y"

    invoke-interface {v0, v3, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1043
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    sub-int/2addr p3, p1

    int-to-double v4, p3

    invoke-virtual {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v3

    double-to-int p1, v3

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "width"

    invoke-interface {v0, p3, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1044
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    sub-int/2addr p4, p2

    int-to-double v3, p4

    invoke-virtual {p3, v3, v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide p2

    double-to-int p2, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "height"

    invoke-interface {v0, p2, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1045
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double p3, p5

    invoke-virtual {p2, p3, p4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide p2

    double-to-int p2, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "rx"

    invoke-interface {v0, p2, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1046
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double p3, p6

    invoke-virtual {p2, p3, p4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide p2

    double-to-int p2, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ry"

    invoke-interface {v0, p2, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1047
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {p1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void
.end method

.method public scaleViewportExtEx(IIIILnet/arnx/wmf2svg/gdi/Size;)V
    .locals 6

    .line 1055
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->scaleViewportExtEx(IIIILnet/arnx/wmf2svg/gdi/Size;)V

    return-void
.end method

.method public scaleWindowExtEx(IIIILnet/arnx/wmf2svg/gdi/Size;)V
    .locals 6

    .line 1059
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->scaleWindowExtEx(IIIILnet/arnx/wmf2svg/gdi/Size;)V

    return-void
.end method

.method public selectClipRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;)V
    .locals 8

    .line 1063
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {v0}, Lorg/w3c/dom/Element;->hasChildNodes()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1064
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {v0}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v0

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {v0, v1}, Lorg/w3c/dom/Element;->removeChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 1066
    :cond_0
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v1, "g"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    if-eqz p1, :cond_3

    .line 1069
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v1, "mask"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 1070
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->maskNo:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->maskNo:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "id"

    invoke-interface {v0, v3, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    .line 1071
    invoke-interface {v0, v3, v2}, Lorg/w3c/dom/Element;->setIdAttribute(Ljava/lang/String;Z)V

    .line 1073
    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getOffsetClipX()I

    move-result v2

    const-string v4, ")"

    if-nez v2, :cond_1

    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getOffsetClipY()I

    move-result v2

    if-eqz v2, :cond_2

    .line 1074
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "translate("

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getOffsetClipX()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ","

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getOffsetClipY()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "transform"

    invoke-interface {v0, v5, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1076
    :cond_2
    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->defsNode:Lorg/w3c/dom/Element;

    invoke-interface {v2, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 1078
    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v5, "use"

    invoke-interface {v2, v5}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v2

    .line 1079
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "url(#"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->nameMap:Ljava/util/Map;

    invoke-interface {v7, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v5, "xlink:href"

    invoke-interface {v2, v5, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1080
    const-string p1, "fill"

    const-string v5, "white"

    invoke-interface {v2, p1, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1082
    invoke-interface {v0, v2}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 1084
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v3}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1087
    :cond_3
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-interface {p1}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object p1

    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {p1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void
.end method

.method public selectObject(Lnet/arnx/wmf2svg/gdi/GdiObject;)V
    .locals 1

    .line 1091
    instance-of v0, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    if-eqz v0, :cond_0

    .line 1092
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    check-cast p1, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setBrush(Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;)V

    return-void

    .line 1093
    :cond_0
    instance-of v0, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    if-eqz v0, :cond_1

    .line 1094
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    check-cast p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setFont(Lnet/arnx/wmf2svg/gdi/svg/SvgFont;)V

    return-void

    .line 1095
    :cond_1
    instance-of v0, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    if-eqz v0, :cond_2

    .line 1096
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    check-cast p1, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setPen(Lnet/arnx/wmf2svg/gdi/svg/SvgPen;)V

    :cond_2
    return-void
.end method

.method public selectPalette(Lnet/arnx/wmf2svg/gdi/GdiPalette;Z)V
    .locals 0

    .line 1102
    sget-object p1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->log:Ljava/util/logging/Logger;

    const-string p2, "not implemented: selectPalette"

    invoke-virtual {p1, p2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    return-void
.end method

.method public setBkColor(I)V
    .locals 1

    .line 1106
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setBkColor(I)V

    return-void
.end method

.method public setBkMode(I)V
    .locals 1

    .line 1110
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setBkMode(I)V

    return-void
.end method

.method public setCompatible(Z)V
    .locals 0

    .line 156
    iput-boolean p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->compatible:Z

    return-void
.end method

.method public setDIBitsToDevice(IIIIIIII[BI)V
    .locals 13

    const-wide/32 v11, 0xcc0020

    move/from16 v7, p3

    move/from16 v8, p4

    move-object v0, p0

    move v1, p1

    move v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v9, p9

    move/from16 v10, p10

    .line 1115
    invoke-virtual/range {v0 .. v12}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->stretchDIBits(IIIIIIII[BIJ)V

    return-void
.end method

.method public setLayout(J)V
    .locals 1

    .line 1119
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1, p2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setLayout(J)V

    return-void
.end method

.method public setMapMode(I)V
    .locals 1

    .line 1123
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setMapMode(I)V

    return-void
.end method

.method public setMapperFlags(J)V
    .locals 1

    .line 1127
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1, p2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setMapperFlags(J)V

    return-void
.end method

.method public setPaletteEntries(Lnet/arnx/wmf2svg/gdi/GdiPalette;I[I)V
    .locals 0

    .line 1132
    sget-object p1, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->log:Ljava/util/logging/Logger;

    const-string p2, "not implemented: setPaletteEntries"

    invoke-virtual {p1, p2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    return-void
.end method

.method public setPixel(III)V
    .locals 5

    .line 1136
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v1, "rect"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 1137
    const-string v1, "stroke"

    const-string v2, "none"

    invoke-interface {v0, v1, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1138
    const-string v1, "fill"

    invoke-static {p3}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->toColor(I)Ljava/lang/String;

    move-result-object p3

    invoke-interface {v0, v1, p3}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1139
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double v3, p1

    invoke-virtual {v2, v3, v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v2

    double-to-int p1, v2

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "x"

    invoke-interface {v0, p3, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1140
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double v2, p2

    invoke-virtual {p3, v2, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide p2

    double-to-int p2, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "y"

    invoke-interface {v0, p2, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1141
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-virtual {p2, v2, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide p2

    double-to-int p2, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "width"

    invoke-interface {v0, p2, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1142
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {p2, v2, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide p2

    double-to-int p2, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "height"

    invoke-interface {v0, p2, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1143
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {p1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void
.end method

.method public setPolyFillMode(I)V
    .locals 1

    .line 1147
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setPolyFillMode(I)V

    return-void
.end method

.method public setROP2(I)V
    .locals 1

    .line 1155
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setROP2(I)V

    return-void
.end method

.method public setRelAbs(I)V
    .locals 1

    .line 1151
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setRelAbs(I)V

    return-void
.end method

.method public setReplaceSymbolFont(Z)V
    .locals 0

    .line 164
    iput-boolean p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->replaceSymbolFont:Z

    return-void
.end method

.method public setStretchBltMode(I)V
    .locals 1

    .line 1159
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setStretchBltMode(I)V

    return-void
.end method

.method public setTextAlign(I)V
    .locals 1

    .line 1163
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setTextAlign(I)V

    return-void
.end method

.method public setTextCharacterExtra(I)V
    .locals 1

    .line 1167
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setTextCharacterExtra(I)V

    return-void
.end method

.method public setTextColor(I)V
    .locals 1

    .line 1171
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setTextColor(I)V

    return-void
.end method

.method public setTextJustification(II)V
    .locals 3

    if-lez p2, :cond_0

    .line 1176
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double v1, p1

    invoke-virtual {v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v1

    double-to-int p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    div-int/2addr p1, p2

    invoke-virtual {v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setTextSpace(I)V

    :cond_0
    return-void
.end method

.method public setViewportExtEx(IILnet/arnx/wmf2svg/gdi/Size;)V
    .locals 1

    .line 1181
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1, p2, p3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setViewportExtEx(IILnet/arnx/wmf2svg/gdi/Size;)V

    return-void
.end method

.method public setViewportOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 1

    .line 1185
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1, p2, p3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setViewportOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    return-void
.end method

.method public setWindowExtEx(IILnet/arnx/wmf2svg/gdi/Size;)V
    .locals 1

    .line 1189
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1, p2, p3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setWindowExtEx(IILnet/arnx/wmf2svg/gdi/Size;)V

    return-void
.end method

.method public setWindowOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 1

    .line 1193
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, p1, p2, p3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->setWindowOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V

    return-void
.end method

.method public seveDC()V
    .locals 2

    .line 1051
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->saveDC:Ljava/util/LinkedList;

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public stretchBlt([BIIIIIIIIJ)V
    .locals 0

    .line 1198
    invoke-virtual/range {p0 .. p11}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dibStretchBlt([BIIIIIIIIJ)V

    return-void
.end method

.method public stretchDIBits(IIIIIIII[BIJ)V
    .locals 13

    move-object v0, p0

    move v2, p1

    move v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v1, p9

    move/from16 v10, p10

    move-wide/from16 v11, p11

    .line 1203
    invoke-direct/range {v0 .. v12}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->bmpToSvg([BIIIIIIIIIJ)V

    return-void
.end method

.method public textOut(II[B)V
    .locals 9

    .line 1207
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    const-string v1, "text"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 1211
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 1212
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v1

    invoke-direct {p0, v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getClassString(Lnet/arnx/wmf2svg/gdi/GdiObject;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "class"

    invoke-interface {v0, v4, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1213
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v1

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getFaceName()Ljava/lang/String;

    move-result-object v1

    const-string v4, "@"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1215
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v1

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getEscapement()I

    move-result v1

    add-int/lit16 v1, v1, -0xa8c

    move v4, v2

    goto :goto_0

    .line 1217
    :cond_0
    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object v1

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getEscapement()I

    move-result v1

    move v4, v3

    goto :goto_0

    :cond_1
    move v1, v3

    move v4, v1

    .line 1220
    :goto_0
    iget-object v5, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getTextColor()I

    move-result v5

    invoke-static {v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgObject;->toColor(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "fill"

    invoke-interface {v0, v6, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1223
    iget-object v5, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 1224
    iget-object v5, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getTextAlign()I

    move-result v5

    and-int/lit8 v6, v5, 0x6

    const/4 v7, 0x2

    if-ne v6, v7, :cond_2

    .line 1227
    iget-object v6, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const-string v7, "text-anchor: end; "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_2
    const/4 v7, 0x6

    if-ne v6, v7, :cond_3

    .line 1229
    iget-object v6, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const-string v7, "text-anchor: middle; "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_3
    :goto_1
    if-eqz v4, :cond_4

    .line 1233
    const-string v4, "writing-mode"

    const-string v6, "tb"

    invoke-interface {v0, v4, v6}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1234
    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const-string v6, "dominant-baseline: ideographic; "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_2

    :cond_4
    and-int/lit8 v4, v5, 0x18

    const/16 v6, 0x18

    if-ne v4, v6, :cond_5

    .line 1237
    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const-string v6, "dominant-baseline: alphabetic; "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_2

    .line 1239
    :cond_5
    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const-string v6, "dominant-baseline: text-before-edge; "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_2
    const/16 v4, 0x100

    and-int/2addr v5, v4

    if-ne v5, v4, :cond_6

    .line 1244
    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const-string v5, "unicode-bidi: bidi-override; direction: rtl; "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1247
    :cond_6
    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getTextSpace()I

    move-result v4

    if-lez v4, :cond_7

    .line 1248
    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "word-spacing: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getTextSpace()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "; "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1251
    :cond_7
    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    if-lez v4, :cond_8

    .line 1252
    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->length()I

    move-result v5

    sub-int/2addr v5, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 1253
    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "style"

    invoke-interface {v0, v5, v4}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1256
    :cond_8
    const-string v4, "stroke"

    const-string v5, "none"

    invoke-interface {v0, v4, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1258
    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double v5, p1

    invoke-virtual {v4, v5, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v4

    double-to-int p1, v4

    .line 1259
    iget-object v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    int-to-double v5, p2

    invoke-virtual {v4, v5, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v4

    double-to-int p2, v4

    .line 1260
    const-string v4, "x"

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1261
    const-string v4, "y"

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v1, :cond_9

    .line 1264
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "rotate("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    neg-int v1, v1

    int-to-double v5, v1

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    div-double/2addr v5, v7

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ", "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "transform"

    invoke-interface {v0, p2, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1268
    :cond_9
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object p1

    if-eqz p1, :cond_a

    .line 1269
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object p1

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getCharset()I

    move-result p1

    invoke-static {p3, p1}, Lnet/arnx/wmf2svg/gdi/GdiUtils;->convertString([BI)Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    .line 1271
    :cond_a
    invoke-static {p3, v2}, Lnet/arnx/wmf2svg/gdi/GdiUtils;->convertString([BI)Ljava/lang/String;

    move-result-object p1

    .line 1274
    :goto_3
    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {p2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getTextCharacterExtra()I

    move-result p2

    if-eqz p2, :cond_d

    .line 1275
    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 1277
    :goto_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    sub-int/2addr p2, v2

    if-ge v3, p2, :cond_c

    if-eqz v3, :cond_b

    .line 1279
    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    const-string p3, " "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1281
    :cond_b
    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    iget-object p3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {p3}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getTextCharacterExtra()I

    move-result v1

    int-to-double v4, v1

    invoke-virtual {p3, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v4

    double-to-int p3, v4

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 1284
    :cond_c
    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "dx"

    invoke-interface {v0, p3, p2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1287
    :cond_d
    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {p2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object p2

    if-eqz p2, :cond_e

    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {p2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object p2

    invoke-virtual {p2}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getLang()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_e

    .line 1288
    iget-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->dc:Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    invoke-virtual {p2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    move-result-object p2

    invoke-virtual {p2}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getLang()Ljava/lang/String;

    move-result-object p2

    const-string p3, "xml:lang"

    invoke-interface {v0, p3, p2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1290
    :cond_e
    const-string p2, "xml:space"

    const-string p3, "preserve"

    invoke-interface {v0, p2, p3}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1291
    invoke-direct {p0, v0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->appendText(Lorg/w3c/dom/Element;Ljava/lang/String;)V

    .line 1292
    iget-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->parentNode:Lorg/w3c/dom/Element;

    invoke-interface {p1, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void
.end method

.method public write(Ljava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    :try_start_0
    invoke-static {}, Ljavax/xml/transform/TransformerFactory;->newInstance()Ljavax/xml/transform/TransformerFactory;

    move-result-object v0

    .line 140
    invoke-virtual {v0}, Ljavax/xml/transform/TransformerFactory;->newTransformer()Ljavax/xml/transform/Transformer;

    move-result-object v0

    .line 141
    const-string v1, "method"

    const-string v2, "xml"

    invoke-virtual {v0, v1, v2}, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    const-string v1, "encoding"

    const-string v2, "UTF-8"

    invoke-virtual {v0, v1, v2}, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    const-string v1, "indent"

    const-string v2, "yes"

    invoke-virtual {v0, v1, v2}, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    const-string v1, "doctype-public"

    const-string v2, "-//W3C//DTD SVG 1.0//EN"

    invoke-virtual {v0, v1, v2}, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    const-string v1, "doctype-system"

    const-string v2, "http://www.w3.org/TR/2001/REC-SVG-20010904/DTD/svg10.dtd"

    invoke-virtual {v0, v1, v2}, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    new-instance v1, Ljavax/xml/transform/dom/DOMSource;

    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->doc:Lorg/w3c/dom/Document;

    invoke-direct {v1, v2}, Ljavax/xml/transform/dom/DOMSource;-><init>(Lorg/w3c/dom/Node;)V

    new-instance v2, Ljavax/xml/transform/stream/StreamResult;

    invoke-direct {v2, p1}, Ljavax/xml/transform/stream/StreamResult;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {v0, v1, v2}, Ljavax/xml/transform/Transformer;->transform(Ljavax/xml/transform/Source;Ljavax/xml/transform/Result;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 152
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    return-void

    :catch_0
    move-exception p1

    .line 150
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
