.class public Lat/stefl/svm/tosvg/action/RectangleActionTranslator;
.super Lat/stefl/svm/tosvg/action/SVGActionTranslator;
.source "RectangleActionTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/svm/tosvg/action/SVGActionTranslator<",
        "Lat/stefl/svm/object/action/RectangleAction;",
        ">;"
    }
.end annotation


# static fields
.field public static final TRANSLATOR:Lat/stefl/svm/tosvg/action/RectangleActionTranslator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Lat/stefl/svm/tosvg/action/RectangleActionTranslator;

    invoke-direct {v0}, Lat/stefl/svm/tosvg/action/RectangleActionTranslator;-><init>()V

    sput-object v0, Lat/stefl/svm/tosvg/action/RectangleActionTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/RectangleActionTranslator;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 17
    const-class v0, Lat/stefl/svm/object/action/RectangleAction;

    invoke-direct {p0, v0}, Lat/stefl/svm/tosvg/action/SVGActionTranslator;-><init>(Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method protected translateImpl(Lat/stefl/svm/object/action/RectangleAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    invoke-virtual {p1}, Lat/stefl/svm/object/action/RectangleAction;->getRectangle()Lat/stefl/commons/math/RectangleI;

    move-result-object p1

    invoke-virtual {p1}, Lat/stefl/commons/math/RectangleI;->getAsRectangleD()Lat/stefl/commons/math/RectangleD;

    move-result-object p1

    .line 25
    invoke-static {p1, p3}, Lat/stefl/svm/tosvg/TranslationUtil;->transform(Lat/stefl/commons/math/RectangleD;Lat/stefl/svm/tosvg/TranslationState;)Lat/stefl/commons/math/RectangleD;

    move-result-object p1

    .line 27
    invoke-static {p3}, Lat/stefl/svm/tosvg/TranslationUtil;->getShapeStyle(Lat/stefl/svm/tosvg/TranslationState;)Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeRectange(Lat/stefl/commons/math/RectangleD;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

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

    .line 11
    check-cast p1, Lat/stefl/svm/object/action/RectangleAction;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/svm/tosvg/action/RectangleActionTranslator;->translateImpl(Lat/stefl/svm/object/action/RectangleAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V

    return-void
.end method
