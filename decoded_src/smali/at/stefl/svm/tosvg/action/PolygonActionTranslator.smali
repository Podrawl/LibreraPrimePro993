.class public Lat/stefl/svm/tosvg/action/PolygonActionTranslator;
.super Lat/stefl/svm/tosvg/action/SVGActionTranslator;
.source "PolygonActionTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/svm/tosvg/action/SVGActionTranslator<",
        "Lat/stefl/svm/object/action/PolygonAction;",
        ">;"
    }
.end annotation


# static fields
.field public static final TRANSLATOR:Lat/stefl/svm/tosvg/action/PolygonActionTranslator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 15
    new-instance v0, Lat/stefl/svm/tosvg/action/PolygonActionTranslator;

    invoke-direct {v0}, Lat/stefl/svm/tosvg/action/PolygonActionTranslator;-><init>()V

    sput-object v0, Lat/stefl/svm/tosvg/action/PolygonActionTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/PolygonActionTranslator;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 18
    const-class v0, Lat/stefl/svm/object/action/PolygonAction;

    invoke-direct {p0, v0}, Lat/stefl/svm/tosvg/action/SVGActionTranslator;-><init>(Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method protected translateImpl(Lat/stefl/svm/object/action/PolygonAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    invoke-virtual {p1}, Lat/stefl/svm/object/action/PolygonAction;->getSimplePolygon()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lat/stefl/svm/tosvg/SVGUtil;->getPoints(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    .line 25
    invoke-static {p1, p3}, Lat/stefl/svm/tosvg/TranslationUtil;->transform(Ljava/util/List;Lat/stefl/svm/tosvg/TranslationState;)Ljava/util/ArrayList;

    move-result-object p1

    .line 27
    invoke-static {p3}, Lat/stefl/svm/tosvg/TranslationUtil;->getShapeStyle(Lat/stefl/svm/tosvg/TranslationState;)Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Lat/stefl/svm/tosvg/SVGStateWriter;->writePolygon(Ljava/util/Collection;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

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

    .line 13
    check-cast p1, Lat/stefl/svm/object/action/PolygonAction;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/svm/tosvg/action/PolygonActionTranslator;->translateImpl(Lat/stefl/svm/object/action/PolygonAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V

    return-void
.end method
