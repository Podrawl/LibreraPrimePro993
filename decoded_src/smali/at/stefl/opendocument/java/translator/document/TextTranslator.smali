.class public Lat/stefl/opendocument/java/translator/document/TextTranslator;
.super Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;
.source "TextTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator<",
        "Lat/stefl/opendocument/java/odf/OpenDocumentText;",
        "Lat/stefl/opendocument/java/translator/style/TextStyle;",
        "Lat/stefl/opendocument/java/translator/context/TextTranslationContext;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 14
    new-instance v0, Lat/stefl/opendocument/java/translator/style/TextStyleTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/style/TextStyleTranslator;-><init>()V

    new-instance v1, Lat/stefl/opendocument/java/translator/content/TextContentTranslator;

    invoke-direct {v1}, Lat/stefl/opendocument/java/translator/content/TextContentTranslator;-><init>()V

    invoke-direct {p0, v0, v1}, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;-><init>(Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;Lat/stefl/opendocument/java/translator/content/ContentTranslator;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic createContext()Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;
    .locals 1

    .line 9
    invoke-virtual {p0}, Lat/stefl/opendocument/java/translator/document/TextTranslator;->createContext()Lat/stefl/opendocument/java/translator/context/TextTranslationContext;

    move-result-object v0

    return-object v0
.end method

.method protected createContext()Lat/stefl/opendocument/java/translator/context/TextTranslationContext;
    .locals 1

    .line 19
    new-instance v0, Lat/stefl/opendocument/java/translator/context/TextTranslationContext;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/context/TextTranslationContext;-><init>()V

    return-object v0
.end method
