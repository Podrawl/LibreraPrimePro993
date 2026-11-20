.class public Lat/stefl/opendocument/java/translator/style/property/UnderlinePropertyTranslator;
.super Ljava/lang/Object;
.source "UnderlinePropertyTranslator.java"

# interfaces
.implements Lat/stefl/opendocument/java/translator/style/property/PropertyTranslator;


# static fields
.field private static final NONE:Lat/stefl/opendocument/java/css/StyleProperty;

.field private static final STYLE_NAME:Ljava/lang/String; = "text-decoration"

.field private static final STYLE_VALUE_NONE:Ljava/lang/String; = "none"

.field private static final STYLE_VALUE_UNDERLINE:Ljava/lang/String; = "underline"

.field private static final UNDERLINE:Lat/stefl/opendocument/java/css/StyleProperty;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 11
    new-instance v0, Lat/stefl/opendocument/java/css/StyleProperty;

    const-string v1, "none"

    const-string v2, "text-decoration"

    invoke-direct {v0, v2, v1}, Lat/stefl/opendocument/java/css/StyleProperty;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lat/stefl/opendocument/java/translator/style/property/UnderlinePropertyTranslator;->NONE:Lat/stefl/opendocument/java/css/StyleProperty;

    .line 13
    new-instance v0, Lat/stefl/opendocument/java/css/StyleProperty;

    const-string v1, "underline"

    invoke-direct {v0, v2, v1}, Lat/stefl/opendocument/java/css/StyleProperty;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lat/stefl/opendocument/java/translator/style/property/UnderlinePropertyTranslator;->UNDERLINE:Lat/stefl/opendocument/java/css/StyleProperty;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public translate(Ljava/lang/String;Ljava/lang/String;)Lat/stefl/opendocument/java/css/StyleProperty;
    .locals 0

    .line 18
    const-string p1, "none"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lat/stefl/opendocument/java/translator/style/property/UnderlinePropertyTranslator;->NONE:Lat/stefl/opendocument/java/css/StyleProperty;

    return-object p1

    .line 19
    :cond_0
    sget-object p1, Lat/stefl/opendocument/java/translator/style/property/UnderlinePropertyTranslator;->UNDERLINE:Lat/stefl/opendocument/java/css/StyleProperty;

    return-object p1
.end method
