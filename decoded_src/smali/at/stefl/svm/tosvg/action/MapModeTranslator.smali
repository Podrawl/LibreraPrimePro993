.class public Lat/stefl/svm/tosvg/action/MapModeTranslator;
.super Lat/stefl/svm/tosvg/action/SVGActionTranslator;
.source "MapModeTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/svm/tosvg/action/SVGActionTranslator<",
        "Lat/stefl/svm/object/action/MapModeAction;",
        ">;"
    }
.end annotation


# static fields
.field public static final TRANSLATOR:Lat/stefl/svm/tosvg/action/MapModeTranslator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 11
    new-instance v0, Lat/stefl/svm/tosvg/action/MapModeTranslator;

    invoke-direct {v0}, Lat/stefl/svm/tosvg/action/MapModeTranslator;-><init>()V

    sput-object v0, Lat/stefl/svm/tosvg/action/MapModeTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/MapModeTranslator;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 14
    const-class v0, Lat/stefl/svm/object/action/MapModeAction;

    invoke-direct {p0, v0}, Lat/stefl/svm/tosvg/action/SVGActionTranslator;-><init>(Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method protected translateImpl(Lat/stefl/svm/object/action/MapModeAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    invoke-virtual {p1}, Lat/stefl/svm/object/action/MapModeAction;->getMapMode()Lat/stefl/svm/object/basic/MapMode;

    move-result-object p1

    invoke-virtual {p3, p1}, Lat/stefl/svm/tosvg/TranslationState;->setMapMode(Lat/stefl/svm/object/basic/MapMode;)V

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

    .line 9
    check-cast p1, Lat/stefl/svm/object/action/MapModeAction;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/svm/tosvg/action/MapModeTranslator;->translateImpl(Lat/stefl/svm/object/action/MapModeAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V

    return-void
.end method
