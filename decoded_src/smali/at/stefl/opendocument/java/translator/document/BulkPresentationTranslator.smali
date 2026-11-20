.class public Lat/stefl/opendocument/java/translator/document/BulkPresentationTranslator;
.super Lat/stefl/opendocument/java/translator/document/GenericBulkDocumentTranslator;
.source "BulkPresentationTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/document/GenericBulkDocumentTranslator<",
        "Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;",
        "Lat/stefl/opendocument/java/translator/style/PresentationStyle;",
        "Lat/stefl/opendocument/java/translator/context/PresentationTranslationContext;",
        ">;"
    }
.end annotation


# static fields
.field private static final CONTENT_ELEMENT:Ljava/lang/String; = "office:presentation"

.field private static final PAGE_ELEMENT:Ljava/lang/String; = "draw:page"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    new-instance v0, Lat/stefl/opendocument/java/translator/document/PresentationTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/document/PresentationTranslator;-><init>()V

    invoke-direct {p0, v0}, Lat/stefl/opendocument/java/translator/document/BulkPresentationTranslator;-><init>(Lat/stefl/opendocument/java/translator/document/PresentationTranslator;)V

    return-void
.end method

.method public constructor <init>(Lat/stefl/opendocument/java/translator/document/PresentationTranslator;)V
    .locals 2

    .line 19
    const-string v0, "office:presentation"

    const-string v1, "draw:page"

    invoke-direct {p0, p1, v0, v1}, Lat/stefl/opendocument/java/translator/document/GenericBulkDocumentTranslator;-><init>(Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
