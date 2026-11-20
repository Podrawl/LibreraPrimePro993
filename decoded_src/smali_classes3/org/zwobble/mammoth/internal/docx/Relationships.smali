.class public Lorg/zwobble/mammoth/internal/docx/Relationships;
.super Ljava/lang/Object;
.source "Relationships.java"


# static fields
.field public static final EMPTY:Lorg/zwobble/mammoth/internal/docx/Relationships;


# instance fields
.field private final targetsByRelationshipId:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final targetsByType:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 10
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Relationships;

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/docx/Relationships;-><init>(Ljava/util/List;)V

    sput-object v0, Lorg/zwobble/mammoth/internal/docx/Relationships;->EMPTY:Lorg/zwobble/mammoth/internal/docx/Relationships;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/docx/Relationship;",
            ">;)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Relationships$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/Relationships$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/util/Maps;->toMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/docx/Relationships;->targetsByRelationshipId:Ljava/util/Map;

    .line 20
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Relationships$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/Relationships$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/util/Maps;->toMultiMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/Relationships;->targetsByType:Ljava/util/Map;

    return-void
.end method

.method static synthetic lambda$findTargetByRelationshipId$2(Ljava/lang/String;)Ljava/lang/RuntimeException;
    .locals 3

    .line 28
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Could not find relationship \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\'"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic lambda$new$0(Lorg/zwobble/mammoth/internal/docx/Relationship;)Ljava/util/Map$Entry;
    .locals 1

    .line 17
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/docx/Relationship;->getRelationshipId()Ljava/lang/String;

    move-result-object v0

    .line 18
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/docx/Relationship;->getTarget()Ljava/lang/String;

    move-result-object p0

    .line 16
    invoke-static {v0, p0}, Lorg/zwobble/mammoth/internal/util/Maps;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$new$1(Lorg/zwobble/mammoth/internal/docx/Relationship;)Ljava/util/Map$Entry;
    .locals 1

    .line 21
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/docx/Relationship;->getType()Ljava/lang/String;

    move-result-object v0

    .line 22
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/docx/Relationship;->getTarget()Ljava/lang/String;

    move-result-object p0

    .line 20
    invoke-static {v0, p0}, Lorg/zwobble/mammoth/internal/util/Maps;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public findTargetByRelationshipId(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 27
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/Relationships;->targetsByRelationshipId:Ljava/util/Map;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/docx/Relationships$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lorg/zwobble/mammoth/internal/docx/Relationships$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    .line 28
    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElseThrow(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public findTargetsByType(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/Relationships;->targetsByType:Ljava/util/Map;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method
