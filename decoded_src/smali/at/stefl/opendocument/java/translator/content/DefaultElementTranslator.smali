.class public Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator;
.super Lat/stefl/commons/lwxml/translator/LWXMLElementReplacement;
.source "DefaultElementTranslator.java"

# interfaces
.implements Lat/stefl/opendocument/java/translator/StyleGenerator;
.implements Lat/stefl/opendocument/java/translator/ScriptGenerator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Lat/stefl/opendocument/java/translator/context/TranslationContext;",
        ">",
        "Lat/stefl/commons/lwxml/translator/LWXMLElementReplacement<",
        "TC;>;",
        "Lat/stefl/opendocument/java/translator/StyleGenerator<",
        "TC;>;",
        "Lat/stefl/opendocument/java/translator/ScriptGenerator<",
        "TC;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/translator/LWXMLElementReplacement;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public generateScript(Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/Writer;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public generateStyle(Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/Writer;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method
