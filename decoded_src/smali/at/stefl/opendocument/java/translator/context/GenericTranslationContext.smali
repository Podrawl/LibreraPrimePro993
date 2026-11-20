.class public abstract Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;
.super Lat/stefl/opendocument/java/translator/context/TranslationContext;
.source "GenericTranslationContext.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<D:",
        "Lat/stefl/opendocument/java/odf/OpenDocument;",
        "S:",
        "Lat/stefl/opendocument/java/translator/style/DocumentStyle;",
        ">",
        "Lat/stefl/opendocument/java/translator/context/TranslationContext;"
    }
.end annotation


# instance fields
.field private document:Lat/stefl/opendocument/java/odf/OpenDocument;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TD;"
        }
    .end annotation
.end field

.field private final documentClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TD;>;"
        }
    .end annotation
.end field

.field private settings:Lat/stefl/opendocument/java/translator/settings/TranslationSettings;

.field private style:Lat/stefl/opendocument/java/translator/style/DocumentStyle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TS;"
        }
    .end annotation
.end field

.field private final styleClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TS;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Class;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TD;>;",
            "Ljava/lang/Class<",
            "TS;>;)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/context/TranslationContext;-><init>()V

    .line 18
    iput-object p1, p0, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;->documentClass:Ljava/lang/Class;

    .line 19
    iput-object p2, p0, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;->styleClass:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public getDocument()Lat/stefl/opendocument/java/odf/OpenDocument;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TD;"
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;->document:Lat/stefl/opendocument/java/odf/OpenDocument;

    return-object v0
.end method

.method public getSettings()Lat/stefl/opendocument/java/translator/settings/TranslationSettings;
    .locals 1

    .line 34
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;->settings:Lat/stefl/opendocument/java/translator/settings/TranslationSettings;

    return-object v0
.end method

.method public getStyle()Lat/stefl/opendocument/java/translator/style/DocumentStyle;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TS;"
        }
    .end annotation

    .line 29
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;->style:Lat/stefl/opendocument/java/translator/style/DocumentStyle;

    return-object v0
.end method

.method public setDocument(Lat/stefl/opendocument/java/odf/OpenDocument;)V
    .locals 2

    .line 40
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;->documentClass:Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 42
    iput-object p1, p0, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;->document:Lat/stefl/opendocument/java/odf/OpenDocument;

    .line 43
    invoke-super {p0, p1}, Lat/stefl/opendocument/java/translator/context/TranslationContext;->setDocument(Lat/stefl/opendocument/java/odf/OpenDocument;)V

    return-void

    .line 41
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public setSettings(Lat/stefl/opendocument/java/translator/settings/TranslationSettings;)V
    .locals 1

    .line 56
    new-instance v0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;

    invoke-direct {v0, p1}, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;-><init>(Lat/stefl/opendocument/java/translator/settings/TranslationSettings;)V

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;->settings:Lat/stefl/opendocument/java/translator/settings/TranslationSettings;

    return-void
.end method

.method public setStyle(Lat/stefl/opendocument/java/translator/style/DocumentStyle;)V
    .locals 2

    .line 49
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;->styleClass:Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 51
    iput-object p1, p0, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;->style:Lat/stefl/opendocument/java/translator/style/DocumentStyle;

    return-void

    .line 50
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method
