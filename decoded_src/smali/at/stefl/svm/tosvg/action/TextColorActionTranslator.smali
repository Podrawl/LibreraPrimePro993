.class public Lat/stefl/svm/tosvg/action/TextColorActionTranslator;
.super Lat/stefl/svm/tosvg/action/ColorActionTranslator;
.source "TextColorActionTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/svm/tosvg/action/ColorActionTranslator<",
        "Lat/stefl/svm/object/action/TextColorAction;",
        ">;"
    }
.end annotation


# static fields
.field public static final TRANSLATOR:Lat/stefl/svm/tosvg/action/TextColorActionTranslator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    new-instance v0, Lat/stefl/svm/tosvg/action/TextColorActionTranslator;

    invoke-direct {v0}, Lat/stefl/svm/tosvg/action/TextColorActionTranslator;-><init>()V

    sput-object v0, Lat/stefl/svm/tosvg/action/TextColorActionTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/action/TextColorActionTranslator;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 15
    const-class v0, Lat/stefl/svm/object/action/TextColorAction;

    invoke-direct {p0, v0}, Lat/stefl/svm/tosvg/action/ColorActionTranslator;-><init>(Ljava/lang/Class;)V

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

    .line 9
    check-cast p1, Lat/stefl/svm/object/action/TextColorAction;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/svm/tosvg/action/TextColorActionTranslator;->translateImpl(Lat/stefl/svm/object/action/TextColorAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V

    return-void
.end method

.method protected translateImpl(Lat/stefl/svm/object/action/TextColorAction;Lat/stefl/svm/tosvg/SVGStateWriter;Lat/stefl/svm/tosvg/TranslationState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    invoke-virtual {p1}, Lat/stefl/svm/object/action/TextColorAction;->getColor()Lat/stefl/svm/object/Color;

    move-result-object p1

    invoke-virtual {p3, p1}, Lat/stefl/svm/tosvg/TranslationState;->setTextColor(Lat/stefl/svm/object/Color;)V

    return-void
.end method
