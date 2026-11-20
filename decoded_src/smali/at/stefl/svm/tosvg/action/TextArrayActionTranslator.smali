.class public Lat/stefl/svm/tosvg/action/TextArrayActionTranslator;
.super Lat/stefl/svm/tosvg/action/SVGActionTranslator;
.source "TextArrayActionTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/svm/tosvg/action/SVGActionTranslator<",
        "Lat/stefl/svm/object/action/TextArrayAction;",
        ">;"
    }
.end annotation


# static fields
.field public static final TRANSLATOR:Lat/stefl/svm/tosvg/action/TextArrayActionTranslator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Lat/stefl/svm/tosvg/action/TextArrayActionTranslator;

    invoke-direct {v0}, Lat/stefl/svm/tosvg/action/TextArrayActionTranslator;-><init>()V

    sput-object v0, Lat/stefl/svm/tosvg/action/TextArrayActionTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/TextArrayActionTranslator;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 17
    const-class v0, Lat/stefl/svm/object/action/TextArrayAction;

    invoke-direct {p0, v0}, Lat/stefl/svm/tosvg/action/SVGActionTranslator;-><init>(Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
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
    check-cast p1, Lat/stefl/svm/object/action/TextArrayAction;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/svm/tosvg/action/TextArrayActionTranslator;->translateImpl(Lat/stefl/svm/object/action/TextArrayAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V

    return-void
.end method

.method protected translateImpl(Lat/stefl/svm/object/action/TextArrayAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    invoke-virtual {p1}, Lat/stefl/svm/object/action/TextArrayAction;->getStartPoint()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object v0

    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2i;->getAsVector2d()Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v0

    .line 25
    invoke-virtual {p1}, Lat/stefl/svm/object/action/TextArrayAction;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lat/stefl/svm/object/action/TextArrayAction;->getIndex()I

    move-result v2

    .line 26
    invoke-virtual {p1}, Lat/stefl/svm/object/action/TextArrayAction;->getIndex()I

    move-result v3

    invoke-virtual {p1}, Lat/stefl/svm/object/action/TextArrayAction;->getLength()I

    move-result p1

    add-int/2addr v3, p1

    .line 25
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 28
    invoke-static {v0, p3}, Lat/stefl/svm/tosvg/TranslationUtil;->transform(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/svm/tosvg/TranslationState;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v0

    .line 30
    invoke-static {p3}, Lat/stefl/svm/tosvg/TranslationUtil;->getTextStyle(Lat/stefl/svm/tosvg/TranslationState;)Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;

    move-result-object p3

    invoke-virtual {p2, v0, p1, p3}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeText(Lat/stefl/commons/math/vector/Vector2d;Ljava/lang/String;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    return-void
.end method
