.class public Lat/stefl/opendocument/java/translator/style/property/VerticalAlignPropertyTranslator;
.super Ljava/lang/Object;
.source "VerticalAlignPropertyTranslator.java"

# interfaces
.implements Lat/stefl/opendocument/java/translator/style/property/PropertyTranslator;


# static fields
.field private static final STYLE_NAME:Ljava/lang/String; = "vertical-align"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public translate(Ljava/lang/String;Ljava/lang/String;)Lat/stefl/opendocument/java/css/StyleProperty;
    .locals 1

    const/16 p1, 0x20

    .line 11
    invoke-virtual {p2, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x0

    .line 12
    invoke-virtual {p2, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 13
    :cond_0
    new-instance p1, Lat/stefl/opendocument/java/css/StyleProperty;

    const-string v0, "vertical-align"

    invoke-direct {p1, v0, p2}, Lat/stefl/opendocument/java/css/StyleProperty;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method
