.class public Lat/stefl/svm/tosvg/action/FillColorActionTranslator;
.super Lat/stefl/svm/tosvg/action/ColorActionTranslator;
.source "FillColorActionTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/svm/tosvg/action/ColorActionTranslator<",
        "Lat/stefl/svm/object/action/FillColorAction;",
        ">;"
    }
.end annotation


# static fields
.field public static final TRANSLATOR:Lat/stefl/svm/tosvg/action/FillColorActionTranslator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    new-instance v0, Lat/stefl/svm/tosvg/action/FillColorActionTranslator;

    invoke-direct {v0}, Lat/stefl/svm/tosvg/action/FillColorActionTranslator;-><init>()V

    sput-object v0, Lat/stefl/svm/tosvg/action/FillColorActionTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/FillColorActionTranslator;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 15
    const-class v0, Lat/stefl/svm/object/action/FillColorAction;

    invoke-direct {p0, v0}, Lat/stefl/svm/tosvg/action/ColorActionTranslator;-><init>(Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method protected translateImpl(Lat/stefl/svm/object/action/FillColorAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    invoke-virtual {p1}, Lat/stefl/svm/object/action/FillColorAction;->isSet()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lat/stefl/svm/object/action/FillColorAction;->getColor()Lat/stefl/svm/object/Color;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p3, p1}, Lat/stefl/svm/tosvg/TranslationState;->setFillColor(Lat/stefl/svm/object/Color;)V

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
    check-cast p1, Lat/stefl/svm/object/action/FillColorAction;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/svm/tosvg/action/FillColorActionTranslator;->translateImpl(Lat/stefl/svm/object/action/FillColorAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V

    return-void
.end method
