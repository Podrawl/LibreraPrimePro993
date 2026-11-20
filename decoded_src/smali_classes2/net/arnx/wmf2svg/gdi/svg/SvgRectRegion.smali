.class Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;
.super Lnet/arnx/wmf2svg/gdi/svg/SvgRegion;
.source "SvgRectRegion.java"


# instance fields
.field private bottom:I

.field private left:I

.field private right:I

.field private top:I


# direct methods
.method public constructor <init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;IIII)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgRegion;-><init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;)V

    .line 13
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->left:I

    .line 14
    iput p3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->top:I

    .line 15
    iput p4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->right:I

    .line 16
    iput p5, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->bottom:I

    return-void
.end method


# virtual methods
.method public createElement()Lorg/w3c/dom/Element;
    .locals 6

    .line 36
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object v0

    invoke-virtual {v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object v0

    const-string v1, "rect"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 37
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object v3

    invoke-virtual {v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDC()Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move-result-object v3

    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->getLeft()I

    move-result v4

    int-to-double v4, v4

    invoke-virtual {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteX(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "x"

    invoke-interface {v0, v3, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object v3

    invoke-virtual {v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDC()Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move-result-object v3

    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->getTop()I

    move-result v4

    int-to-double v4, v4

    invoke-virtual {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toAbsoluteY(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "y"

    invoke-interface {v0, v3, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object v3

    invoke-virtual {v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDC()Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move-result-object v3

    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->getRight()I

    move-result v4

    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->getLeft()I

    move-result v5

    sub-int/2addr v4, v5

    int-to-double v4, v4

    invoke-virtual {v3, v4, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeX(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "width"

    invoke-interface {v0, v3, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object v2

    invoke-virtual {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDC()Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move-result-object v2

    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->getBottom()I

    move-result v3

    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->getTop()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-double v3, v3

    invoke-virtual {v2, v3, v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide v2

    double-to-int v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "height"

    invoke-interface {v0, v2, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 59
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 61
    :cond_2
    check-cast p1, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;

    .line 62
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->bottom:I

    iget v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->bottom:I

    if-eq v2, v3, :cond_3

    return v1

    .line 64
    :cond_3
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->left:I

    iget v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->left:I

    if-eq v2, v3, :cond_4

    return v1

    .line 66
    :cond_4
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->right:I

    iget v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->right:I

    if-eq v2, v3, :cond_5

    return v1

    .line 68
    :cond_5
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->top:I

    iget p1, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->top:I

    if-eq v2, p1, :cond_6

    return v1

    :cond_6
    return v0
.end method

.method public getBottom()I
    .locals 1

    .line 32
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->bottom:I

    return v0
.end method

.method public getLeft()I
    .locals 1

    .line 20
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->left:I

    return v0
.end method

.method public getRight()I
    .locals 1

    .line 28
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->right:I

    return v0
.end method

.method public getTop()I
    .locals 1

    .line 24
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->top:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    .line 47
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->bottom:I

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 48
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->left:I

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 49
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->right:I

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 50
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgRectRegion;->top:I

    add-int/2addr v0, v1

    return v0
.end method
