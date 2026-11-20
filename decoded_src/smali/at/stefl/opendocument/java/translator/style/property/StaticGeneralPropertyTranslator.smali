.class public Lat/stefl/opendocument/java/translator/style/property/StaticGeneralPropertyTranslator;
.super Ljava/lang/Object;
.source "StaticGeneralPropertyTranslator.java"

# interfaces
.implements Lat/stefl/opendocument/java/translator/style/property/PropertyTranslator;


# instance fields
.field private final propertyName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Lat/stefl/opendocument/java/translator/style/property/StaticGeneralPropertyTranslator;->propertyName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public translate(Ljava/lang/String;Ljava/lang/String;)Lat/stefl/opendocument/java/css/StyleProperty;
    .locals 1

    .line 15
    new-instance p1, Lat/stefl/opendocument/java/css/StyleProperty;

    iget-object v0, p0, Lat/stefl/opendocument/java/translator/style/property/StaticGeneralPropertyTranslator;->propertyName:Ljava/lang/String;

    invoke-direct {p1, v0, p2}, Lat/stefl/opendocument/java/css/StyleProperty;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method
