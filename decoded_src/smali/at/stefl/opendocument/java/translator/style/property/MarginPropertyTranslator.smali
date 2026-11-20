.class public Lat/stefl/opendocument/java/translator/style/property/MarginPropertyTranslator;
.super Ljava/lang/Object;
.source "MarginPropertyTranslator.java"

# interfaces
.implements Lat/stefl/opendocument/java/translator/style/property/PropertyTranslator;


# static fields
.field private static final HUNDRED_PERCENT:Ljava/lang/String; = "100%"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public translate(Ljava/lang/String;Ljava/lang/String;)Lat/stefl/opendocument/java/css/StyleProperty;
    .locals 2

    .line 12
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "100%"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 13
    :cond_0
    new-instance v0, Lat/stefl/opendocument/java/css/StyleProperty;

    invoke-direct {v0, p1, p2}, Lat/stefl/opendocument/java/css/StyleProperty;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
