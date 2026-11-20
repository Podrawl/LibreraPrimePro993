.class public abstract Lat/stefl/opendocument/java/translator/document/DocumentTranslator;
.super Ljava/lang/Object;
.source "DocumentTranslator.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getCurrentContext()Lat/stefl/opendocument/java/translator/context/TranslationContext;
.end method

.method public getCurrentProgress()D
    .locals 2

    .line 16
    invoke-virtual {p0}, Lat/stefl/opendocument/java/translator/document/DocumentTranslator;->getCurrentContext()Lat/stefl/opendocument/java/translator/context/TranslationContext;

    move-result-object v0

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 17
    :cond_0
    invoke-virtual {v0}, Lat/stefl/opendocument/java/translator/context/TranslationContext;->getProgress()D

    move-result-wide v0

    return-wide v0
.end method

.method public isCurrentOutputTruncated()Z
    .locals 1

    .line 22
    invoke-virtual {p0}, Lat/stefl/opendocument/java/translator/document/DocumentTranslator;->getCurrentContext()Lat/stefl/opendocument/java/translator/context/TranslationContext;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 23
    :cond_0
    invoke-virtual {v0}, Lat/stefl/opendocument/java/translator/context/TranslationContext;->isOutputTruncated()Z

    move-result v0

    return v0
.end method

.method public abstract translate(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/settings/TranslationSettings;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
