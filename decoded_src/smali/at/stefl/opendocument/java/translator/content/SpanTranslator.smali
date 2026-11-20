.class public Lat/stefl/opendocument/java/translator/content/SpanTranslator;
.super Lat/stefl/opendocument/java/translator/content/DefaultStyledContentElementTranslator;
.source "SpanTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/content/DefaultStyledContentElementTranslator<",
        "Lat/stefl/opendocument/java/translator/context/TranslationContext;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    .line 9
    new-array v0, v0, [Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    const-string v1, "span"

    invoke-direct {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultStyledContentElementTranslator;-><init>(Ljava/lang/String;[Lat/stefl/opendocument/java/translator/content/StyleAttribute;)V

    return-void
.end method
