.class public Lat/stefl/opendocument/java/translator/content/TableElementTranslator;
.super Lat/stefl/opendocument/java/translator/content/DefaultStyledElementTranslator;
.source "TableElementTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Lat/stefl/opendocument/java/translator/context/TranslationContext;",
        ">",
        "Lat/stefl/opendocument/java/translator/content/DefaultStyledElementTranslator<",
        "TC;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 9
    new-array v0, v0, [Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    invoke-direct {p0, p1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultStyledElementTranslator;-><init>(Ljava/lang/String;[Lat/stefl/opendocument/java/translator/content/StyleAttribute;)V

    return-void
.end method
