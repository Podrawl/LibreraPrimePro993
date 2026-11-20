.class public Lat/stefl/opendocument/java/translator/style/GeneralStyleElementTranslator;
.super Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;
.source "GeneralStyleElementTranslator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lat/stefl/opendocument/java/translator/style/GeneralStyleElementTranslator$MyEm;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 32
    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;-><init>()V

    .line 43
    const-string v0, "style:font-name"

    const-string v1, "font-family"

    invoke-virtual {p0, v0, v1}, Lat/stefl/opendocument/java/translator/style/GeneralStyleElementTranslator;->addPropertyTranslator(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    const-string v0, "fo:font-weight"

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/style/GeneralStyleElementTranslator;->addPropertyTranslator(Ljava/lang/String;)V

    .line 45
    const-string v0, "fo:font-style"

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/style/GeneralStyleElementTranslator;->addPropertyTranslator(Ljava/lang/String;)V

    .line 48
    const-string v0, "fo:color"

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/style/GeneralStyleElementTranslator;->addPropertyTranslator(Ljava/lang/String;)V

    return-void
.end method
