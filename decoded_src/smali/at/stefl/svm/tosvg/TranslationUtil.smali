.class public Lat/stefl/svm/tosvg/TranslationUtil;
.super Ljava/lang/Object;
.source "TranslationUtil.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getLineStyle(Lat/stefl/svm/tosvg/TranslationState;)Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;
    .locals 1

    .line 84
    new-instance v0, Lat/stefl/svm/tosvg/TranslationUtil$1;

    invoke-direct {v0, p0}, Lat/stefl/svm/tosvg/TranslationUtil$1;-><init>(Lat/stefl/svm/tosvg/TranslationState;)V

    return-object v0
.end method

.method public static getPolyLineStyle(Lat/stefl/svm/tosvg/TranslationState;)Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;
    .locals 1

    .line 93
    new-instance v0, Lat/stefl/svm/tosvg/TranslationUtil$2;

    invoke-direct {v0, p0}, Lat/stefl/svm/tosvg/TranslationUtil$2;-><init>(Lat/stefl/svm/tosvg/TranslationState;)V

    return-object v0
.end method

.method public static getShapeStyle(Lat/stefl/svm/tosvg/TranslationState;)Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;
    .locals 1

    .line 103
    new-instance v0, Lat/stefl/svm/tosvg/TranslationUtil$3;

    invoke-direct {v0, p0}, Lat/stefl/svm/tosvg/TranslationUtil$3;-><init>(Lat/stefl/svm/tosvg/TranslationState;)V

    return-object v0
.end method

.method public static getTextStyle(Lat/stefl/svm/tosvg/TranslationState;)Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;
    .locals 1

    .line 113
    new-instance v0, Lat/stefl/svm/tosvg/TranslationUtil$4;

    invoke-direct {v0, p0}, Lat/stefl/svm/tosvg/TranslationUtil$4;-><init>(Lat/stefl/svm/tosvg/TranslationState;)V

    return-object v0
.end method

.method public static transform(Lat/stefl/commons/math/RectangleD;Lat/stefl/svm/tosvg/TranslationState;)Lat/stefl/commons/math/RectangleD;
    .locals 10

    .line 37
    invoke-virtual {p0}, Lat/stefl/commons/math/RectangleD;->getLeftTop()Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v0

    invoke-static {v0, p1}, Lat/stefl/svm/tosvg/TranslationUtil;->transform(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/svm/tosvg/TranslationState;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v0

    .line 38
    invoke-virtual {p0}, Lat/stefl/commons/math/RectangleD;->getRightBottom()Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p0

    invoke-static {p0, p1}, Lat/stefl/svm/tosvg/TranslationUtil;->transform(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/svm/tosvg/TranslationState;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p0

    .line 40
    new-instance v1, Lat/stefl/commons/math/RectangleD;

    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v2

    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v4

    .line 41
    invoke-virtual {p0}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v6

    invoke-virtual {p0}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v8

    invoke-direct/range {v1 .. v9}, Lat/stefl/commons/math/RectangleD;-><init>(DDDD)V

    return-object v1
.end method

.method public static transform(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/svm/tosvg/TranslationState;)Lat/stefl/commons/math/vector/Vector2d;
    .locals 6

    .line 19
    invoke-virtual {p1}, Lat/stefl/svm/tosvg/TranslationState;->getMapMode()Lat/stefl/svm/object/basic/MapMode;

    move-result-object p1

    .line 20
    invoke-virtual {p1}, Lat/stefl/svm/object/basic/MapMode;->getScaleX()Lat/stefl/svm/object/Fraction;

    move-result-object v0

    .line 21
    invoke-virtual {p1}, Lat/stefl/svm/object/basic/MapMode;->getScaleY()Lat/stefl/svm/object/Fraction;

    move-result-object v1

    .line 23
    invoke-virtual {v0}, Lat/stefl/svm/object/Fraction;->getNumeratior()I

    move-result v2

    int-to-double v2, v2

    .line 24
    invoke-virtual {v0}, Lat/stefl/svm/object/Fraction;->getDenominator()I

    move-result v0

    int-to-double v4, v0

    div-double/2addr v2, v4

    .line 25
    invoke-virtual {v1}, Lat/stefl/svm/object/Fraction;->getNumeratior()I

    move-result v0

    int-to-double v4, v0

    .line 26
    invoke-virtual {v1}, Lat/stefl/svm/object/Fraction;->getDenominator()I

    move-result v0

    int-to-double v0, v0

    div-double/2addr v4, v0

    .line 28
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0, v2, v3, v4, v5}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    .line 29
    invoke-virtual {p1}, Lat/stefl/svm/object/basic/MapMode;->getOrigin()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object p1

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2i;->getAsVector2d()Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p1

    .line 31
    invoke-virtual {p0, v0}, Lat/stefl/commons/math/vector/Vector2d;->mul(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p0

    invoke-virtual {p0, p1}, Lat/stefl/commons/math/vector/Vector2d;->add(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p0

    return-object p0
.end method

.method public static transform(Ljava/util/List;Lat/stefl/svm/tosvg/TranslationState;)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lat/stefl/commons/math/vector/Vector2d;",
            ">;",
            "Lat/stefl/svm/tosvg/TranslationState;",
            ")",
            "Ljava/util/ArrayList<",
            "Lat/stefl/commons/math/vector/Vector2d;",
            ">;"
        }
    .end annotation

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 49
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/commons/math/vector/Vector2d;

    .line 50
    invoke-static {v1, p1}, Lat/stefl/svm/tosvg/TranslationUtil;->transform(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/svm/tosvg/TranslationState;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static writeFillStyle(Lat/stefl/svm/tosvg/TranslationState;Ljava/io/Writer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    sget-object v0, Lat/stefl/svm/tosvg/ColorType;->FILL:Lat/stefl/svm/tosvg/ColorType;

    invoke-virtual {p0}, Lat/stefl/svm/tosvg/TranslationState;->getFillColor()Lat/stefl/svm/object/Color;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lat/stefl/svm/tosvg/ColorType;->writeProperty(Lat/stefl/svm/object/Color;Ljava/io/Writer;)V

    return-void
.end method

.method public static writeFontStyle(Lat/stefl/svm/tosvg/TranslationState;Ljava/io/Writer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    const-string v0, "font-family:"

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 75
    invoke-virtual {p0}, Lat/stefl/svm/tosvg/TranslationState;->getFontDefinition()Lat/stefl/svm/object/basic/FontDefinition;

    move-result-object v0

    invoke-virtual {v0}, Lat/stefl/svm/object/basic/FontDefinition;->getFamilyName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 76
    const-string v0, ";"

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 78
    const-string v1, "font-size:"

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 79
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lat/stefl/svm/tosvg/TranslationState;->getFontDefinition()Lat/stefl/svm/object/basic/FontDefinition;

    move-result-object p0

    invoke-virtual {p0}, Lat/stefl/svm/object/basic/FontDefinition;->getSize()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object p0

    invoke-virtual {p0}, Lat/stefl/commons/math/vector/Vector2i;->getY()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 80
    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

.method public static writeLineStyle(Lat/stefl/svm/tosvg/TranslationState;Ljava/io/Writer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    sget-object v0, Lat/stefl/svm/tosvg/ColorType;->STROKE:Lat/stefl/svm/tosvg/ColorType;

    invoke-virtual {p0}, Lat/stefl/svm/tosvg/TranslationState;->getLineColor()Lat/stefl/svm/object/Color;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lat/stefl/svm/tosvg/ColorType;->writeProperty(Lat/stefl/svm/object/Color;Ljava/io/Writer;)V

    .line 59
    const-string p0, "vector-effect:non-scaling-stroke;"

    invoke-virtual {p1, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

.method public static writeTextStyle(Lat/stefl/svm/tosvg/TranslationState;Ljava/io/Writer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    sget-object v0, Lat/stefl/svm/tosvg/ColorType;->FILL:Lat/stefl/svm/tosvg/ColorType;

    invoke-virtual {p0}, Lat/stefl/svm/tosvg/TranslationState;->getTextColor()Lat/stefl/svm/object/Color;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lat/stefl/svm/tosvg/ColorType;->writeProperty(Lat/stefl/svm/object/Color;Ljava/io/Writer;)V

    return-void
.end method
