.class public Lat/stefl/svm/tosvg/TranslationState;
.super Ljava/lang/Object;
.source "TranslationState.java"


# instance fields
.field private fillColor:Lat/stefl/svm/object/Color;

.field private fontDefinition:Lat/stefl/svm/object/basic/FontDefinition;

.field private lineColor:Lat/stefl/svm/object/Color;

.field private mapMode:Lat/stefl/svm/object/basic/MapMode;

.field private textColor:Lat/stefl/svm/object/Color;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Lat/stefl/svm/object/Color;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lat/stefl/svm/object/Color;-><init>(I)V

    iput-object v0, p0, Lat/stefl/svm/tosvg/TranslationState;->textColor:Lat/stefl/svm/object/Color;

    return-void
.end method


# virtual methods
.method public getFillColor()Lat/stefl/svm/object/Color;
    .locals 1

    .line 30
    iget-object v0, p0, Lat/stefl/svm/tosvg/TranslationState;->fillColor:Lat/stefl/svm/object/Color;

    return-object v0
.end method

.method public getFontDefinition()Lat/stefl/svm/object/basic/FontDefinition;
    .locals 1

    .line 22
    iget-object v0, p0, Lat/stefl/svm/tosvg/TranslationState;->fontDefinition:Lat/stefl/svm/object/basic/FontDefinition;

    return-object v0
.end method

.method public getLineColor()Lat/stefl/svm/object/Color;
    .locals 1

    .line 26
    iget-object v0, p0, Lat/stefl/svm/tosvg/TranslationState;->lineColor:Lat/stefl/svm/object/Color;

    return-object v0
.end method

.method public getMapMode()Lat/stefl/svm/object/basic/MapMode;
    .locals 1

    .line 18
    iget-object v0, p0, Lat/stefl/svm/tosvg/TranslationState;->mapMode:Lat/stefl/svm/object/basic/MapMode;

    return-object v0
.end method

.method public getTextColor()Lat/stefl/svm/object/Color;
    .locals 1

    .line 34
    iget-object v0, p0, Lat/stefl/svm/tosvg/TranslationState;->textColor:Lat/stefl/svm/object/Color;

    return-object v0
.end method

.method public setFillColor(Lat/stefl/svm/object/Color;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lat/stefl/svm/tosvg/TranslationState;->fillColor:Lat/stefl/svm/object/Color;

    return-void
.end method

.method public setFontDefinition(Lat/stefl/svm/object/basic/FontDefinition;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lat/stefl/svm/tosvg/TranslationState;->fontDefinition:Lat/stefl/svm/object/basic/FontDefinition;

    return-void
.end method

.method public setLineColor(Lat/stefl/svm/object/Color;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lat/stefl/svm/tosvg/TranslationState;->lineColor:Lat/stefl/svm/object/Color;

    return-void
.end method

.method public setMapMode(Lat/stefl/svm/object/basic/MapMode;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lat/stefl/svm/tosvg/TranslationState;->mapMode:Lat/stefl/svm/object/basic/MapMode;

    return-void
.end method

.method public setTextColor(Lat/stefl/svm/object/Color;)V
    .locals 0

    .line 54
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 56
    iput-object p1, p0, Lat/stefl/svm/tosvg/TranslationState;->textColor:Lat/stefl/svm/object/Color;

    return-void
.end method
