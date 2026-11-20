.class public abstract Lat/stefl/opendocument/java/translator/context/TranslationContext;
.super Ljava/lang/Object;
.source "TranslationContext.java"


# instance fields
.field private counter:Lat/stefl/commons/io/CountingInputStream;

.field private outputTruncated:Z

.field private size:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getDocument()Lat/stefl/opendocument/java/odf/OpenDocument;
.end method

.method public getDocumentFile()Lat/stefl/opendocument/java/odf/OpenDocumentFile;
    .locals 1

    .line 24
    invoke-virtual {p0}, Lat/stefl/opendocument/java/translator/context/TranslationContext;->getDocument()Lat/stefl/opendocument/java/odf/OpenDocument;

    move-result-object v0

    invoke-virtual {v0}, Lat/stefl/opendocument/java/odf/OpenDocument;->getDocumentFile()Lat/stefl/opendocument/java/odf/OpenDocumentFile;

    move-result-object v0

    return-object v0
.end method

.method public getProgress()D
    .locals 4

    .line 17
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/context/TranslationContext;->counter:Lat/stefl/commons/io/CountingInputStream;

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 18
    :cond_0
    invoke-virtual {v0}, Lat/stefl/commons/io/CountingInputStream;->count()J

    move-result-wide v0

    long-to-double v0, v0

    iget-wide v2, p0, Lat/stefl/opendocument/java/translator/context/TranslationContext;->size:J

    long-to-double v2, v2

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public abstract getSettings()Lat/stefl/opendocument/java/translator/settings/TranslationSettings;
.end method

.method public abstract getStyle()Lat/stefl/opendocument/java/translator/style/DocumentStyle;
.end method

.method public isOutputTruncated()Z
    .locals 1

    .line 32
    iget-boolean v0, p0, Lat/stefl/opendocument/java/translator/context/TranslationContext;->outputTruncated:Z

    return v0
.end method

.method public setCounter(Lat/stefl/commons/io/CountingInputStream;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lat/stefl/opendocument/java/translator/context/TranslationContext;->counter:Lat/stefl/commons/io/CountingInputStream;

    return-void
.end method

.method public setDocument(Lat/stefl/opendocument/java/odf/OpenDocument;)V
    .locals 2

    .line 40
    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/OpenDocument;->getContentSize()J

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/opendocument/java/translator/context/TranslationContext;->size:J

    return-void
.end method

.method public setOutputTruncated()V
    .locals 1

    const/4 v0, 0x1

    .line 48
    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/context/TranslationContext;->setOutputTruncated(Z)V

    return-void
.end method

.method public setOutputTruncated(Z)V
    .locals 0

    .line 52
    iput-boolean p1, p0, Lat/stefl/opendocument/java/translator/context/TranslationContext;->outputTruncated:Z

    return-void
.end method

.method public abstract setSettings(Lat/stefl/opendocument/java/translator/settings/TranslationSettings;)V
.end method

.method public abstract setStyle(Lat/stefl/opendocument/java/translator/style/DocumentStyle;)V
.end method
