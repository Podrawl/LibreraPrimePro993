.class public abstract Lat/stefl/opendocument/java/translator/style/DefaultStyleTranslator;
.super Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;
.source "DefaultStyleTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lat/stefl/opendocument/java/translator/style/DocumentStyle;",
        ">",
        "Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator<",
        "TT;>;"
    }
.end annotation


# static fields
.field private static final DEFAULT_STYLE_ELEMENT_NAME:Ljava/lang/String; = "style:default-style"

.field private static final GENERAL_STYLE_ELEMENT_NAME:Ljava/lang/String; = "style:style"

.field private static final PAGE_LAYOUT_ELEMENT_NAME:Ljava/lang/String; = "style:page-layout"


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 10
    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;-><init>()V

    .line 11
    new-instance v0, Lat/stefl/opendocument/java/translator/style/GeneralStyleElementTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/style/GeneralStyleElementTranslator;-><init>()V

    .line 13
    const-string v1, "style:default-style"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/style/DefaultStyleTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/opendocument/java/translator/style/StyleElementTranslator;)V

    .line 15
    const-string v1, "style:style"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/style/DefaultStyleTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/opendocument/java/translator/style/StyleElementTranslator;)V

    .line 17
    const-string v1, "style:page-layout"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/style/DefaultStyleTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/opendocument/java/translator/style/StyleElementTranslator;)V

    return-void
.end method
