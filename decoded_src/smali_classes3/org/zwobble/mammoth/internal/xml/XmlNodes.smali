.class public Lorg/zwobble/mammoth/internal/xml/XmlNodes;
.super Ljava/lang/Object;
.source "XmlNodes.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static element(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElement;
    .locals 1

    .line 11
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlNodes;->element(Ljava/lang/String;Ljava/util/List;)Lorg/zwobble/mammoth/internal/xml/XmlElement;

    move-result-object p0

    return-object p0
.end method

.method public static element(Ljava/lang/String;Ljava/util/List;)Lorg/zwobble/mammoth/internal/xml/XmlElement;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/xml/XmlNode;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;"
        }
    .end annotation

    .line 19
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Maps;->map()Ljava/util/Map;

    move-result-object v0

    invoke-static {p0, v0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlNodes;->element(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/xml/XmlElement;

    move-result-object p0

    return-object p0
.end method

.method public static element(Ljava/lang/String;Ljava/util/Map;)Lorg/zwobble/mammoth/internal/xml/XmlElement;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;"
        }
    .end annotation

    .line 15
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlNodes;->element(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/xml/XmlElement;

    move-result-object p0

    return-object p0
.end method

.method public static element(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/xml/XmlElement;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/xml/XmlNode;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;"
        }
    .end annotation

    .line 23
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/XmlElement;

    invoke-direct {v0, p0, p1, p2}, Lorg/zwobble/mammoth/internal/xml/XmlElement;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V

    return-object v0
.end method

.method public static text(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlTextNode;
    .locals 1

    .line 27
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/XmlTextNode;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/xml/XmlTextNode;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
