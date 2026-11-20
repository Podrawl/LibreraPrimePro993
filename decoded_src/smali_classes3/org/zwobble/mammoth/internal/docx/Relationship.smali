.class public Lorg/zwobble/mammoth/internal/docx/Relationship;
.super Ljava/lang/Object;
.source "Relationship.java"


# instance fields
.field private final relationshipId:Ljava/lang/String;

.field private final target:Ljava/lang/String;

.field private final type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/Relationship;->relationshipId:Ljava/lang/String;

    .line 10
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/Relationship;->target:Ljava/lang/String;

    .line 11
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/docx/Relationship;->type:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getRelationshipId()Ljava/lang/String;
    .locals 1

    .line 15
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/Relationship;->relationshipId:Ljava/lang/String;

    return-object v0
.end method

.method public getTarget()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/Relationship;->target:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/Relationship;->type:Ljava/lang/String;

    return-object v0
.end method
