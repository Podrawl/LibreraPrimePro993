.class public Lorg/zwobble/mammoth/internal/docx/RelationshipsXml;
.super Ljava/lang/Object;
.source "RelationshipsXml.java"


# direct methods
.method public static synthetic $r8$lambda$ItKF7pWSUcMDaGseQLnx-_htldU(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/Relationship;
    .locals 0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/RelationshipsXml;->readRelationship(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/Relationship;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static readRelationship(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/Relationship;
    .locals 3

    .line 16
    const-string v0, "Id"

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 17
    const-string v1, "Target"

    invoke-virtual {p0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 18
    const-string v2, "Type"

    invoke-virtual {p0, v2}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 19
    new-instance v2, Lorg/zwobble/mammoth/internal/docx/Relationship;

    invoke-direct {v2, v0, v1, p0}, Lorg/zwobble/mammoth/internal/docx/Relationship;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v2
.end method

.method public static readRelationshipsXmlElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/Relationships;
    .locals 2

    .line 9
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Relationships;

    const-string v1, "relationships:Relationship"

    .line 10
    invoke-virtual {p0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildren(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementList;

    move-result-object p0

    new-instance v1, Lorg/zwobble/mammoth/internal/docx/RelationshipsXml$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/zwobble/mammoth/internal/docx/RelationshipsXml$$ExternalSyntheticLambda0;-><init>()V

    .line 9
    invoke-static {p0, v1}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/docx/Relationships;-><init>(Ljava/util/List;)V

    return-object v0
.end method
