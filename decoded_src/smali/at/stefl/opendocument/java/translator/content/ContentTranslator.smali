.class public abstract Lat/stefl/opendocument/java/translator/content/ContentTranslator;
.super Lat/stefl/commons/lwxml/translator/LWXMLHierarchyTranslator;
.source "ContentTranslator.java"

# interfaces
.implements Lat/stefl/opendocument/java/translator/StyleGenerator;
.implements Lat/stefl/opendocument/java/translator/ScriptGenerator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Lat/stefl/opendocument/java/translator/context/TranslationContext;",
        ">",
        "Lat/stefl/commons/lwxml/translator/LWXMLHierarchyTranslator<",
        "TC;>;",
        "Lat/stefl/opendocument/java/translator/StyleGenerator<",
        "TC;>;",
        "Lat/stefl/opendocument/java/translator/ScriptGenerator<",
        "TC;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lat/stefl/commons/lwxml/translator/LWXMLHierarchyTranslator;-><init>()V

    return-void
.end method


# virtual methods
.method public generateScript(Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 3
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

    .line 28
    invoke-virtual {p0}, Lat/stefl/opendocument/java/translator/content/ContentTranslator;->elementTranslators()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;

    .line 29
    instance-of v2, v1, Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator;

    if-nez v2, :cond_0

    goto :goto_0

    .line 31
    :cond_0
    check-cast v1, Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator;

    .line 32
    invoke-virtual {v1, p1, p2}, Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator;->generateScript(Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public generateStyle(Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 3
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

    .line 18
    invoke-virtual {p0}, Lat/stefl/opendocument/java/translator/content/ContentTranslator;->elementTranslators()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;

    .line 19
    instance-of v2, v1, Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator;

    if-nez v2, :cond_0

    goto :goto_0

    .line 21
    :cond_0
    check-cast v1, Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator;

    .line 22
    invoke-virtual {v1, p1, p2}, Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator;->generateStyle(Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    goto :goto_0

    :cond_1
    return-void
.end method
