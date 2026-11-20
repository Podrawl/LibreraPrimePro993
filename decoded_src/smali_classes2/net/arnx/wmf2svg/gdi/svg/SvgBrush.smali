.class Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;
.super Lnet/arnx/wmf2svg/gdi/svg/SvgObject;
.source "SvgBrush.java"

# interfaces
.implements Lnet/arnx/wmf2svg/gdi/GdiBrush;


# instance fields
.field private color:I

.field private hatch:I

.field private style:I


# direct methods
.method public constructor <init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;III)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgObject;-><init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;)V

    .line 39
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->style:I

    .line 40
    iput p3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->color:I

    .line 41
    iput p4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->hatch:I

    return-void
.end method


# virtual methods
.method public createFillPattern(Ljava/lang/String;)Lorg/w3c/dom/Element;
    .locals 13

    .line 59
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->style:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_7

    .line 60
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object v0

    invoke-virtual {v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object v0

    const-string v2, "pattern"

    invoke-interface {v0, v2}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    .line 61
    const-string v2, "id"

    invoke-interface {v0, v2, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    const-string p1, "patternUnits"

    const-string v2, "userSpaceOnUse"

    invoke-interface {v0, p1, v2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v4, "x"

    invoke-interface {v0, v4, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v5

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v5, "y"

    invoke-interface {v0, v5, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v6, 0x8

    invoke-virtual {p0, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v7

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v7, "width"

    invoke-interface {v0, v7, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v8

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v8, "height"

    invoke-interface {v0, v8, p1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object p1

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDC()Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move-result-object p1

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBkMode()I

    move-result p1

    if-ne p1, v1, :cond_0

    .line 69
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object p1

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object p1

    const-string v9, "rect"

    invoke-interface {p1, v9}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p1

    .line 70
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object v9

    invoke-virtual {v9}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDC()Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move-result-object v9

    invoke-virtual {v9}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getBkColor()I

    move-result v9

    invoke-static {v9}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toColor(I)Ljava/lang/String;

    move-result-object v9

    const-string v10, "fill"

    invoke-interface {p1, v10, v9}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {p1, v4, v9}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v5, v4}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v7, v4}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v8, v4}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    invoke-interface {v0, p1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 78
    :cond_0
    iget p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->hatch:I

    const-string v4, "y2"

    const-string v5, "x2"

    const-string v7, "y1"

    const-string v8, "x1"

    const-string v9, "stroke"

    const-string v10, "line"

    const/4 v11, 0x4

    if-eqz p1, :cond_6

    const/4 v12, 0x1

    if-eq p1, v12, :cond_5

    if-eq p1, v1, :cond_4

    const/4 v1, 0x3

    if-eq p1, v1, :cond_3

    if-eq p1, v11, :cond_2

    const/4 v1, 0x5

    if-eq p1, v1, :cond_1

    return-object v0

    .line 132
    :cond_1
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object p1

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object p1

    invoke-interface {p1, v10}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p1

    .line 133
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->color:I

    invoke-static {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toColor(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v9, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v11

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v8, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v11

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v7, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v11

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v5, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v11

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v4, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    invoke-interface {v0, p1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 139
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object p1

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object p1

    invoke-interface {p1, v10}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p1

    .line 140
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->color:I

    invoke-static {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toColor(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v9, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v8, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v7, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v5, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v4, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    invoke-interface {v0, p1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-object v0

    .line 116
    :cond_2
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object p1

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object p1

    invoke-interface {p1, v10}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p1

    .line 117
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->color:I

    invoke-static {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toColor(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v9, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v8, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v11}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v7, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v5, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v11}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v4, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    invoke-interface {v0, p1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 123
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object p1

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object p1

    invoke-interface {p1, v10}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p1

    .line 124
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->color:I

    invoke-static {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toColor(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v9, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v11}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v8, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v7, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v11}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v5, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v4, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    invoke-interface {v0, p1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-object v0

    .line 107
    :cond_3
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object p1

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object p1

    invoke-interface {p1, v10}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p1

    .line 108
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->color:I

    invoke-static {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toColor(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v9, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v8, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v7, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v5, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v4, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    invoke-interface {v0, p1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-object v0

    .line 98
    :cond_4
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object p1

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object p1

    invoke-interface {p1, v10}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p1

    .line 99
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->color:I

    invoke-static {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toColor(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v9, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v8, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v7, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v5, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v4, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    invoke-interface {v0, p1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-object v0

    .line 89
    :cond_5
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object p1

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object p1

    invoke-interface {p1, v10}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p1

    .line 90
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->color:I

    invoke-static {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toColor(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v9, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v11}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v8, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v7, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v11}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v5, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v4, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    invoke-interface {v0, p1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-object v0

    .line 80
    :cond_6
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object p1

    invoke-virtual {p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object p1

    invoke-interface {p1, v10}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p1

    .line 81
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->color:I

    invoke-static {v1}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toColor(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v9, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v8, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v11}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v7, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v5, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v11}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toRealSize(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v4, v1}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    invoke-interface {v0, p1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-object v0

    :cond_7
    const/4 p1, 0x0

    return-object p1
.end method

.method public createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;
    .locals 3

    .line 180
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object v0

    invoke-virtual {v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " { "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " }\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/w3c/dom/Document;->createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;

    move-result-object p1

    return-object p1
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

    .line 167
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 169
    :cond_2
    check-cast p1, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;

    .line 170
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->color:I

    iget v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->color:I

    if-eq v2, v3, :cond_3

    return v1

    .line 172
    :cond_3
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->hatch:I

    iget v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->hatch:I

    if-eq v2, v3, :cond_4

    return v1

    .line 174
    :cond_4
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->style:I

    iget p1, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->style:I

    if-eq v2, p1, :cond_5

    return v1

    :cond_5
    return v0
.end method

.method public getColor()I
    .locals 1

    .line 49
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->color:I

    return v0
.end method

.method public getHatch()I
    .locals 1

    .line 53
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->hatch:I

    return v0
.end method

.method public getStyle()I
    .locals 1

    .line 45
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->style:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    .line 156
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->color:I

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 157
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->hatch:I

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 158
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->style:I

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 184
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 187
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->style:I

    if-eqz v1, :cond_0

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    .line 194
    const-string v1, "fill: none; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 189
    :cond_0
    const-string v1, "fill: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->color:I

    invoke-static {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgBrush;->toColor(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "; "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 197
    :cond_1
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 198
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
