.class public Lat/stefl/svm/tosvg/action/LineColorActionTranslator;
.super Lat/stefl/svm/tosvg/action/ColorActionTranslator;
.source "LineColorActionTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/svm/tosvg/action/ColorActionTranslator<",
        "Lat/stefl/svm/object/action/LineColorAction;",
        ">;"
    }
.end annotation


# static fields
.field public static final TRANSLATOR:Lat/stefl/svm/tosvg/action/LineColorActionTranslator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    new-instance v0, Lat/stefl/svm/tosvg/action/LineColorActionTranslator;

    invoke-direct {v0}, Lat/stefl/svm/tosvg/action/LineColorActionTranslator;-><init>()V

    sput-object v0, Lat/stefl/svm/tosvg/action/LineColorActionTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/LineColorActionTranslator;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 15
    const-class v0, Lat/stefl/svm/object/action/LineColorAction;

    invoke-direct {p0, v0}, Lat/stefl/svm/tosvg/action/ColorActionTranslator;-><init>(Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method protected translateImpl(Lat/stefl/svm/object/action/LineColorAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    invoke-virtual {p1}, Lat/stefl/svm/object/action/LineColorAction;->isSet()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lat/stefl/svm/object/action/LineColorAction;->getColor()Lat/stefl/svm/object/Color;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p3, p1}, Lat/stefl/svm/tosvg/TranslationState;->setLineColor(Lat/stefl/svm/object/Color;)V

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
    check-cast p1, Lat/stefl/svm/object/action/LineColorAction;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/svm/tosvg/action/LineColorActionTranslator;->translateImpl(Lat/stefl/svm/object/action/LineColorAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V

    return-void
.end method
