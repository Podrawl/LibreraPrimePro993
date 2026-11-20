.class public Lorg/zwobble/mammoth/internal/docx/Numbering;
.super Ljava/lang/Object;
.source "Numbering.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;,
        Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;,
        Lorg/zwobble/mammoth/internal/docx/Numbering$Num;
    }
.end annotation


# static fields
.field public static final EMPTY:Lorg/zwobble/mammoth/internal/docx/Numbering;


# instance fields
.field private final abstractNums:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;",
            ">;"
        }
    .end annotation
.end field

.field private final levelsByParagraphStyleId:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;",
            ">;"
        }
    .end annotation
.end field

.field private final nums:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/docx/Numbering$Num;",
            ">;"
        }
    .end annotation
.end field

.field private final styles:Lorg/zwobble/mammoth/internal/docx/Styles;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 56
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Numbering;

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Maps;->map()Ljava/util/Map;

    move-result-object v1

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Maps;->map()Ljava/util/Map;

    move-result-object v2

    sget-object v3, Lorg/zwobble/mammoth/internal/docx/Styles;->EMPTY:Lorg/zwobble/mammoth/internal/docx/Styles;

    invoke-direct {v0, v1, v2, v3}, Lorg/zwobble/mammoth/internal/docx/Numbering;-><init>(Ljava/util/Map;Ljava/util/Map;Lorg/zwobble/mammoth/internal/docx/Styles;)V

    sput-object v0, Lorg/zwobble/mammoth/internal/docx/Numbering;->EMPTY:Lorg/zwobble/mammoth/internal/docx/Numbering;

    return-void
.end method

.method public constructor <init>(Ljava/util/Map;Ljava/util/Map;Lorg/zwobble/mammoth/internal/docx/Styles;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/docx/Numbering$Num;",
            ">;",
            "Lorg/zwobble/mammoth/internal/docx/Styles;",
            ")V"
        }
    .end annotation

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/Numbering;->abstractNums:Ljava/util/Map;

    .line 69
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda0;-><init>()V

    .line 70
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda3;-><init>()V

    .line 71
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda4;-><init>()V

    new-instance v1, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda5;-><init>()V

    .line 72
    invoke-static {v0, v1}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/Numbering;->levelsByParagraphStyleId:Ljava/util/Map;

    .line 73
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/Numbering;->nums:Ljava/util/Map;

    .line 74
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/docx/Numbering;->styles:Lorg/zwobble/mammoth/internal/docx/Styles;

    return-void
.end method

.method static synthetic lambda$findLevel$4(Lorg/zwobble/mammoth/internal/docx/Numbering$Num;)Ljava/util/Optional;
    .locals 0

    .line 79
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/Numbering$Num;->access$200(Lorg/zwobble/mammoth/internal/docx/Numbering$Num;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$findLevel$7(Lorg/zwobble/mammoth/internal/documents/NumberingStyle;)Ljava/util/Optional;
    .locals 0

    .line 85
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/documents/NumberingStyle;->getNumId()Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$findLevel$9(Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;)Lorg/zwobble/mammoth/internal/documents/NumberingLevel;
    .locals 0

    .line 88
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;->toNumberingLevel()Lorg/zwobble/mammoth/internal/documents/NumberingLevel;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$findLevelByParagraphStyleId$11(Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;)Lorg/zwobble/mammoth/internal/documents/NumberingLevel;
    .locals 0

    .line 94
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;->toNumberingLevel()Lorg/zwobble/mammoth/internal/documents/NumberingLevel;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$new$0(Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;)Ljava/util/stream/Stream;
    .locals 0

    .line 70
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;->access$100(Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$new$1(Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;)Z
    .locals 0

    .line 71
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;->access$300(Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;)Ljava/util/Optional;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Optional;->isPresent()Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$new$2(Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;)Ljava/lang/String;
    .locals 0

    .line 72
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;->access$300(Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;)Ljava/util/Optional;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method static synthetic lambda$new$3(Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;)Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;
    .locals 0

    return-object p0
.end method


# virtual methods
.method public findLevel(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/NumberingLevel;",
            ">;"
        }
    .end annotation

    .line 78
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/Numbering;->nums:Ljava/util/Map;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda11;-><init>()V

    .line 79
    invoke-virtual {p1, v0}, Ljava/util/Optional;->flatMap(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda1;-><init>(Lorg/zwobble/mammoth/internal/docx/Numbering;)V

    .line 80
    invoke-virtual {p1, v0}, Ljava/util/Optional;->flatMap(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p2}, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda2;-><init>(Lorg/zwobble/mammoth/internal/docx/Numbering;Ljava/lang/String;)V

    .line 81
    invoke-virtual {p1, v0}, Ljava/util/Optional;->flatMap(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method public findLevelByParagraphStyleId(Ljava/lang/String;)Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/NumberingLevel;",
            ">;"
        }
    .end annotation

    .line 94
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/Numbering;->levelsByParagraphStyleId:Ljava/util/Map;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda6;-><init>()V

    invoke-virtual {p1, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$findLevel$10$org-zwobble-mammoth-internal-docx-Numbering(Ljava/lang/String;Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;)Ljava/util/Optional;
    .locals 1

    .line 82
    invoke-static {p2}, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;->access$000(Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;)Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 83
    invoke-static {p2}, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;->access$000(Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;)Ljava/util/Optional;

    move-result-object p2

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda7;-><init>(Lorg/zwobble/mammoth/internal/docx/Numbering;)V

    .line 84
    invoke-virtual {p2, v0}, Ljava/util/Optional;->flatMap(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p2

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda8;-><init>()V

    .line 85
    invoke-virtual {p2, v0}, Ljava/util/Optional;->flatMap(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p2

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1}, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda9;-><init>(Lorg/zwobble/mammoth/internal/docx/Numbering;Ljava/lang/String;)V

    .line 86
    invoke-virtual {p2, v0}, Ljava/util/Optional;->flatMap(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    return-object p1

    .line 88
    :cond_0
    invoke-static {p2}, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;->access$100(Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;)Ljava/util/Map;

    move-result-object p2

    invoke-static {p2, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    new-instance p2, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda10;

    invoke-direct {p2}, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda10;-><init>()V

    invoke-virtual {p1, p2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$findLevel$5$org-zwobble-mammoth-internal-docx-Numbering(Ljava/lang/String;)Ljava/util/Optional;
    .locals 1

    .line 80
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/Numbering;->abstractNums:Ljava/util/Map;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$findLevel$6$org-zwobble-mammoth-internal-docx-Numbering(Ljava/lang/String;)Ljava/util/Optional;
    .locals 1

    .line 84
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/Numbering;->styles:Lorg/zwobble/mammoth/internal/docx/Styles;

    invoke-virtual {v0, p1}, Lorg/zwobble/mammoth/internal/docx/Styles;->findNumberingStyleById(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$findLevel$8$org-zwobble-mammoth-internal-docx-Numbering(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Optional;
    .locals 0

    .line 86
    invoke-virtual {p0, p2, p1}, Lorg/zwobble/mammoth/internal/docx/Numbering;->findLevel(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method
