.class public Lorg/zwobble/mammoth/internal/xml/NullXmlElement;
.super Ljava/lang/Object;
.source "NullXmlElement.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/xml/XmlElementLike;


# static fields
.field public static final INSTANCE:Lorg/zwobble/mammoth/internal/xml/XmlElementLike;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 9
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/NullXmlElement;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/xml/NullXmlElement;-><init>()V

    sput-object v0, Lorg/zwobble/mammoth/internal/xml/NullXmlElement;->INSTANCE:Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public findChild(Ljava/lang/String;)Ljava/util/Optional;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ">;"
        }
    .end annotation

    .line 21
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method public findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;
    .locals 0

    return-object p0
.end method

.method public getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 31
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method public getChildren()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/xml/XmlNode;",
            ">;"
        }
    .end annotation

    .line 36
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public hasChild(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
