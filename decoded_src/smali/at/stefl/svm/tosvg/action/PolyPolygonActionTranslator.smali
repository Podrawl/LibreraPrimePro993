.class public Lat/stefl/svm/tosvg/action/PolyPolygonActionTranslator;
.super Lat/stefl/svm/tosvg/action/SVGActionTranslator;
.source "PolyPolygonActionTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/svm/tosvg/action/SVGActionTranslator<",
        "Lat/stefl/svm/object/action/PolyPolygonAction;",
        ">;"
    }
.end annotation


# static fields
.field public static final TRANSLATOR:Lat/stefl/svm/tosvg/action/PolyPolygonActionTranslator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    new-instance v0, Lat/stefl/svm/tosvg/action/PolyPolygonActionTranslator;

    invoke-direct {v0}, Lat/stefl/svm/tosvg/action/PolyPolygonActionTranslator;-><init>()V

    sput-object v0, Lat/stefl/svm/tosvg/action/PolyPolygonActionTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/PolyPolygonActionTranslator;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 20
    const-class v0, Lat/stefl/svm/object/action/PolyPolygonAction;

    invoke-direct {p0, v0}, Lat/stefl/svm/tosvg/action/SVGActionTranslator;-><init>(Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method protected translateImpl(Lat/stefl/svm/object/action/PolyPolygonAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    invoke-virtual {p1}, Lat/stefl/svm/object/action/PolyPolygonAction;->getSimplePolyPolygon()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 27
    invoke-static {v0}, Lat/stefl/svm/tosvg/SVGUtil;->getPoints(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    .line 28
    invoke-static {v0, p3}, Lat/stefl/svm/tosvg/TranslationUtil;->transform(Ljava/util/List;Lat/stefl/svm/tosvg/TranslationState;)Ljava/util/ArrayList;

    move-result-object v0

    .line 30
    invoke-static {p3}, Lat/stefl/svm/tosvg/TranslationUtil;->getShapeStyle(Lat/stefl/svm/tosvg/TranslationState;)Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lat/stefl/svm/tosvg/SVGStateWriter;->writePolygon(Ljava/util/Collection;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected bridge synthetic translateImpl(Lat/stefl/svm/object/action/SVMAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 14
    check-cast p1, Lat/stefl/svm/object/action/PolyPolygonAction;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/svm/tosvg/action/PolyPolygonActionTranslator;->translateImpl(Lat/stefl/svm/object/action/PolyPolygonAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V

    return-void
.end method
