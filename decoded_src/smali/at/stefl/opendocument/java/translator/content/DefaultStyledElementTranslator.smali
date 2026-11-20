.class public abstract Lat/stefl/opendocument/java/translator/content/DefaultStyledElementTranslator;
.super Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator;
.source "DefaultStyledElementTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Lat/stefl/opendocument/java/translator/context/TranslationContext;",
        ">",
        "Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator<",
        "TC;>;"
    }
.end annotation


# direct methods
.method public varargs constructor <init>(Ljava/lang/String;[Lat/stefl/opendocument/java/translator/content/StyleAttribute;)V
    .locals 3

    .line 10
    invoke-direct {p0, p1}, Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator;-><init>(Ljava/lang/String;)V

    .line 12
    array-length p1, p2

    if-nez p1, :cond_0

    invoke-static {}, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->values()[Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    move-result-object p2

    .line 14
    :cond_0
    array-length p1, p2

    new-array v0, p1, [Ljava/lang/String;

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_1

    .line 16
    aget-object v2, p2, v1

    invoke-virtual {v2}, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->getName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 18
    :cond_1
    invoke-virtual {p0}, Lat/stefl/opendocument/java/translator/content/DefaultStyledElementTranslator;->createStyleAttributeTranslator()Lat/stefl/opendocument/java/translator/content/StyleAttributeTranslator;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultStyledElementTranslator;->addComplexAttributeTranslator(Lat/stefl/commons/lwxml/translator/LWXMLComplexAttributeTranslator;[Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected createStyleAttributeTranslator()Lat/stefl/opendocument/java/translator/content/StyleAttributeTranslator;
    .locals 1

    .line 22
    new-instance v0, Lat/stefl/opendocument/java/translator/content/StyleAttributeTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/StyleAttributeTranslator;-><init>()V

    return-object v0
.end method
