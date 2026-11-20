.class public Lat/stefl/opendocument/java/translator/content/SimpleTableCellTranslator;
.super Lat/stefl/opendocument/java/translator/content/TableElementTranslator;
.source "SimpleTableCellTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/content/TableElementTranslator<",
        "Lat/stefl/opendocument/java/translator/context/TranslationContext;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 9
    const-string v0, "td"

    invoke-direct {p0, v0}, Lat/stefl/opendocument/java/translator/content/TableElementTranslator;-><init>(Ljava/lang/String;)V

    .line 11
    const-string v0, "table:number-columns-spanned"

    const-string v1, "colspan"

    invoke-virtual {p0, v0, v1}, Lat/stefl/opendocument/java/translator/content/SimpleTableCellTranslator;->addAttributeTranslator(Ljava/lang/String;Ljava/lang/String;)Z

    .line 12
    const-string v0, "table:number-rows-spanned"

    const-string v1, "rowspan"

    invoke-virtual {p0, v0, v1}, Lat/stefl/opendocument/java/translator/content/SimpleTableCellTranslator;->addAttributeTranslator(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method
