.class public Lat/stefl/opendocument/java/translator/context/PresentationTranslationContext;
.super Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;
.source "PresentationTranslationContext.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/context/GenericTranslationContext<",
        "Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;",
        "Lat/stefl/opendocument/java/translator/style/PresentationStyle;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 10
    const-class v0, Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;

    const-class v1, Lat/stefl/opendocument/java/translator/style/PresentationStyle;

    invoke-direct {p0, v0, v1}, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;-><init>(Ljava/lang/Class;Ljava/lang/Class;)V

    return-void
.end method
