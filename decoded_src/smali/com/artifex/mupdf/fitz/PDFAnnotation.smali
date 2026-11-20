.class public Lcom/artifex/mupdf/fitz/PDFAnnotation;
.super Ljava/lang/Object;
.source "PDFAnnotation.java"


# static fields
.field public static final BORDER_EFFECT_CLOUDY:I = 0x1

.field public static final BORDER_EFFECT_NONE:I = 0x0

.field public static final BORDER_STYLE_BEVELED:I = 0x2

.field public static final BORDER_STYLE_DASHED:I = 0x1

.field public static final BORDER_STYLE_INSET:I = 0x3

.field public static final BORDER_STYLE_SOLID:I = 0x0

.field public static final BORDER_STYLE_UNDERLINE:I = 0x4

.field public static final IS_HIDDEN:I = 0x2

.field public static final IS_INVISIBLE:I = 0x1

.field public static final IS_LOCKED:I = 0x80

.field public static final IS_LOCKED_CONTENTS:I = 0x200

.field public static final IS_NO_ROTATE:I = 0x10

.field public static final IS_NO_VIEW:I = 0x20

.field public static final IS_NO_ZOOM:I = 0x8

.field public static final IS_PRINT:I = 0x4

.field public static final IS_READ_ONLY:I = 0x40

.field public static final IS_TOGGLE_NO_VIEW:I = 0x100

.field public static final IT_DEFAULT:I = 0x0

.field public static final IT_FREETEXT_CALLOUT:I = 0x1

.field public static final IT_FREETEXT_TYPEWRITER:I = 0x2

.field public static final IT_LINE_ARROW:I = 0x3

.field public static final IT_LINE_DIMENSION:I = 0x4

.field public static final IT_POLYGON_CLOUD:I = 0x6

.field public static final IT_POLYGON_DIMENSION:I = 0x7

.field public static final IT_POLYLINE_DIMENSION:I = 0x5

.field public static final IT_STAMP_IMAGE:I = 0x8

.field public static final IT_STAMP_SNAPSHOT:I = 0x9

.field public static final IT_UNKNOWN:I = 0xff

.field public static final LINE_ENDING_BUTT:I = 0x6

.field public static final LINE_ENDING_CIRCLE:I = 0x2

.field public static final LINE_ENDING_CLOSED_ARROW:I = 0x5

.field public static final LINE_ENDING_DIAMOND:I = 0x3

.field public static final LINE_ENDING_NONE:I = 0x0

.field public static final LINE_ENDING_OPEN_ARROW:I = 0x4

.field public static final LINE_ENDING_R_CLOSED_ARROW:I = 0x8

.field public static final LINE_ENDING_R_OPEN_ARROW:I = 0x7

.field public static final LINE_ENDING_SLASH:I = 0x9

.field public static final LINE_ENDING_SQUARE:I = 0x1

.field public static final TYPE_3D:I = 0x1a

.field public static final TYPE_CARET:I = 0xe

.field public static final TYPE_CIRCLE:I = 0x5

.field public static final TYPE_FILE_ATTACHMENT:I = 0x11

.field public static final TYPE_FREE_TEXT:I = 0x2

.field public static final TYPE_HIGHLIGHT:I = 0x8

.field public static final TYPE_INK:I = 0xf

.field public static final TYPE_LINE:I = 0x3

.field public static final TYPE_LINK:I = 0x1

.field public static final TYPE_MOVIE:I = 0x13

.field public static final TYPE_POLYGON:I = 0x6

.field public static final TYPE_POLY_LINE:I = 0x7

.field public static final TYPE_POPUP:I = 0x10

.field public static final TYPE_PRINTER_MARK:I = 0x17

.field public static final TYPE_PROJECTION:I = 0x1b

.field public static final TYPE_REDACT:I = 0xc

.field public static final TYPE_RICH_MEDIA:I = 0x14

.field public static final TYPE_SCREEN:I = 0x16

.field public static final TYPE_SOUND:I = 0x12

.field public static final TYPE_SQUARE:I = 0x4

.field public static final TYPE_SQUIGGLY:I = 0xa

.field public static final TYPE_STAMP:I = 0xd

.field public static final TYPE_STRIKE_OUT:I = 0xb

.field public static final TYPE_TEXT:I = 0x0

.field public static final TYPE_TRAP_NET:I = 0x18

.field public static final TYPE_UNDERLINE:I = 0x9

.field public static final TYPE_UNKNOWN:I = -0x1

.field public static final TYPE_WATERMARK:I = 0x19

.field public static final TYPE_WIDGET:I = 0x15


# instance fields
.field private pointer:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 30
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method protected constructor <init>(J)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/PDFAnnotation;->pointer:J

    return-void
.end method


# virtual methods
.method public native addBorderDashItem(F)V
.end method

.method public addInkList([Lcom/artifex/mupdf/fitz/Point;)V
    .locals 3

    .line 315
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->addInkListStroke()V

    .line 316
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 317
    invoke-virtual {p0, v2}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->addInkListStrokeVertex(Lcom/artifex/mupdf/fitz/Point;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public native addInkListStroke()V
.end method

.method public native addInkListStrokeVertex(FF)V
.end method

.method public addInkListStrokeVertex(Lcom/artifex/mupdf/fitz/Point;)V
    .locals 1

    .line 311
    iget v0, p1, Lcom/artifex/mupdf/fitz/Point;->x:F

    iget p1, p1, Lcom/artifex/mupdf/fitz/Point;->y:F

    invoke-virtual {p0, v0, p1}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->addInkListStrokeVertex(FF)V

    return-void
.end method

.method public native addQuadPoint(Lcom/artifex/mupdf/fitz/Quad;)V
.end method

.method public native addVertex(FF)V
.end method

.method public addVertex(Lcom/artifex/mupdf/fitz/Point;)V
    .locals 1

    .line 279
    iget v0, p1, Lcom/artifex/mupdf/fitz/Point;->x:F

    iget p1, p1, Lcom/artifex/mupdf/fitz/Point;->y:F

    invoke-virtual {p0, v0, p1}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->addVertex(FF)V

    return-void
.end method

.method public applyRedaction(Z)Z
    .locals 2

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 457
    invoke-virtual {p0, p1, v0, v1, v1}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->applyRedaction(ZIII)Z

    move-result p1

    return p1
.end method

.method public applyRedaction(ZI)Z
    .locals 1

    const/4 v0, 0x0

    .line 461
    invoke-virtual {p0, p1, p2, v0, v0}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->applyRedaction(ZIII)Z

    move-result p1

    return p1
.end method

.method public applyRedaction(ZII)Z
    .locals 1

    const/4 v0, 0x0

    .line 465
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->applyRedaction(ZIII)Z

    move-result p1

    return p1
.end method

.method public native applyRedaction(ZIII)Z
.end method

.method public native clearBorderDash()V
.end method

.method public native clearInkList()V
.end method

.method public native clearQuadPoints()V
.end method

.method public native clearVertices()V
.end method

.method public destroy()V
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->finalize()V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    .line 47
    instance-of v0, p1, Lcom/artifex/mupdf/fitz/PDFAnnotation;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 49
    :cond_0
    check-cast p1, Lcom/artifex/mupdf/fitz/PDFAnnotation;

    .line 50
    iget-wide v2, p0, Lcom/artifex/mupdf/fitz/PDFAnnotation;->pointer:J

    iget-wide v4, p1, Lcom/artifex/mupdf/fitz/PDFAnnotation;->pointer:J

    cmp-long p1, v2, v4

    if-nez p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v1
.end method

.method public native eventBlur()V
.end method

.method public native eventDown()V
.end method

.method public native eventEnter()V
.end method

.method public native eventExit()V
.end method

.method public native eventFocus()V
.end method

.method public native eventUp()V
.end method

.method protected native finalize()V
.end method

.method public native getAuthor()Ljava/lang/String;
.end method

.method public getBorder()F
    .locals 1

    .line 471
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->getBorderWidth()F

    move-result v0

    return v0
.end method

.method public native getBorderDashCount()I
.end method

.method public native getBorderDashItem(I)F
.end method

.method public native getBorderEffect()I
.end method

.method public native getBorderEffectIntensity()F
.end method

.method public native getBorderStyle()I
.end method

.method public native getBorderWidth()F
.end method

.method public native getBounds()Lcom/artifex/mupdf/fitz/Rect;
.end method

.method public native getColor()[F
.end method

.method public native getContents()Ljava/lang/String;
.end method

.method public getCreationDate()Ljava/util/Date;
    .locals 3

    .line 167
    new-instance v0, Ljava/util/Date;

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->getCreationDateNative()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method protected native getCreationDateNative()J
.end method

.method public native getDefaultAppearance()Lcom/artifex/mupdf/fitz/DefaultAppearance;
.end method

.method public native getFileSpecification()Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native getFlags()I
.end method

.method public native getHiddenForEditing()Z
.end method

.method public native getIcon()Ljava/lang/String;
.end method

.method public getInkList()[[Lcom/artifex/mupdf/fitz/Point;
    .locals 8

    .line 330
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->getInkListCount()I

    move-result v0

    .line 331
    new-array v1, v0, [[Lcom/artifex/mupdf/fitz/Point;

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_1

    .line 333
    invoke-virtual {p0, v3}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->getInkListStrokeCount(I)I

    move-result v4

    .line 334
    new-array v5, v4, [Lcom/artifex/mupdf/fitz/Point;

    aput-object v5, v1, v3

    move v5, v2

    :goto_1
    if-ge v5, v4, :cond_0

    .line 336
    aget-object v6, v1, v3

    invoke-virtual {p0, v3, v5}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->getInkListStrokeVertex(II)Lcom/artifex/mupdf/fitz/Point;

    move-result-object v7

    aput-object v7, v6, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public native getInkListCount()I
.end method

.method public native getInkListStrokeCount(I)I
.end method

.method public native getInkListStrokeVertex(II)Lcom/artifex/mupdf/fitz/Point;
.end method

.method public native getIntent()I
.end method

.method public native getInteriorColor()[F
.end method

.method public native getIsOpen()Z
.end method

.method public native getLanguage()I
.end method

.method public native getLine()[Lcom/artifex/mupdf/fitz/Point;
.end method

.method public native getLineEndingStyles()[I
.end method

.method public getModificationDate()Ljava/util/Date;
    .locals 3

    .line 175
    new-instance v0, Ljava/util/Date;

    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->getModificationDateNative()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method protected native getModificationDateNative()J
.end method

.method public native getObject()Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native getOpacity()F
.end method

.method public native getQuadPoint(I)Lcom/artifex/mupdf/fitz/Quad;
.end method

.method public native getQuadPointCount()I
.end method

.method public getQuadPoints()[Lcom/artifex/mupdf/fitz/Quad;
    .locals 4

    .line 255
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->getQuadPointCount()I

    move-result v0

    .line 256
    new-array v1, v0, [Lcom/artifex/mupdf/fitz/Quad;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 258
    invoke-virtual {p0, v2}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->getQuadPoint(I)Lcom/artifex/mupdf/fitz/Quad;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public native getQuadding()I
.end method

.method public native getRect()Lcom/artifex/mupdf/fitz/Rect;
.end method

.method public native getType()I
.end method

.method public native getVertex(I)Lcom/artifex/mupdf/fitz/Point;
.end method

.method public native getVertexCount()I
.end method

.method public getVertices()[Lcom/artifex/mupdf/fitz/Point;
    .locals 4

    .line 283
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->getVertexCount()I

    move-result v0

    .line 284
    new-array v1, v0, [Lcom/artifex/mupdf/fitz/Point;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 286
    invoke-virtual {p0, v2}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->getVertex(I)Lcom/artifex/mupdf/fitz/Point;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public native hasAuthor()Z
.end method

.method public native hasBorder()Z
.end method

.method public native hasBorderEffect()Z
.end method

.method public native hasFileSpecification()Z
.end method

.method public native hasIcon()Z
.end method

.method public native hasInkList()Z
.end method

.method public native hasIntent()Z
.end method

.method public native hasInteriorColor()Z
.end method

.method public native hasLine()Z
.end method

.method public native hasLineEndingStyles()Z
.end method

.method public native hasOpen()Z
.end method

.method public native hasQuadPoints()Z
.end method

.method public native hasQuadding()Z
.end method

.method public native hasRect()Z
.end method

.method public native hasVertices()Z
.end method

.method public hashCode()I
    .locals 2

    .line 55
    iget-wide v0, p0, Lcom/artifex/mupdf/fitz/PDFAnnotation;->pointer:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public native run(Lcom/artifex/mupdf/fitz/Device;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/Cookie;)V
.end method

.method public setAppearance(Lcom/artifex/mupdf/fitz/DisplayList;)V
    .locals 1

    const/4 v0, 0x0

    .line 445
    invoke-virtual {p0, v0, v0, v0, p1}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->setNativeAppearanceDisplayList(Ljava/lang/String;Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/DisplayList;)V

    return-void
.end method

.method public setAppearance(Lcom/artifex/mupdf/fitz/Image;)V
    .locals 0

    .line 449
    invoke-virtual {p0, p1}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->setNativeAppearanceImage(Lcom/artifex/mupdf/fitz/Image;)V

    return-void
.end method

.method public setAppearance(Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/DisplayList;)V
    .locals 1

    const/4 v0, 0x0

    .line 441
    invoke-virtual {p0, v0, v0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->setNativeAppearanceDisplayList(Ljava/lang/String;Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/DisplayList;)V

    return-void
.end method

.method public setAppearance(Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Buffer;)V
    .locals 7

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    .line 421
    invoke-virtual/range {v0 .. v6}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->setNativeAppearance(Ljava/lang/String;Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Buffer;)V

    return-void
.end method

.method public setAppearance(Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Buffer;)V
    .locals 7

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v1, 0x0

    move-object v0, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    .line 425
    invoke-virtual/range {v0 .. v6}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->setNativeAppearance(Ljava/lang/String;Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Buffer;)V

    return-void
.end method

.method public setAppearance(Ljava/lang/String;Lcom/artifex/mupdf/fitz/DisplayList;)V
    .locals 1

    const/4 v0, 0x0

    .line 437
    invoke-virtual {p0, p1, v0, v0, p2}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->setNativeAppearanceDisplayList(Ljava/lang/String;Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/DisplayList;)V

    return-void
.end method

.method public setAppearance(Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/DisplayList;)V
    .locals 1

    const/4 v0, 0x0

    .line 433
    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->setNativeAppearanceDisplayList(Ljava/lang/String;Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/DisplayList;)V

    return-void
.end method

.method public setAppearance(Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Buffer;)V
    .locals 7

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    .line 413
    invoke-virtual/range {v0 .. v6}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->setNativeAppearance(Ljava/lang/String;Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Buffer;)V

    return-void
.end method

.method public setAppearance(Ljava/lang/String;Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Buffer;)V
    .locals 7

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    .line 417
    invoke-virtual/range {v0 .. v6}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->setNativeAppearance(Ljava/lang/String;Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Buffer;)V

    return-void
.end method

.method public setAppearance(Ljava/lang/String;Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/DisplayList;)V
    .locals 0

    .line 429
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->setNativeAppearanceDisplayList(Ljava/lang/String;Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/DisplayList;)V

    return-void
.end method

.method public setAppearance(Ljava/lang/String;Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Buffer;)V
    .locals 0

    .line 409
    invoke-virtual/range {p0 .. p6}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->setNativeAppearance(Ljava/lang/String;Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Buffer;)V

    return-void
.end method

.method public native setAuthor(Ljava/lang/String;)V
.end method

.method public setBorder(F)V
    .locals 0

    .line 475
    invoke-virtual {p0, p1}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->setBorderWidth(F)V

    return-void
.end method

.method public setBorderDashPattern([F)V
    .locals 3

    .line 229
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->clearBorderDash()V

    .line 230
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget v2, p1, v1

    .line 231
    invoke-virtual {p0, v2}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->addBorderDashItem(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public native setBorderEffect(I)V
.end method

.method public native setBorderEffectIntensity(F)V
.end method

.method public native setBorderStyle(I)V
.end method

.method public native setBorderWidth(F)V
.end method

.method public native setColor([F)V
.end method

.method public native setContents(Ljava/lang/String;)V
.end method

.method protected native setCreationDate(J)V
.end method

.method public setCreationDate(Ljava/util/Date;)V
    .locals 2

    .line 171
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->setCreationDate(J)V

    return-void
.end method

.method public native setDefaultAppearance(Ljava/lang/String;F[F)V
.end method

.method public native setFileSpecification(Lcom/artifex/mupdf/fitz/PDFObject;)V
.end method

.method public native setFlags(I)V
.end method

.method public native setHiddenForEditing(Z)V
.end method

.method public native setIcon(Ljava/lang/String;)V
.end method

.method public setInkList([[Lcom/artifex/mupdf/fitz/Point;)V
    .locals 7

    .line 321
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->clearInkList()V

    .line 322
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 323
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->addInkListStroke()V

    .line 324
    array-length v4, v3

    move v5, v1

    :goto_1
    if-ge v5, v4, :cond_0

    aget-object v6, v3, v5

    .line 325
    invoke-virtual {p0, v6}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->addInkListStrokeVertex(Lcom/artifex/mupdf/fitz/Point;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public native setIntent(I)V
.end method

.method public native setInteriorColor([F)V
.end method

.method public native setIsOpen(Z)V
.end method

.method public native setLanguage(I)V
.end method

.method public native setLine(Lcom/artifex/mupdf/fitz/Point;Lcom/artifex/mupdf/fitz/Point;)V
.end method

.method public native setLineEndingStyles(II)V
.end method

.method public setLineEndingStyles([I)V
    .locals 2

    const/4 v0, 0x0

    .line 207
    aget v0, p1, v0

    const/4 v1, 0x1

    aget p1, p1, v1

    invoke-virtual {p0, v0, p1}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->setLineEndingStyles(II)V

    return-void
.end method

.method protected native setModificationDate(J)V
.end method

.method public setModificationDate(Ljava/util/Date;)V
    .locals 2

    .line 179
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->setModificationDate(J)V

    return-void
.end method

.method protected native setNativeAppearance(Ljava/lang/String;Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Buffer;)V
.end method

.method protected native setNativeAppearanceDisplayList(Ljava/lang/String;Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/DisplayList;)V
.end method

.method protected native setNativeAppearanceImage(Lcom/artifex/mupdf/fitz/Image;)V
.end method

.method public native setOpacity(F)V
.end method

.method public setQuadPoints([Lcom/artifex/mupdf/fitz/Quad;)V
    .locals 3

    .line 263
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->clearQuadPoints()V

    .line 264
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 265
    invoke-virtual {p0, v2}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->addQuadPoint(Lcom/artifex/mupdf/fitz/Quad;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public native setQuadding(I)V
.end method

.method public native setRect(Lcom/artifex/mupdf/fitz/Rect;)V
.end method

.method public setVertices([Lcom/artifex/mupdf/fitz/Point;)V
    .locals 3

    .line 291
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->clearVertices()V

    .line 292
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 293
    invoke-virtual {p0, v2}, Lcom/artifex/mupdf/fitz/PDFAnnotation;->addVertex(Lcom/artifex/mupdf/fitz/Point;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public native toDisplayList()Lcom/artifex/mupdf/fitz/DisplayList;
.end method

.method public native toPixmap(Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/ColorSpace;Z)Lcom/artifex/mupdf/fitz/Pixmap;
.end method

.method public native update()Z
.end method
