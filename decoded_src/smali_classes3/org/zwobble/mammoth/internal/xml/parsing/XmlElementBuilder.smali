.class Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;
.super Ljava/lang/Object;
.source "XmlElementBuilder.java"


# instance fields
.field private final attributes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/xml/XmlNode;",
            ">;"
        }
    .end annotation
.end field

.field private final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;->name:Ljava/lang/String;

    .line 17
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;->attributes:Ljava/util/Map;

    .line 18
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;->children:Ljava/util/List;

    return-void
.end method


# virtual methods
.method addChild(Lorg/zwobble/mammoth/internal/xml/XmlNode;)V
    .locals 1

    .line 26
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;->children:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method build()Lorg/zwobble/mammoth/internal/xml/XmlElement;
    .locals 4

    .line 22
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/XmlElement;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;->name:Ljava/lang/String;

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;->attributes:Ljava/util/Map;

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;->children:Ljava/util/List;

    invoke-direct {v0, v1, v2, v3}, Lorg/zwobble/mammoth/internal/xml/XmlElement;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V

    return-object v0
.end method
