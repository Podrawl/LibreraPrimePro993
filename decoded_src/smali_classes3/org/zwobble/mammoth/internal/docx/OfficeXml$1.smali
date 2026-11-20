.class Lorg/zwobble/mammoth/internal/docx/OfficeXml$1;
.super Ljava/lang/Object;
.source "OfficeXml.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/xml/XmlNodeVisitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zwobble/mammoth/internal/docx/OfficeXml;->collapseAlternateContent(Lorg/zwobble/mammoth/internal/xml/XmlNode;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/zwobble/mammoth/internal/xml/XmlNodeVisitor<",
        "Ljava/util/List<",
        "Lorg/zwobble/mammoth/internal/xml/XmlNode;",
        ">;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$visit$0(Lorg/zwobble/mammoth/internal/xml/XmlNode;)Ljava/lang/Iterable;
    .locals 0

    .line 41
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/OfficeXml;->access$000(Lorg/zwobble/mammoth/internal/xml/XmlNode;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/lang/Object;
    .locals 0

    .line 32
    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/docx/OfficeXml$1;->visit(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/xml/XmlTextNode;)Ljava/lang/Object;
    .locals 0

    .line 32
    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/docx/OfficeXml$1;->visit(Lorg/zwobble/mammoth/internal/xml/XmlTextNode;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/xml/XmlNode;",
            ">;"
        }
    .end annotation

    .line 35
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mc:AlternateContent"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 36
    const-string v0, "mc:Fallback"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object p1

    invoke-interface {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getChildren()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 38
    :cond_0
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/XmlElement;

    .line 39
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getName()Ljava/lang/String;

    move-result-object v1

    .line 40
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributes()Ljava/util/Map;

    move-result-object v2

    .line 41
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getChildren()Ljava/util/List;

    move-result-object p1

    new-instance v3, Lorg/zwobble/mammoth/internal/docx/OfficeXml$1$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lorg/zwobble/mammoth/internal/docx/OfficeXml$1$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1, v3}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerFlatMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, v1, v2, p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V

    .line 42
    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/xml/XmlTextNode;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlTextNode;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/xml/XmlNode;",
            ">;"
        }
    .end annotation

    .line 48
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
