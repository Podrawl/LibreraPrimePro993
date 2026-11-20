.class public Lat/stefl/svm/tosvg/SVGTranslator;
.super Ljava/lang/Object;
.source "SVGTranslator.java"


# static fields
.field public static final TRANSLATOR:Lat/stefl/svm/tosvg/SVGTranslator;


# instance fields
.field private final translatorMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Lat/stefl/svm/object/action/SVMAction;",
            ">;",
            "Lat/stefl/svm/tosvg/action/SVGActionTranslator<",
            "+",
            "Lat/stefl/svm/object/action/SVMAction;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    new-instance v0, Lat/stefl/svm/tosvg/SVGTranslator;

    invoke-direct {v0}, Lat/stefl/svm/tosvg/SVGTranslator;-><init>()V

    sput-object v0, Lat/stefl/svm/tosvg/SVGTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/SVGTranslator;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lat/stefl/svm/tosvg/SVGTranslator;->translatorMap:Ljava/util/Map;

    .line 34
    sget-object v0, Lat/stefl/svm/tosvg/action/MapModeTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/MapModeTranslator;

    invoke-virtual {p0, v0}, Lat/stefl/svm/tosvg/SVGTranslator;->addTranslator(Lat/stefl/svm/tosvg/action/SVGActionTranslator;)V

    .line 36
    sget-object v0, Lat/stefl/svm/tosvg/action/FillColorActionTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/FillColorActionTranslator;

    invoke-virtual {p0, v0}, Lat/stefl/svm/tosvg/SVGTranslator;->addTranslator(Lat/stefl/svm/tosvg/action/SVGActionTranslator;)V

    .line 37
    sget-object v0, Lat/stefl/svm/tosvg/action/LineColorActionTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/LineColorActionTranslator;

    invoke-virtual {p0, v0}, Lat/stefl/svm/tosvg/SVGTranslator;->addTranslator(Lat/stefl/svm/tosvg/action/SVGActionTranslator;)V

    .line 38
    sget-object v0, Lat/stefl/svm/tosvg/action/TextColorActionTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/TextColorActionTranslator;

    invoke-virtual {p0, v0}, Lat/stefl/svm/tosvg/SVGTranslator;->addTranslator(Lat/stefl/svm/tosvg/action/SVGActionTranslator;)V

    .line 40
    sget-object v0, Lat/stefl/svm/tosvg/action/RectangleActionTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/RectangleActionTranslator;

    invoke-virtual {p0, v0}, Lat/stefl/svm/tosvg/SVGTranslator;->addTranslator(Lat/stefl/svm/tosvg/action/SVGActionTranslator;)V

    .line 41
    sget-object v0, Lat/stefl/svm/tosvg/action/PolyLineActionTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/PolyLineActionTranslator;

    invoke-virtual {p0, v0}, Lat/stefl/svm/tosvg/SVGTranslator;->addTranslator(Lat/stefl/svm/tosvg/action/SVGActionTranslator;)V

    .line 42
    sget-object v0, Lat/stefl/svm/tosvg/action/PolygonActionTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/PolygonActionTranslator;

    invoke-virtual {p0, v0}, Lat/stefl/svm/tosvg/SVGTranslator;->addTranslator(Lat/stefl/svm/tosvg/action/SVGActionTranslator;)V

    .line 43
    sget-object v0, Lat/stefl/svm/tosvg/action/PolyPolygonActionTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/PolyPolygonActionTranslator;

    invoke-virtual {p0, v0}, Lat/stefl/svm/tosvg/SVGTranslator;->addTranslator(Lat/stefl/svm/tosvg/action/SVGActionTranslator;)V

    .line 45
    sget-object v0, Lat/stefl/svm/tosvg/action/FontActionTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/FontActionTranslator;

    invoke-virtual {p0, v0}, Lat/stefl/svm/tosvg/SVGTranslator;->addTranslator(Lat/stefl/svm/tosvg/action/SVGActionTranslator;)V

    .line 47
    sget-object v0, Lat/stefl/svm/tosvg/action/TextActionTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/TextActionTranslator;

    invoke-virtual {p0, v0}, Lat/stefl/svm/tosvg/SVGTranslator;->addTranslator(Lat/stefl/svm/tosvg/action/SVGActionTranslator;)V

    .line 48
    sget-object v0, Lat/stefl/svm/tosvg/action/TextArrayActionTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/TextArrayActionTranslator;

    invoke-virtual {p0, v0}, Lat/stefl/svm/tosvg/SVGTranslator;->addTranslator(Lat/stefl/svm/tosvg/action/SVGActionTranslator;)V

    return-void
.end method


# virtual methods
.method public addTranslator(Lat/stefl/svm/tosvg/action/SVGActionTranslator;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/svm/tosvg/action/SVGActionTranslator<",
            "+",
            "Lat/stefl/svm/object/action/SVMAction;",
            ">;)V"
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGTranslator;->translatorMap:Ljava/util/Map;

    invoke-virtual {p1}, Lat/stefl/svm/tosvg/action/SVGActionTranslator;->getActionClass()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public removeTranslator(Lat/stefl/svm/tosvg/action/SVGActionTranslator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/svm/tosvg/action/SVGActionTranslator<",
            "+",
            "Lat/stefl/svm/object/action/SVMAction;",
            ">;)V"
        }
    .end annotation

    .line 62
    invoke-virtual {p1}, Lat/stefl/svm/tosvg/action/SVGActionTranslator;->getActionClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p0, p1}, Lat/stefl/svm/tosvg/SVGTranslator;->removeTranslator(Ljava/lang/Class;)V

    return-void
.end method

.method public removeTranslator(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lat/stefl/svm/object/action/SVMAction;",
            ">;)V"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGTranslator;->translatorMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public translate(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    new-instance v0, Lat/stefl/svm/io/SVMReader;

    invoke-direct {v0, p1}, Lat/stefl/svm/io/SVMReader;-><init>(Ljava/io/InputStream;)V

    .line 68
    new-instance p1, Lat/stefl/svm/tosvg/SVGStateWriter;

    new-instance v1, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;

    new-instance v2, Lat/stefl/commons/io/CloseableOutputStream;

    invoke-direct {v2, p2}, Lat/stefl/commons/io/CloseableOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v1, v2}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {p1, v1}, Lat/stefl/svm/tosvg/SVGStateWriter;-><init>(Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V

    .line 71
    invoke-virtual {v0}, Lat/stefl/svm/io/SVMReader;->readHeader()Lat/stefl/svm/object/SVMHeader;

    move-result-object p2

    .line 73
    new-instance v1, Lat/stefl/svm/tosvg/TranslationState;

    invoke-direct {v1}, Lat/stefl/svm/tosvg/TranslationState;-><init>()V

    .line 74
    invoke-virtual {p2}, Lat/stefl/svm/object/SVMHeader;->getMapMode()Lat/stefl/svm/object/basic/MapMode;

    move-result-object v2

    invoke-virtual {v1, v2}, Lat/stefl/svm/tosvg/TranslationState;->setMapMode(Lat/stefl/svm/object/basic/MapMode;)V

    .line 76
    invoke-virtual {p1}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeHeader()V

    .line 77
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "0 0 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lat/stefl/svm/object/SVMHeader;->getSize()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object v3

    invoke-virtual {v3}, Lat/stefl/commons/math/vector/Vector2i;->getX()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 78
    invoke-virtual {p2}, Lat/stefl/svm/object/SVMHeader;->getSize()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object p2

    invoke-virtual {p2}, Lat/stefl/commons/math/vector/Vector2i;->getY()I

    move-result p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 77
    const-string v2, "viewBox"

    invoke-virtual {p1, v2, p2}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    :goto_0
    invoke-virtual {v0}, Lat/stefl/svm/io/SVMReader;->readAction()Lat/stefl/svm/object/action/SVMAction;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 82
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 83
    iget-object v3, p0, Lat/stefl/svm/tosvg/SVGTranslator;->translatorMap:Ljava/util/Map;

    .line 84
    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lat/stefl/svm/tosvg/action/SVGActionTranslator;

    if-nez v2, :cond_0

    goto :goto_0

    .line 86
    :cond_0
    invoke-virtual {v2, p2, p1, v1}, Lat/stefl/svm/tosvg/action/SVGActionTranslator;->translate(Lat/stefl/svm/object/action/SVMAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V

    goto :goto_0

    .line 89
    :cond_1
    invoke-virtual {p1}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeFooter()V

    .line 90
    invoke-virtual {p1}, Lat/stefl/svm/tosvg/SVGStateWriter;->flush()V

    .line 91
    invoke-virtual {p1}, Lat/stefl/svm/tosvg/SVGStateWriter;->close()V

    return-void
.end method
