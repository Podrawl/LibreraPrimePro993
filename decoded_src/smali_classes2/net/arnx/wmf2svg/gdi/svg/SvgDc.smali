.class public Lnet/arnx/wmf2svg/gdi/svg/SvgDc;
.super Ljava/lang/Object;
.source "SvgDc.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private bkColor:I

.field private bkMode:I

.field private brush:Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

.field private cox:I

.field private coy:I

.field private cx:I

.field private cy:I

.field private dpi:I

.field private font:Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

.field private gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

.field private layout:J

.field private mapMode:I

.field private mapperFlags:J

.field private mask:Lorg/w3c/dom/Element;

.field private mx:D

.field private my:D

.field private pen:Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

.field private polyFillMode:I

.field private relAbsMode:I

.field private rop2Mode:I

.field private stretchBltMode:I

.field private textAlign:I

.field private textColor:I

.field private textDx:I

.field private textSpace:I

.field private vh:I

.field private vox:I

.field private voy:I

.field private vsx:D

.field private vsy:D

.field private vw:I

.field private vx:I

.field private vy:I

.field private wh:I

.field private wox:I

.field private woy:I

.field private wsx:D

.field private wsy:D

.field private ww:I

.field private wx:I

.field private wy:I


# direct methods
.method public constructor <init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;)V
    .locals 3

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x5a0

    .line 31
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->dpi:I

    const/4 v0, 0x0

    .line 34
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wx:I

    .line 35
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wy:I

    .line 36
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->ww:I

    .line 37
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wh:I

    .line 40
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wox:I

    .line 41
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->woy:I

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    .line 44
    iput-wide v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wsx:D

    .line 45
    iput-wide v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wsy:D

    .line 48
    iput-wide v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mx:D

    .line 49
    iput-wide v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->my:D

    .line 52
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vx:I

    .line 53
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vy:I

    .line 54
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vw:I

    .line 55
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vh:I

    .line 58
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vox:I

    .line 59
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->voy:I

    .line 62
    iput-wide v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vsx:D

    .line 63
    iput-wide v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vsy:D

    .line 66
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->cx:I

    .line 67
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->cy:I

    .line 70
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->cox:I

    .line 71
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->coy:I

    const/4 v1, 0x1

    .line 73
    iput v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mapMode:I

    const v2, 0xffffff

    .line 74
    iput v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->bkColor:I

    const/4 v2, 0x2

    .line 75
    iput v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->bkMode:I

    .line 76
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->textColor:I

    .line 77
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->textSpace:I

    .line 78
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->textAlign:I

    .line 79
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->textDx:I

    .line 80
    iput v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->polyFillMode:I

    .line 81
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->relAbsMode:I

    const/16 v0, 0xd

    .line 82
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->rop2Mode:I

    .line 83
    iput v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->stretchBltMode:I

    const-wide/16 v0, 0x0

    .line 84
    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->layout:J

    .line 85
    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mapperFlags:J

    const/4 v0, 0x0

    .line 87
    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->brush:Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    .line 88
    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->font:Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    .line 89
    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->pen:Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    .line 91
    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mask:Lorg/w3c/dom/Element;

    .line 94
    iput-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    return-void
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 2

    .line 596
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 598
    new-instance v1, Ljava/lang/InternalError;

    invoke-virtual {v0}, Ljava/lang/CloneNotSupportedException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/InternalError;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getBkColor()I
    .locals 1

    .line 271
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->bkColor:I

    return v0
.end method

.method public getBkMode()I
    .locals 1

    .line 279
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->bkMode:I

    return v0
.end method

.method public getBrush()Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;
    .locals 1

    .line 367
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->brush:Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    return-object v0
.end method

.method public getCurrentX()I
    .locals 1

    .line 222
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->cx:I

    return v0
.end method

.method public getCurrentY()I
    .locals 1

    .line 226
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->cy:I

    return v0
.end method

.method public getDpi()I
    .locals 1

    .line 98
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->dpi:I

    return v0
.end method

.method public getFont()Lnet/arnx/wmf2svg/gdi/svg/SvgFont;
    .locals 1

    .line 375
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->font:Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    return-object v0
.end method

.method public getLayout()J
    .locals 2

    .line 351
    iget-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->layout:J

    return-wide v0
.end method

.method public getMapMode()I
    .locals 1

    .line 189
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mapMode:I

    return v0
.end method

.method public getMapperFlags()J
    .locals 2

    .line 359
    iget-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mapperFlags:J

    return-wide v0
.end method

.method public getMask()Lorg/w3c/dom/Element;
    .locals 1

    .line 395
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mask:Lorg/w3c/dom/Element;

    return-object v0
.end method

.method public getOffsetClipX()I
    .locals 1

    .line 230
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->cox:I

    return v0
.end method

.method public getOffsetClipY()I
    .locals 1

    .line 234
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->coy:I

    return v0
.end method

.method public getPen()Lnet/arnx/wmf2svg/gdi/svg/SvgPen;
    .locals 1

    .line 383
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->pen:Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    return-object v0
.end method

.method public getPolyFillMode()I
    .locals 1

    .line 295
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->polyFillMode:I

    return v0
.end method

.method public getROP2()I
    .locals 1

    .line 311
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->rop2Mode:I

    return v0
.end method

.method public getRelAbs()I
    .locals 1

    .line 303
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->relAbsMode:I

    return v0
.end method

.method public getRopFilter(J)Ljava/lang/String;
    .locals 28

    move-object/from16 v0, p0

    .line 400
    iget-object v1, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object v1

    const-wide/16 v2, 0x42

    cmp-long v2, p1, v2

    .line 402
    const-string v3, "matrix"

    const-string v4, "type"

    const-string v5, "values"

    const-string v6, "feColorMatrix"

    const-string v7, "SourceGraphic"

    const/4 v8, 0x1

    const-string v9, "filter"

    const-string v10, "in"

    const-string v11, "id"

    if-nez v2, :cond_1

    .line 404
    const-string v2, "BLACKNESS_FILTER"

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->getElementById(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v13

    if-nez v13, :cond_0

    .line 406
    iget-object v13, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v13}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object v13

    invoke-interface {v13, v9}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v9

    .line 407
    invoke-interface {v9, v11, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 408
    invoke-interface {v9, v11, v8}, Lorg/w3c/dom/Element;->setIdAttribute(Ljava/lang/String;Z)V

    .line 410
    invoke-interface {v1, v6}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v6

    .line 411
    invoke-interface {v6, v4, v3}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    invoke-interface {v6, v10, v7}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 413
    const-string v3, "0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0"

    invoke-interface {v6, v5, v3}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 414
    invoke-interface {v9, v6}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 416
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDefsElement()Lorg/w3c/dom/Element;

    move-result-object v3

    invoke-interface {v3, v9}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :cond_0
    const/16 v16, 0x0

    goto/16 :goto_1

    :cond_1
    const-wide/32 v13, 0x1100a6

    cmp-long v2, p1, v13

    .line 418
    const-string v13, "result"

    const-string v14, "k1"

    const-string v15, "-1 0 0 0 1 0 -1 0 0 1 0 0 -1 0 1 0 0 0 1 0"

    const/16 v16, 0x0

    const-string v12, "arithmetic"

    const-string v8, "operator"

    move/from16 v17, v2

    const-string v2, "in2"

    move-object/from16 v18, v3

    const-string v3, "feComposite"

    move-object/from16 v19, v4

    const-string v4, "result0"

    move-object/from16 v20, v5

    const-string v5, "BackgroundImage"

    move-object/from16 v21, v15

    const-string v15, "1"

    if-nez v17, :cond_3

    move-object/from16 v17, v6

    .line 420
    const-string v6, "NOTSRCERASE_FILTER"

    invoke-interface {v1, v6}, Lorg/w3c/dom/Document;->getElementById(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v18

    if-nez v18, :cond_2

    move-object/from16 v22, v4

    .line 422
    iget-object v4, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object v4

    invoke-interface {v4, v9}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v4

    .line 423
    invoke-interface {v4, v11, v6}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x1

    .line 424
    invoke-interface {v4, v11, v9}, Lorg/w3c/dom/Element;->setIdAttribute(Ljava/lang/String;Z)V

    .line 426
    invoke-interface {v1, v3}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 427
    invoke-interface {v3, v10, v7}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    invoke-interface {v3, v2, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 429
    invoke-interface {v3, v8, v12}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 430
    invoke-interface {v3, v14, v15}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v2, v22

    .line 431
    invoke-interface {v3, v13, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 432
    invoke-interface {v4, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    move-object/from16 v3, v17

    .line 434
    invoke-interface {v1, v3}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 435
    invoke-interface {v3, v10, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v5, v20

    move-object/from16 v2, v21

    .line 436
    invoke-interface {v3, v5, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 437
    invoke-interface {v4, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 439
    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDefsElement()Lorg/w3c/dom/Element;

    move-result-object v2

    invoke-interface {v2, v4}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :cond_2
    move-object v2, v6

    goto/16 :goto_1

    :cond_3
    move-object/from16 v17, v14

    move-object/from16 v14, v20

    move-object/from16 v20, v15

    move-object v15, v6

    move-object v6, v4

    move-object/from16 v4, v21

    const-wide/32 v21, 0x330008

    cmp-long v21, p1, v21

    if-nez v21, :cond_4

    .line 443
    const-string v2, "NOTSRCCOPY_FILTER"

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->getElementById(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    if-nez v3, :cond_12

    .line 445
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object v3

    invoke-interface {v3, v9}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 446
    invoke-interface {v3, v11, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x1

    .line 447
    invoke-interface {v3, v11, v9}, Lorg/w3c/dom/Element;->setIdAttribute(Ljava/lang/String;Z)V

    .line 449
    invoke-interface {v1, v15}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v5

    move-object/from16 v6, v18

    move-object/from16 v8, v19

    .line 450
    invoke-interface {v5, v8, v6}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 451
    invoke-interface {v5, v10, v7}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 452
    invoke-interface {v5, v14, v4}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 453
    invoke-interface {v3, v5}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 455
    iget-object v4, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDefsElement()Lorg/w3c/dom/Element;

    move-result-object v4

    invoke-interface {v4, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto/16 :goto_1

    :cond_4
    move-object/from16 v27, v18

    move-object/from16 v18, v8

    move-object/from16 v8, v27

    move-object/from16 v27, v19

    move-object/from16 v19, v12

    move-object/from16 v12, v27

    const-wide/32 v21, 0x440328

    cmp-long v21, p1, v21

    move-object/from16 v22, v2

    .line 457
    const-string v2, "k2"

    if-nez v21, :cond_5

    move-object/from16 v21, v2

    .line 459
    const-string v2, "SRCERASE_FILTER"

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->getElementById(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v17

    if-nez v17, :cond_12

    move-object/from16 v23, v7

    .line 461
    iget-object v7, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v7}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object v7

    invoke-interface {v7, v9}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v7

    .line 462
    invoke-interface {v7, v11, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x1

    .line 463
    invoke-interface {v7, v11, v9}, Lorg/w3c/dom/Element;->setIdAttribute(Ljava/lang/String;Z)V

    .line 465
    invoke-interface {v1, v15}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v9

    .line 466
    invoke-interface {v9, v12, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 467
    invoke-interface {v9, v10, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 468
    invoke-interface {v9, v14, v4}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    invoke-interface {v9, v13, v6}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 470
    invoke-interface {v7, v9}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 472
    invoke-interface {v1, v3}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    move-object/from16 v4, v23

    .line 473
    invoke-interface {v3, v10, v4}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v4, v22

    .line 474
    invoke-interface {v3, v4, v6}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v5, v18

    move-object/from16 v4, v19

    .line 475
    invoke-interface {v3, v5, v4}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v5, v20

    move-object/from16 v4, v21

    .line 476
    invoke-interface {v3, v4, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 477
    const-string v4, "k3"

    invoke-interface {v3, v4, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 478
    invoke-interface {v7, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 480
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDefsElement()Lorg/w3c/dom/Element;

    move-result-object v3

    invoke-interface {v3, v7}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto/16 :goto_1

    :cond_5
    move-object/from16 v21, v22

    move-object/from16 v22, v6

    move-object/from16 v6, v21

    move-object/from16 v21, v2

    move-object/from16 v2, v18

    move-object/from16 v18, v13

    move-object v13, v7

    move-object/from16 v7, v19

    const-wide/32 v23, 0x5a0049

    cmp-long v19, p1, v23

    if-nez v19, :cond_6

    goto/16 :goto_0

    :cond_6
    const-wide/32 v23, 0x660046

    cmp-long v19, p1, v23

    if-nez v19, :cond_7

    goto/16 :goto_0

    :cond_7
    const-wide/32 v23, 0x550009

    cmp-long v19, p1, v23

    if-nez v19, :cond_8

    .line 488
    const-string v2, "DSTINVERT_FILTER"

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->getElementById(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    if-nez v3, :cond_12

    .line 490
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object v3

    invoke-interface {v3, v9}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 491
    invoke-interface {v3, v11, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x1

    .line 492
    invoke-interface {v3, v11, v9}, Lorg/w3c/dom/Element;->setIdAttribute(Ljava/lang/String;Z)V

    .line 494
    invoke-interface {v1, v15}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v6

    .line 495
    invoke-interface {v6, v12, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 496
    invoke-interface {v6, v10, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 497
    invoke-interface {v6, v14, v4}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 498
    invoke-interface {v3, v6}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 500
    iget-object v4, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDefsElement()Lorg/w3c/dom/Element;

    move-result-object v4

    invoke-interface {v4, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto/16 :goto_1

    :cond_8
    const-wide/32 v23, 0x8800c6

    cmp-long v19, p1, v23

    if-nez v19, :cond_a

    .line 504
    const-string v4, "SRCAND_FILTER"

    invoke-interface {v1, v4}, Lorg/w3c/dom/Document;->getElementById(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v8

    if-nez v8, :cond_9

    .line 506
    iget-object v8, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object v8

    invoke-interface {v8, v9}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v8

    .line 507
    invoke-interface {v8, v11, v4}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x1

    .line 508
    invoke-interface {v8, v11, v9}, Lorg/w3c/dom/Element;->setIdAttribute(Ljava/lang/String;Z)V

    .line 510
    invoke-interface {v1, v3}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 511
    invoke-interface {v3, v10, v13}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 512
    invoke-interface {v3, v6, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 513
    invoke-interface {v3, v2, v7}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v2, v17

    move-object/from16 v5, v20

    .line 514
    invoke-interface {v3, v2, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 515
    invoke-interface {v8, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 517
    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDefsElement()Lorg/w3c/dom/Element;

    move-result-object v2

    invoke-interface {v2, v8}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :cond_9
    move-object v2, v4

    goto/16 :goto_1

    :cond_a
    move-object/from16 v25, v17

    move-object/from16 v26, v20

    const-wide/32 v19, 0xbb0226

    cmp-long v17, p1, v19

    if-nez v17, :cond_b

    move-object/from16 v17, v2

    .line 521
    const-string v2, "MERGEPAINT_FILTER"

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->getElementById(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v19

    if-nez v19, :cond_12

    move-object/from16 v19, v7

    .line 523
    iget-object v7, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v7}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object v7

    invoke-interface {v7, v9}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v7

    .line 524
    invoke-interface {v7, v11, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x1

    .line 525
    invoke-interface {v7, v11, v9}, Lorg/w3c/dom/Element;->setIdAttribute(Ljava/lang/String;Z)V

    .line 527
    invoke-interface {v1, v15}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v9

    .line 528
    invoke-interface {v9, v12, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 529
    invoke-interface {v9, v10, v13}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 530
    invoke-interface {v9, v14, v4}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v4, v18

    move-object/from16 v8, v22

    .line 531
    invoke-interface {v9, v4, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 532
    invoke-interface {v7, v9}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 534
    invoke-interface {v1, v3}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 535
    invoke-interface {v3, v10, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 536
    invoke-interface {v3, v6, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v5, v17

    move-object/from16 v4, v19

    .line 537
    invoke-interface {v3, v5, v4}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v4, v25

    move-object/from16 v5, v26

    .line 538
    invoke-interface {v3, v4, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 539
    invoke-interface {v7, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 541
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDefsElement()Lorg/w3c/dom/Element;

    move-result-object v3

    invoke-interface {v3, v7}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto/16 :goto_1

    :cond_b
    move-object v4, v7

    move-object/from16 v7, v26

    const-wide/32 v17, 0xc000ca

    cmp-long v17, p1, v17

    if-nez v17, :cond_c

    goto/16 :goto_0

    :cond_c
    const-wide/32 v17, 0xee0086

    cmp-long v17, p1, v17

    if-nez v17, :cond_e

    .line 547
    const-string v8, "SRCPAINT_FILTER"

    invoke-interface {v1, v8}, Lorg/w3c/dom/Document;->getElementById(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v12

    if-nez v12, :cond_d

    .line 549
    iget-object v12, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v12}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object v12

    invoke-interface {v12, v9}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v9

    .line 550
    invoke-interface {v9, v11, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v12, 0x1

    .line 551
    invoke-interface {v9, v11, v12}, Lorg/w3c/dom/Element;->setIdAttribute(Ljava/lang/String;Z)V

    .line 553
    invoke-interface {v1, v3}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 554
    invoke-interface {v3, v10, v13}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 555
    invoke-interface {v3, v6, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 556
    invoke-interface {v3, v2, v4}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v4, v21

    .line 557
    invoke-interface {v3, v4, v7}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 558
    const-string v2, "k3"

    invoke-interface {v3, v2, v7}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 559
    invoke-interface {v9, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 561
    iget-object v2, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDefsElement()Lorg/w3c/dom/Element;

    move-result-object v2

    invoke-interface {v2, v9}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :cond_d
    move-object v2, v8

    goto :goto_1

    :cond_e
    const-wide/32 v2, 0xf00021

    cmp-long v2, p1, v2

    if-nez v2, :cond_f

    goto :goto_0

    :cond_f
    const-wide/32 v2, 0xfb0a09

    cmp-long v2, p1, v2

    if-nez v2, :cond_10

    goto :goto_0

    :cond_10
    const-wide/32 v2, 0xff0062

    cmp-long v2, p1, v2

    if-nez v2, :cond_11

    .line 569
    const-string v2, "WHITENESS_FILTER"

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->getElementById(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    if-nez v3, :cond_12

    .line 571
    iget-object v3, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object v3

    invoke-interface {v3, v9}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v3

    .line 572
    invoke-interface {v3, v11, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x1

    .line 573
    invoke-interface {v3, v11, v9}, Lorg/w3c/dom/Element;->setIdAttribute(Ljava/lang/String;Z)V

    .line 575
    invoke-interface {v1, v15}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v4

    .line 576
    invoke-interface {v4, v12, v8}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 577
    invoke-interface {v4, v10, v13}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 578
    const-string v5, "1 0 0 0 1 0 1 0 0 1 0 0 1 0 1 0 0 0 1 0"

    invoke-interface {v4, v14, v5}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 579
    invoke-interface {v3, v4}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 581
    iget-object v4, v0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDefsElement()Lorg/w3c/dom/Element;

    move-result-object v4

    invoke-interface {v4, v3}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto :goto_1

    :cond_11
    :goto_0
    move-object/from16 v2, v16

    :cond_12
    :goto_1
    if-eqz v2, :cond_14

    .line 586
    invoke-interface {v1}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v3

    const-string v4, "enable-background"

    invoke-interface {v3, v4}, Lorg/w3c/dom/Element;->hasAttribute(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_13

    .line 587
    invoke-interface {v1}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v1

    const-string v3, "new"

    invoke-interface {v1, v4, v3}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 589
    :cond_13
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "url(#"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_14
    return-object v16
.end method

.method public getStretchBltMode()I
    .locals 1

    .line 319
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->stretchBltMode:I

    return v0
.end method

.method public getTextAlign()I
    .locals 1

    .line 335
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->textAlign:I

    return v0
.end method

.method public getTextCharacterExtra()I
    .locals 1

    .line 343
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->textDx:I

    return v0
.end method

.method public getTextColor()I
    .locals 1

    .line 287
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->textColor:I

    return v0
.end method

.method public getTextSpace()I
    .locals 1

    .line 327
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->textSpace:I

    return v0
.end method

.method public getWindowHeight()I
    .locals 1

    .line 147
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wh:I

    return v0
.end method

.method public getWindowWidth()I
    .locals 1

    .line 143
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->ww:I

    return v0
.end method

.method public getWindowX()I
    .locals 1

    .line 135
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wx:I

    return v0
.end method

.method public getWindowY()I
    .locals 1

    .line 139
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wy:I

    return v0
.end method

.method public moveToEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 1

    if-eqz p3, :cond_0

    .line 239
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->cx:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->x:I

    .line 240
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->cy:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->y:I

    .line 242
    :cond_0
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->cx:I

    .line 243
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->cy:I

    return-void
.end method

.method public offsetClipRgn(II)V
    .locals 0

    .line 184
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->cox:I

    .line 185
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->coy:I

    return-void
.end method

.method public offsetViewportOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 1

    if-eqz p3, :cond_0

    .line 170
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vox:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->x:I

    .line 171
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->voy:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->y:I

    .line 173
    :cond_0
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vox:I

    .line 174
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->voy:I

    return-void
.end method

.method public offsetWindowOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 1

    if-eqz p3, :cond_0

    .line 121
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wox:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->x:I

    .line 122
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->woy:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->y:I

    .line 124
    :cond_0
    iget p3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wox:I

    add-int/2addr p3, p1

    iput p3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wox:I

    .line 125
    iget p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->woy:I

    add-int/2addr p1, p2

    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->woy:I

    return-void
.end method

.method public scaleViewportExtEx(IIIILnet/arnx/wmf2svg/gdi/Size;)V
    .locals 4

    .line 179
    iget-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vsx:D

    int-to-double v2, p1

    mul-double/2addr v0, v2

    int-to-double p1, p2

    div-double/2addr v0, p1

    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vsx:D

    .line 180
    iget-wide p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vsy:D

    int-to-double v0, p3

    mul-double/2addr p1, v0

    int-to-double p3, p4

    div-double/2addr p1, p3

    iput-wide p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vsy:D

    return-void
.end method

.method public scaleWindowExtEx(IIIILnet/arnx/wmf2svg/gdi/Size;)V
    .locals 4

    .line 130
    iget-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wsx:D

    int-to-double v2, p1

    mul-double/2addr v0, v2

    int-to-double p1, p2

    div-double/2addr v0, p1

    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wsx:D

    .line 131
    iget-wide p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wsy:D

    int-to-double v0, p3

    mul-double/2addr p1, v0

    int-to-double p3, p4

    div-double/2addr p1, p3

    iput-wide p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wsy:D

    return-void
.end method

.method public setBkColor(I)V
    .locals 0

    .line 275
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->bkColor:I

    return-void
.end method

.method public setBkMode(I)V
    .locals 0

    .line 283
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->bkMode:I

    return-void
.end method

.method public setBrush(Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;)V
    .locals 0

    .line 371
    iput-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->brush:Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    return-void
.end method

.method public setDpi(I)V
    .locals 0

    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    const/16 p1, 0x5a0

    .line 267
    :goto_0
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->dpi:I

    return-void
.end method

.method public setFont(Lnet/arnx/wmf2svg/gdi/svg/SvgFont;)V
    .locals 0

    .line 379
    iput-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->font:Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    return-void
.end method

.method public setLayout(J)V
    .locals 0

    .line 355
    iput-wide p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->layout:J

    return-void
.end method

.method public setMapMode(I)V
    .locals 2

    .line 193
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mapMode:I

    const/4 v0, 0x2

    if-eq p1, v0, :cond_4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_3

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2

    const/4 v0, 0x5

    if-eq p1, v0, :cond_1

    const/4 v0, 0x6

    if-eq p1, v0, :cond_0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 216
    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mx:D

    .line 217
    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->my:D

    return-void

    :cond_0
    const-wide/high16 v0, 0x3fb0000000000000L    # 0.0625

    .line 212
    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mx:D

    const-wide/high16 v0, -0x4050000000000000L    # -0.0625

    .line 213
    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->my:D

    return-void

    :cond_1
    const-wide v0, 0x3fb70a3d70a3d70aL    # 0.09

    .line 196
    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mx:D

    const-wide v0, -0x4048f5c28f5c28f6L    # -0.09

    .line 197
    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->my:D

    return-void

    :cond_2
    const-wide v0, 0x3feccccccccccccdL    # 0.9

    .line 200
    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mx:D

    const-wide v0, -0x4013333333333333L    # -0.9

    .line 201
    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->my:D

    return-void

    :cond_3
    const-wide v0, 0x3fa2244889b19a16L    # 0.03543307

    .line 204
    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mx:D

    const-wide v0, -0x405ddbb7764e65eaL    # -0.03543307

    .line 205
    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->my:D

    return-void

    :cond_4
    const-wide v0, 0x3fd6ad5aac1e009cL    # 0.3543307

    .line 208
    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mx:D

    const-wide v0, -0x402952a553e1ff64L    # -0.3543307

    .line 209
    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->my:D

    return-void
.end method

.method public setMapperFlags(J)V
    .locals 0

    .line 363
    iput-wide p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mapperFlags:J

    return-void
.end method

.method public setMask(Lorg/w3c/dom/Element;)V
    .locals 0

    .line 391
    iput-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mask:Lorg/w3c/dom/Element;

    return-void
.end method

.method public setPen(Lnet/arnx/wmf2svg/gdi/svg/SvgPen;)V
    .locals 0

    .line 387
    iput-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->pen:Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    return-void
.end method

.method public setPolyFillMode(I)V
    .locals 0

    .line 299
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->polyFillMode:I

    return-void
.end method

.method public setROP2(I)V
    .locals 0

    .line 315
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->rop2Mode:I

    return-void
.end method

.method public setRelAbs(I)V
    .locals 0

    .line 307
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->relAbsMode:I

    return-void
.end method

.method public setStretchBltMode(I)V
    .locals 0

    .line 323
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->stretchBltMode:I

    return-void
.end method

.method public setTextAlign(I)V
    .locals 0

    .line 339
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->textAlign:I

    return-void
.end method

.method public setTextCharacterExtra(I)V
    .locals 0

    .line 347
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->textDx:I

    return-void
.end method

.method public setTextColor(I)V
    .locals 0

    .line 291
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->textColor:I

    return-void
.end method

.method public setTextSpace(I)V
    .locals 0

    .line 331
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->textSpace:I

    return-void
.end method

.method public setViewportExtEx(IILnet/arnx/wmf2svg/gdi/Size;)V
    .locals 1

    if-eqz p3, :cond_0

    .line 161
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vw:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Size;->width:I

    .line 162
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vh:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Size;->height:I

    .line 164
    :cond_0
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vw:I

    .line 165
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vh:I

    return-void
.end method

.method public setViewportOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 1

    if-eqz p3, :cond_0

    .line 152
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vx:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->x:I

    .line 153
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vy:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->y:I

    .line 155
    :cond_0
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vx:I

    .line 156
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vy:I

    return-void
.end method

.method public setWindowExtEx(IILnet/arnx/wmf2svg/gdi/Size;)V
    .locals 1

    if-eqz p3, :cond_0

    .line 112
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->ww:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Size;->width:I

    .line 113
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wh:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Size;->height:I

    .line 115
    :cond_0
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->ww:I

    .line 116
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wh:I

    return-void
.end method

.method public setWindowOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 1

    if-eqz p3, :cond_0

    .line 103
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wx:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->x:I

    .line 104
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wy:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->y:I

    .line 106
    :cond_0
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wx:I

    .line 107
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wy:I

    return-void
.end method

.method public toAbsoluteX(D)D
    .locals 4

    .line 248
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->ww:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    int-to-double v0, v0

    iget-wide v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mx:D

    mul-double/2addr v2, p1

    iget p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wx:I

    iget p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wox:I

    add-int/2addr p1, p2

    int-to-double p1, p1

    sub-double/2addr v2, p1

    mul-double/2addr v0, v2

    iget-wide p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wsx:D

    div-double/2addr v0, p1

    return-wide v0
.end method

.method public toAbsoluteY(D)D
    .locals 4

    .line 253
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wh:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    int-to-double v0, v0

    iget-wide v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->my:D

    mul-double/2addr v2, p1

    iget p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wy:I

    iget p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->woy:I

    add-int/2addr p1, p2

    int-to-double p1, p1

    sub-double/2addr v2, p1

    mul-double/2addr v0, v2

    iget-wide p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wsy:D

    div-double/2addr v0, p1

    return-wide v0
.end method

.method public toRelativeX(D)D
    .locals 4

    .line 258
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->ww:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    int-to-double v0, v0

    iget-wide v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mx:D

    mul-double/2addr v2, p1

    mul-double/2addr v0, v2

    iget-wide p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wsx:D

    div-double/2addr v0, p1

    return-wide v0
.end method

.method public toRelativeY(D)D
    .locals 4

    .line 263
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wh:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    int-to-double v0, v0

    iget-wide v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->my:D

    mul-double/2addr v2, p1

    mul-double/2addr v0, v2

    iget-wide p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wsy:D

    div-double/2addr v0, p1

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 603
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SvgDc [gdi="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", dpi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->dpi:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", wx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", wy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wy:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ww="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->ww:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", wh="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wh:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", wox="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wox:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", woy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->woy:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", wsx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wsx:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", wsy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->wsy:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mx:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", my="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->my:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", vx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", vy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vy:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", vw="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vw:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", vh="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vh:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", vox="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vox:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", voy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->voy:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", vsx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vsx:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", vsy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->vsy:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->cx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->cy:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mapMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->mapMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bkColor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->bkColor:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bkMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->bkMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", textColor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->textColor:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", textSpace="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->textSpace:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", textAlign="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->textAlign:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", textDx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->textDx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", polyFillMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->polyFillMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", relAbsMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->relAbsMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", rop2Mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->rop2Mode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", stretchBltMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->stretchBltMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", brush="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->brush:Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", font="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->font:Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", pen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->pen:Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
