.class Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;
.super Ljava/lang/Object;
.source "StatefulBodyXmlReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$HyperlinkComplexField;,
        Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField;,
        Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;
    }
.end annotation


# static fields
.field private static final IMAGE_TYPES_SUPPORTED_BY_BROWSERS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final complexFieldStack:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField;",
            ">;"
        }
    .end annotation
.end field

.field private final contentTypes:Lorg/zwobble/mammoth/internal/docx/ContentTypes;

.field private final currentInstrText:Ljava/lang/StringBuilder;

.field private final file:Lorg/zwobble/mammoth/internal/archives/Archive;

.field private final fileReader:Lorg/zwobble/mammoth/internal/docx/FileReader;

.field private final numbering:Lorg/zwobble/mammoth/internal/docx/Numbering;

.field private final relationships:Lorg/zwobble/mammoth/internal/docx/Relationships;

.field private final styles:Lorg/zwobble/mammoth/internal/docx/Styles;


# direct methods
.method public static synthetic $r8$lambda$gaw6tOpSlD1BQIF_buZjLajvWwY(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;Ljava/util/List;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 0

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->calculateRowspans(Ljava/util/List;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jsO3Te_kvmFiXtuTBfaZD5H5OKc(Ljava/lang/String;)I
    .locals 0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x5

    .line 28
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "image/png"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "image/gif"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "image/jpeg"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "image/svg+xml"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "image/tiff"

    aput-object v2, v0, v1

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/Sets;->set([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->IMAGE_TYPES_SUPPORTED_BY_BROWSERS:Ljava/util/Set;

    return-void
.end method

.method constructor <init>(Lorg/zwobble/mammoth/internal/docx/Styles;Lorg/zwobble/mammoth/internal/docx/Numbering;Lorg/zwobble/mammoth/internal/docx/Relationships;Lorg/zwobble/mammoth/internal/docx/ContentTypes;Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/FileReader;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->styles:Lorg/zwobble/mammoth/internal/docx/Styles;

    .line 66
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->numbering:Lorg/zwobble/mammoth/internal/docx/Numbering;

    .line 67
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->relationships:Lorg/zwobble/mammoth/internal/docx/Relationships;

    .line 68
    iput-object p4, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->contentTypes:Lorg/zwobble/mammoth/internal/docx/ContentTypes;

    .line 69
    iput-object p5, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->file:Lorg/zwobble/mammoth/internal/archives/Archive;

    .line 70
    iput-object p6, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->fileReader:Lorg/zwobble/mammoth/internal/docx/FileReader;

    .line 71
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->currentInstrText:Ljava/lang/StringBuilder;

    .line 72
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Queues;->stack()Ljava/util/Queue;

    move-result-object p1

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->complexFieldStack:Ljava/util/Queue;

    return-void
.end method

.method private calculateRowspans(Ljava/util/List;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/docx/ReadResult;"
        }
    .end annotation

    .line 428
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->checkTableRows(Ljava/util/List;)Ljava/util/Optional;

    move-result-object v0

    .line 429
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 430
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->withWarning(Ljava/util/List;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 433
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 434
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 436
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    .line 437
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_3

    .line 438
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/zwobble/mammoth/internal/documents/TableRow;

    move v6, v3

    move v7, v6

    .line 440
    :goto_1
    invoke-virtual {v5}, Lorg/zwobble/mammoth/internal/documents/TableRow;->getChildren()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v6, v8, :cond_2

    .line 441
    invoke-virtual {v5}, Lorg/zwobble/mammoth/internal/documents/TableRow;->getChildren()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;

    .line 442
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v2, v9}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v9

    .line 443
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v10, v11}, Lorg/zwobble/mammoth/internal/util/Maps;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v10

    .line 444
    invoke-static {v8}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;->access$100(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;)Z

    move-result v11

    const/4 v12, 0x1

    if-eqz v11, :cond_1

    invoke-virtual {v9}, Ljava/util/Optional;->isPresent()Z

    move-result v11

    if-eqz v11, :cond_1

    .line 445
    invoke-virtual {v9}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    invoke-virtual {v9}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    invoke-static {v0, v9}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    add-int/2addr v9, v12

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v0, v11, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 446
    invoke-interface {v1, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 448
    :cond_1
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v2, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 449
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v0, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 451
    :goto_2
    invoke-static {v8}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;->access$200(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;)I

    move-result v8

    add-int/2addr v7, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 455
    :cond_3
    new-instance v2, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda25;

    invoke-direct {v2, v1, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda25;-><init>(Ljava/util/Set;Ljava/util/Map;)V

    invoke-static {p1, v2}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerMapWithIndex(Ljava/lang/Iterable;Ljava/util/function/BiFunction;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->success(Ljava/util/List;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method private checkTableRows(Ljava/util/List;)Ljava/util/Optional;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;)",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 476
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zwobble/mammoth/internal/documents/DocumentElement;

    .line 477
    const-class v1, Lorg/zwobble/mammoth/internal/documents/TableRow;

    invoke-static {v1, v0}, Lorg/zwobble/mammoth/internal/util/Casts;->tryCast(Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    .line 478
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-nez v1, :cond_1

    .line 479
    const-string p1, "unexpected non-row element in table, cell merging may be incorrect"

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1

    .line 481
    :cond_1
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zwobble/mammoth/internal/documents/TableRow;

    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/documents/TableRow;->getChildren()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zwobble/mammoth/internal/documents/DocumentElement;

    .line 482
    instance-of v1, v1, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;

    if-nez v1, :cond_2

    .line 483
    const-string p1, "unexpected non-cell element in table row, cell merging may be incorrect"

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1

    .line 488
    :cond_3
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method private currentHyperlinkComplexField()Ljava/util/Optional;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$HyperlinkComplexField;",
            ">;"
        }
    .end annotation

    .line 197
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->complexFieldStack:Ljava/util/Queue;

    const-class v1, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$HyperlinkComplexField;

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Iterables;->lazyFilter(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/lang/Iterable;

    move-result-object v0

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/Iterables;->tryGetLast(Ljava/lang/Iterable;)Ljava/util/Optional;

    move-result-object v0

    return-object v0
.end method

.method private findStyleById(Ljava/lang/String;Ljava/lang/String;Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;>;)",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;>;"
        }
    .end annotation

    .line 326
    invoke-interface {p3, p2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Optional;

    .line 327
    invoke-virtual {p3}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 328
    invoke-static {p3}, Lorg/zwobble/mammoth/internal/results/InternalResult;->success(Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1

    .line 330
    :cond_0
    new-instance p3, Lorg/zwobble/mammoth/internal/results/InternalResult;

    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Style;

    .line 331
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v1

    invoke-direct {v0, p2, v1}, Lorg/zwobble/mammoth/internal/documents/Style;-><init>(Ljava/lang/String;Ljava/util/Optional;)V

    invoke-static {v0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " style with ID "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " was referenced but not defined in the document"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 332
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p3, v0, p1}, Lorg/zwobble/mammoth/internal/results/InternalResult;-><init>(Ljava/lang/Object;Ljava/lang/Iterable;)V

    return-object p3
.end method

.method private isAllCaps(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Z
    .locals 1

    .line 220
    const-string v0, "w:caps"

    invoke-direct {p0, p1, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readBooleanElement(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private isBold(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Z
    .locals 1

    .line 201
    const-string v0, "w:b"

    invoke-direct {p0, p1, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readBooleanElement(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private isItalic(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Z
    .locals 1

    .line 205
    const-string v0, "w:i"

    invoke-direct {p0, p1, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readBooleanElement(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private isSmallCaps(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Z
    .locals 1

    .line 224
    const-string v0, "w:smallCaps"

    invoke-direct {p0, p1, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readBooleanElement(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private isStrikethrough(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Z
    .locals 1

    .line 216
    const-string v0, "w:strike"

    invoke-direct {p0, p1, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readBooleanElement(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private isUnderline(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Z
    .locals 1

    .line 209
    const-string v0, "w:u"

    invoke-interface {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->findChild(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda2;-><init>()V

    .line 210
    invoke-virtual {p1, v0}, Ljava/util/Optional;->flatMap(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda3;-><init>()V

    .line 211
    invoke-virtual {p1, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    const/4 v0, 0x0

    .line 212
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method static synthetic lambda$calculateRowspans$10(Ljava/util/Set;Ljava/util/Map;Ljava/lang/Integer;Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Lorg/zwobble/mammoth/internal/documents/DocumentElement;
    .locals 6

    .line 456
    check-cast p3, Lorg/zwobble/mammoth/internal/documents/TableRow;

    .line 458
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 459
    :goto_0
    invoke-virtual {p3}, Lorg/zwobble/mammoth/internal/documents/TableRow;->getChildren()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 460
    invoke-virtual {p3}, Lorg/zwobble/mammoth/internal/documents/TableRow;->getChildren()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;

    .line 461
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2, v3}, Lorg/zwobble/mammoth/internal/util/Maps;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    .line 462
    invoke-interface {p0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 463
    new-instance v4, Lorg/zwobble/mammoth/internal/documents/TableCell;

    .line 464
    invoke-static {p1, v3}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 465
    invoke-static {v2}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;->access$200(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;)I

    move-result v5

    .line 466
    invoke-static {v2}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;->access$400(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v4, v3, v5, v2}, Lorg/zwobble/mammoth/internal/documents/TableCell;-><init>(IILjava/util/List;)V

    .line 463
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 471
    :cond_1
    new-instance p0, Lorg/zwobble/mammoth/internal/documents/TableRow;

    invoke-virtual {p3}, Lorg/zwobble/mammoth/internal/documents/TableRow;->isHeader()Z

    move-result p1

    invoke-direct {p0, v0, p1}, Lorg/zwobble/mammoth/internal/documents/TableRow;-><init>(Ljava/util/List;Z)V

    return-object p0
.end method

.method static synthetic lambda$isUnderline$1(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Optional;
    .locals 1

    .line 210
    const-string v0, "w:val"

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$isUnderline$2(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    .line 211
    const-string v0, "false"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "none"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$parseHyperlinkFieldCode$7(Ljava/lang/String;Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/Hyperlink;
    .locals 1

    .line 293
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    invoke-static {p0, v0, p1}, Lorg/zwobble/mammoth/internal/documents/Hyperlink;->href(Ljava/lang/String;Ljava/util/Optional;Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/Hyperlink;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$parseHyperlinkFieldCode$8(Ljava/lang/String;Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/Hyperlink;
    .locals 1

    .line 300
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    invoke-static {p0, v0, p1}, Lorg/zwobble/mammoth/internal/documents/Hyperlink;->anchor(Ljava/lang/String;Ljava/util/Optional;Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/Hyperlink;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$readBooleanElement$3(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    .line 230
    const-string v0, "false"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$readBooleanElement$4(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/lang/Boolean;
    .locals 1

    .line 231
    const-string v0, "w:val"

    .line 229
    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda28;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda28;-><init>()V

    .line 230
    invoke-virtual {p0, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    const/4 v0, 0x1

    .line 231
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    return-object p0
.end method

.method static synthetic lambda$readFieldChar$6(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField;
    .locals 0

    .line 275
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField;->hyperlink(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$readHyperlink$15(Ljava/lang/String;)Z
    .locals 0

    .line 535
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$readHyperlink$16(Ljava/lang/String;Ljava/util/Optional;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 540
    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/docx/Uris;->replaceFragment(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$readHyperlink$17(Ljava/lang/String;Ljava/util/Optional;Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/DocumentElement;
    .locals 0

    .line 543
    invoke-static {p0, p1, p2}, Lorg/zwobble/mammoth/internal/documents/Hyperlink;->href(Ljava/lang/String;Ljava/util/Optional;Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/Hyperlink;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$readHyperlink$18(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/DocumentElement;
    .locals 0

    .line 547
    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0, p1, p2}, Lorg/zwobble/mammoth/internal/documents/Hyperlink;->anchor(Ljava/lang/String;Ljava/util/Optional;Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/Hyperlink;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$readInline$21(Ljava/lang/String;)Z
    .locals 0

    .line 590
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$readTableRow$11(ZLjava/util/List;)Lorg/zwobble/mammoth/internal/documents/DocumentElement;
    .locals 1

    .line 495
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/TableRow;

    invoke-direct {v0, p1, p0}, Lorg/zwobble/mammoth/internal/documents/TableRow;-><init>(Ljava/util/List;Z)V

    return-object v0
.end method

.method static synthetic lambda$readVmerge$13(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    .line 510
    const-string v0, "continue"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$readVmerge$14(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/lang/Boolean;
    .locals 1

    .line 510
    const-string v0, "w:val"

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda18;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda18;-><init>()V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    return-object p0
.end method

.method private parseHyperlinkFieldCode(Ljava/lang/String;)Ljava/util/Optional;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Ljava/util/function/Function<",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;",
            "Lorg/zwobble/mammoth/internal/documents/Hyperlink;",
            ">;>;"
        }
    .end annotation

    .line 289
    const-string v0, "\\s*HYPERLINK \"(.*)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 290
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 291
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->lookingAt()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 292
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 293
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1

    .line 296
    :cond_0
    const-string v0, "\\s*HYPERLINK\\s+\\\\l\\s+\"(.*)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 297
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 298
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->lookingAt()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 299
    invoke-virtual {p1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 300
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda11;

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda11;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1

    .line 303
    :cond_1
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method private readBlip(Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/util/Optional;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/docx/ReadResult;"
        }
    .end annotation

    .line 606
    const-string v0, "r:embed"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    .line 607
    const-string v1, "r:link"

    invoke-virtual {p1, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    .line 608
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 609
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->relationshipIdToDocxPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 610
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda5;-><init>(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readImage(Ljava/lang/String;Ljava/util/Optional;Lorg/zwobble/mammoth/internal/util/InputStreamSupplier;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 611
    :cond_0
    invoke-virtual {p1}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 612
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->relationships:Lorg/zwobble/mammoth/internal/docx/Relationships;

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/zwobble/mammoth/internal/docx/Relationships;->findTargetByRelationshipId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 613
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda6;-><init>(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readImage(Ljava/lang/String;Ljava/util/Optional;Lorg/zwobble/mammoth/internal/util/InputStreamSupplier;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 615
    :cond_1
    const-string p1, "Could not find image file for a:blip element"

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->emptyWithWarning(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method private readBlips(Lorg/zwobble/mammoth/internal/xml/XmlElementList;Ljava/util/Optional;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElementList;",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/docx/ReadResult;"
        }
    .end annotation

    .line 602
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda26;

    invoke-direct {v0, p0, p2}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda26;-><init>(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;Ljava/util/Optional;)V

    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->flatMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method private readBookmark(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 1

    .line 555
    const-string v0, "w:name"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 556
    const-string v0, "_GoBack"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 557
    sget-object p1, Lorg/zwobble/mammoth/internal/docx/ReadResult;->EMPTY_SUCCESS:Lorg/zwobble/mammoth/internal/docx/ReadResult;

    return-object p1

    .line 559
    :cond_0
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Bookmark;

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/internal/documents/Bookmark;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->success(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method private readBooleanElement(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Ljava/lang/String;)Z
    .locals 0

    .line 228
    invoke-interface {p1, p2}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->findChild(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    new-instance p2, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda22;

    invoke-direct {p2}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda22;-><init>()V

    .line 229
    invoke-virtual {p1, p2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    const/4 p2, 0x0

    .line 232
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method private readBreak(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 3

    .line 399
    const-string v0, "w:type"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    const-string v0, "textWrapping"

    invoke-virtual {p1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 400
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_1
    const-string v0, "page"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_2
    const-string v0, "column"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    packed-switch v2, :pswitch_data_0

    .line 408
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported break type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->emptyWithWarning(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 402
    :pswitch_0
    sget-object p1, Lorg/zwobble/mammoth/internal/documents/Break;->LINE_BREAK:Lorg/zwobble/mammoth/internal/documents/Break;

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->success(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 404
    :pswitch_1
    sget-object p1, Lorg/zwobble/mammoth/internal/documents/Break;->PAGE_BREAK:Lorg/zwobble/mammoth/internal/documents/Break;

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->success(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 406
    :pswitch_2
    sget-object p1, Lorg/zwobble/mammoth/internal/documents/Break;->COLUMN_BREAK:Lorg/zwobble/mammoth/internal/documents/Break;

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->success(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    :sswitch_data_0
    .sparse-switch
        -0x50c12caa -> :sswitch_2
        0x34628f -> :sswitch_1
        0x741a4909 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private readCommentReference(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 1

    .line 569
    const-string v0, "w:id"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 570
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/CommentReference;

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/internal/documents/CommentReference;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->success(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method private readFieldChar(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 1

    .line 266
    const-string v0, "w:fldCharType"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 267
    const-string v0, "begin"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 268
    iget-object p1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->complexFieldStack:Ljava/util/Queue;

    sget-object v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField;->UNKNOWN:Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField;

    invoke-interface {p1, v0}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 269
    iget-object p1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->currentInstrText:Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_0

    .line 270
    :cond_0
    const-string v0, "end"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 271
    iget-object p1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->complexFieldStack:Ljava/util/Queue;

    invoke-interface {p1}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    goto :goto_0

    .line 272
    :cond_1
    const-string v0, "separate"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 273
    iget-object p1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->currentInstrText:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 274
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->parseHyperlinkFieldCode(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda7;-><init>()V

    .line 275
    invoke-virtual {p1, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    sget-object v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField;->UNKNOWN:Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField;

    .line 276
    invoke-virtual {p1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField;

    .line 277
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->complexFieldStack:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    .line 278
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->complexFieldStack:Ljava/util/Queue;

    invoke-interface {v0, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 280
    :cond_2
    :goto_0
    sget-object p1, Lorg/zwobble/mammoth/internal/docx/ReadResult;->EMPTY_SUCCESS:Lorg/zwobble/mammoth/internal/docx/ReadResult;

    return-object p1
.end method

.method private readHyperlink(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 4

    .line 532
    const-string v0, "r:id"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    .line 533
    const-string v1, "w:anchor"

    invoke-virtual {p1, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v1

    .line 534
    const-string v2, "w:tgtFrame"

    invoke-virtual {p1, v2}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v2

    new-instance v3, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda19;

    invoke-direct {v3}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda19;-><init>()V

    .line 535
    invoke-virtual {v2, v3}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object v2

    .line 536
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readElements(Ljava/lang/Iterable;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    .line 538
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 539
    iget-object v3, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->relationships:Lorg/zwobble/mammoth/internal/docx/Relationships;

    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Lorg/zwobble/mammoth/internal/docx/Relationships;->findTargetByRelationshipId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 540
    new-instance v3, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda20;

    invoke-direct {v3, v0, v1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda20;-><init>(Ljava/lang/String;Ljava/util/Optional;)V

    invoke-virtual {v1, v3}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v1

    .line 541
    invoke-virtual {v1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 542
    new-instance v1, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda21;

    invoke-direct {v1, v0, v2}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda21;-><init>(Ljava/lang/String;Ljava/util/Optional;)V

    invoke-virtual {p1, v1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->map(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 545
    :cond_0
    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 546
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda23;

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda23;-><init>(Ljava/util/Optional;Ljava/util/Optional;)V

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->map(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    :cond_1
    return-object p1
.end method

.method private readImage(Ljava/lang/String;Ljava/util/Optional;Lorg/zwobble/mammoth/internal/util/InputStreamSupplier;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/zwobble/mammoth/internal/util/InputStreamSupplier;",
            ")",
            "Lorg/zwobble/mammoth/internal/docx/ReadResult;"
        }
    .end annotation

    .line 620
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->contentTypes:Lorg/zwobble/mammoth/internal/docx/ContentTypes;

    invoke-virtual {v0, p1}, Lorg/zwobble/mammoth/internal/docx/ContentTypes;->findContentType(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    .line 621
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Image;

    invoke-direct {v0, p2, p1, p3}, Lorg/zwobble/mammoth/internal/documents/Image;-><init>(Ljava/util/Optional;Ljava/util/Optional;Lorg/zwobble/mammoth/internal/util/InputStreamSupplier;)V

    .line 623
    const-string p2, "(unknown)"

    invoke-virtual {p1, p2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 624
    sget-object p2, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->IMAGE_TYPES_SUPPORTED_BY_BROWSERS:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 625
    invoke-static {v0}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->success(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 627
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Image of type "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " is unlikely to display in web browsers"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->withWarning(Lorg/zwobble/mammoth/internal/documents/DocumentElement;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method private readImagedata(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 2

    .line 578
    const-string v0, "r:id"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda1;-><init>(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;Lorg/zwobble/mammoth/internal/xml/XmlElement;)V

    .line 579
    invoke-virtual {v0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    const-string v0, "A v:imagedata element without a relationship ID was ignored"

    .line 584
    invoke-static {v0}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->emptyWithWarning(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/docx/ReadResult;

    return-object p1
.end method

.method private readInline(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 3

    .line 588
    const-string v0, "wp:docPr"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object v0

    .line 589
    const-string v1, "descr"

    .line 590
    invoke-interface {v0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda32;

    invoke-direct {v2}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda32;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object v1

    const-string v2, "title"

    .line 591
    invoke-interface {v0, v2}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    .line 589
    invoke-static {v1, v0}, Lorg/zwobble/mammoth/internal/util/Optionals;->first(Ljava/util/Optional;Ljava/util/Optional;)Ljava/util/Optional;

    move-result-object v0

    .line 593
    const-string v1, "a:graphic"

    invoke-virtual {p1, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildren(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementList;

    move-result-object p1

    const-string v1, "a:graphicData"

    .line 594
    invoke-virtual {p1, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElementList;->findChildren(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementList;

    move-result-object p1

    const-string v1, "pic:pic"

    .line 595
    invoke-virtual {p1, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElementList;->findChildren(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementList;

    move-result-object p1

    const-string v1, "pic:blipFill"

    .line 596
    invoke-virtual {p1, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElementList;->findChildren(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementList;

    move-result-object p1

    const-string v1, "a:blip"

    .line 597
    invoke-virtual {p1, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElementList;->findChildren(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementList;

    move-result-object p1

    .line 598
    invoke-direct {p0, p1, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readBlips(Lorg/zwobble/mammoth/internal/xml/XmlElementList;Ljava/util/Optional;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method private readInstrText(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 1

    .line 284
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->currentInstrText:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->innerText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 285
    sget-object p1, Lorg/zwobble/mammoth/internal/docx/ReadResult;->EMPTY_SUCCESS:Lorg/zwobble/mammoth/internal/docx/ReadResult;

    return-object p1
.end method

.method private readNoteReference(Lorg/zwobble/mammoth/internal/documents/NoteType;Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 1

    .line 564
    const-string v0, "w:id"

    invoke-virtual {p2, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 565
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/NoteReference;

    invoke-direct {v0, p1, p2}, Lorg/zwobble/mammoth/internal/documents/NoteReference;-><init>(Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;)V

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->success(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method private readNumbering(Ljava/util/Optional;Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Ljava/util/Optional;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;",
            "Lorg/zwobble/mammoth/internal/xml/XmlElementLike;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/NumberingLevel;",
            ">;"
        }
    .end annotation

    .line 338
    invoke-virtual {p1}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 339
    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/documents/Style;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Style;->getStyleId()Ljava/lang/String;

    move-result-object p1

    .line 340
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->numbering:Lorg/zwobble/mammoth/internal/docx/Numbering;

    invoke-virtual {v0, p1}, Lorg/zwobble/mammoth/internal/docx/Numbering;->findLevelByParagraphStyleId(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    .line 341
    invoke-virtual {p1}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    .line 346
    :cond_0
    const-string p1, "w:numPr"

    invoke-interface {p2, p1}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object p1

    .line 347
    const-string p2, "w:numId"

    .line 348
    invoke-direct {p0, p1, p2}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readVal(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p2

    const-string v0, "w:ilvl"

    .line 349
    invoke-direct {p0, p1, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readVal(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->numbering:Lorg/zwobble/mammoth/internal/docx/Numbering;

    .line 350
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda10;

    invoke-direct {v1, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda10;-><init>(Lorg/zwobble/mammoth/internal/docx/Numbering;)V

    .line 347
    invoke-static {p2, p1, v1}, Lorg/zwobble/mammoth/internal/util/Optionals;->flatMap(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/function/BiFunction;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method private readParagraph(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 4

    .line 257
    const-string v0, "w:pPr"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object v0

    .line 258
    invoke-direct {p0, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readParagraphIndent(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;

    move-result-object v1

    .line 260
    invoke-direct {p0, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readParagraphStyle(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object v2

    .line 261
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readElements(Ljava/lang/Iterable;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    new-instance v3, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, v0, v1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda4;-><init>(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;)V

    .line 259
    invoke-static {v2, p1, v3}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->map(Lorg/zwobble/mammoth/internal/results/InternalResult;Lorg/zwobble/mammoth/internal/docx/ReadResult;Ljava/util/function/BiFunction;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    .line 262
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->appendExtra()Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method private readParagraphIndent(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;
    .locals 5

    .line 354
    const-string v0, "w:ind"

    invoke-interface {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object p1

    .line 355
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;

    const-string v1, "w:start"

    .line 357
    invoke-interface {p1, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v1

    const-string v2, "w:left"

    .line 358
    invoke-interface {p1, v2}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v2

    .line 356
    invoke-static {v1, v2}, Lorg/zwobble/mammoth/internal/util/Optionals;->first(Ljava/util/Optional;Ljava/util/Optional;)Ljava/util/Optional;

    move-result-object v1

    const-string v2, "w:end"

    .line 361
    invoke-interface {p1, v2}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v2

    const-string v3, "w:right"

    .line 362
    invoke-interface {p1, v3}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v3

    .line 360
    invoke-static {v2, v3}, Lorg/zwobble/mammoth/internal/util/Optionals;->first(Ljava/util/Optional;Ljava/util/Optional;)Ljava/util/Optional;

    move-result-object v2

    const-string v3, "w:firstLine"

    .line 364
    invoke-interface {p1, v3}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v3

    const-string v4, "w:hanging"

    .line 365
    invoke-interface {p1, v4}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    invoke-direct {v0, v1, v2, v3, p1}, Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;-><init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V

    return-object v0
.end method

.method private readParagraphStyle(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElementLike;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;>;"
        }
    .end annotation

    .line 307
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->styles:Lorg/zwobble/mammoth/internal/docx/Styles;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda15;

    invoke-direct {v1, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda15;-><init>(Lorg/zwobble/mammoth/internal/docx/Styles;)V

    const-string v0, "w:pStyle"

    const-string v2, "Paragraph"

    invoke-direct {p0, p1, v0, v2, v1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readStyle(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method

.method private readPict(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 0

    .line 574
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readElements(Ljava/lang/Iterable;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->toExtra()Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method private readRun(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 3

    .line 171
    const-string v0, "w:rPr"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object v0

    .line 173
    invoke-direct {p0, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readRunStyle(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object v1

    .line 174
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readElements(Ljava/lang/Iterable;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    new-instance v2, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda27;

    invoke-direct {v2, p0, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda27;-><init>(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)V

    .line 172
    invoke-static {v1, p1, v2}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->map(Lorg/zwobble/mammoth/internal/results/InternalResult;Lorg/zwobble/mammoth/internal/docx/ReadResult;Ljava/util/function/BiFunction;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method private readRunStyle(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElementLike;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;>;"
        }
    .end annotation

    .line 249
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->styles:Lorg/zwobble/mammoth/internal/docx/Styles;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda24;

    invoke-direct {v1, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda24;-><init>(Lorg/zwobble/mammoth/internal/docx/Styles;)V

    const-string v0, "w:rStyle"

    const-string v2, "Run"

    invoke-direct {p0, p1, v0, v2, v1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readStyle(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method

.method private readSdt(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 1

    .line 632
    const-string v0, "w:sdtContent"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object p1

    invoke-interface {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readElements(Ljava/lang/Iterable;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method private readStyle(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElementLike;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;>;)",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;>;"
        }
    .end annotation

    .line 316
    invoke-direct {p0, p1, p2}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readVal(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    new-instance p2, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda13;

    invoke-direct {p2, p0, p3, p4}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda13;-><init>(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;Ljava/lang/String;Ljava/util/function/Function;)V

    .line 317
    invoke-virtual {p1, p2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    .line 318
    invoke-static {}, Lorg/zwobble/mammoth/internal/results/InternalResult;->empty()Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/results/InternalResult;

    return-object p1
.end method

.method private readSymbol(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 5

    .line 370
    const-string v0, "w:font"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    .line 371
    const-string v1, "w:char"

    invoke-virtual {p1, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    .line 372
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 373
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/16 v3, 0x10

    invoke-static {v2, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v2}, Lorg/zwobble/mammoth/internal/docx/Dingbats;->findDingbat(Ljava/lang/String;I)Ljava/util/Optional;

    move-result-object v1

    .line 375
    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    const-string v4, "F0.."

    invoke-static {v4, v2}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 376
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v4, 0x2

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v2}, Lorg/zwobble/mammoth/internal/docx/Dingbats;->findDingbat(Ljava/lang/String;I)Ljava/util/Optional;

    move-result-object v1

    .line 379
    :cond_0
    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 380
    new-instance p1, Lorg/zwobble/mammoth/internal/documents/Text;

    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->codepointToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/zwobble/mammoth/internal/documents/Text;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->success(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 383
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "A w:sym element with an unsupported character was ignored: char "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 385
    const-string v2, "null"

    invoke-virtual {p1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " in font "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 383
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->emptyWithWarning(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method private readTable(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 2

    .line 413
    const-string v0, "w:tblPr"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object v0

    .line 415
    invoke-direct {p0, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readTableStyle(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object v0

    .line 416
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readElements(Ljava/lang/Iterable;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    new-instance v1, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda29;-><init>(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;)V

    .line 417
    invoke-virtual {p1, v1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->flatMap(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    new-instance v1, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda30;

    invoke-direct {v1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda30;-><init>()V

    .line 414
    invoke-static {v0, p1, v1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->map(Lorg/zwobble/mammoth/internal/results/InternalResult;Lorg/zwobble/mammoth/internal/docx/ReadResult;Ljava/util/function/BiFunction;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method private readTableCell(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 3

    .line 499
    const-string v0, "w:tcPr"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object v0

    .line 500
    const-string v1, "w:gridSpan"

    .line 501
    invoke-interface {v0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object v1

    const-string v2, "w:val"

    .line 502
    invoke-interface {v1, v2}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v1

    .line 503
    new-instance v2, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda8;

    invoke-direct {v2}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda8;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 504
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readElements(Ljava/lang/Iterable;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    new-instance v2, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, v0, v1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda9;-><init>(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;Lorg/zwobble/mammoth/internal/xml/XmlElementLike;I)V

    .line 505
    invoke-virtual {p1, v2}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->map(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method private readTableRow(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 2

    .line 492
    const-string v0, "w:trPr"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object v0

    .line 493
    const-string v1, "w:tblHeader"

    invoke-interface {v0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->hasChild(Ljava/lang/String;)Z

    move-result v0

    .line 494
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readElements(Ljava/lang/Iterable;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    new-instance v1, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda12;

    invoke-direct {v1, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda12;-><init>(Z)V

    .line 495
    invoke-virtual {p1, v1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->map(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method private readTableStyle(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElementLike;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;>;"
        }
    .end annotation

    .line 424
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->styles:Lorg/zwobble/mammoth/internal/docx/Styles;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda14;

    invoke-direct {v1, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda14;-><init>(Lorg/zwobble/mammoth/internal/docx/Styles;)V

    const-string v0, "w:tblStyle"

    const-string v2, "Table"

    invoke-direct {p0, p1, v0, v2, v1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readStyle(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method

.method private readVal(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Ljava/lang/String;)Ljava/util/Optional;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElementLike;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 641
    invoke-interface {p1, p2}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object p1

    const-string p2, "w:val"

    invoke-interface {p1, p2}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method private readVerticalAlignment(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;
    .locals 1

    .line 236
    const-string v0, "w:vertAlign"

    invoke-direct {p0, p1, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readVal(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 237
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string v0, "superscript"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "subscript"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 244
    sget-object p1, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;->BASELINE:Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    return-object p1

    .line 241
    :cond_0
    sget-object p1, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;->SUBSCRIPT:Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    return-object p1

    .line 239
    :cond_1
    sget-object p1, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;->SUPERSCRIPT:Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    return-object p1
.end method

.method private readVmerge(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Z
    .locals 1

    .line 509
    const-string v0, "w:vMerge"

    invoke-interface {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->findChild(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda17;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda17;-><init>()V

    .line 510
    invoke-virtual {p1, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    const/4 v0, 0x0

    .line 511
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method private relationshipIdToDocxPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 636
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->relationships:Lorg/zwobble/mammoth/internal/docx/Relationships;

    invoke-virtual {v0, p1}, Lorg/zwobble/mammoth/internal/docx/Relationships;->findTargetByRelationshipId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 637
    const-string v0, "word"

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/docx/Uris;->uriToZipEntryName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public codepointToString(I)Ljava/lang/String;
    .locals 2

    .line 390
    invoke-static {p1}, Ljava/lang/Character;->isBmpCodePoint(I)Z

    move-result v0

    if-eqz v0, :cond_0

    int-to-char p1, p1

    .line 391
    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 393
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Ljava/lang/Character;->highSurrogate(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 394
    invoke-static {p1}, Ljava/lang/Character;->lowSurrogate(I)C

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$readBlip$23$org-zwobble-mammoth-internal-docx-StatefulBodyXmlReader(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 610
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->file:Lorg/zwobble/mammoth/internal/archives/Archive;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/archives/Archives;->getInputStream(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$readBlip$24$org-zwobble-mammoth-internal-docx-StatefulBodyXmlReader(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 613
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->fileReader:Lorg/zwobble/mammoth/internal/docx/FileReader;

    invoke-interface {v0, p1}, Lorg/zwobble/mammoth/internal/docx/FileReader;->getInputStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$readBlips$22$org-zwobble-mammoth-internal-docx-StatefulBodyXmlReader(Ljava/util/Optional;Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 0

    .line 602
    invoke-direct {p0, p2, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readBlip(Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/util/Optional;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$readImagedata$19$org-zwobble-mammoth-internal-docx-StatefulBodyXmlReader(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 582
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->file:Lorg/zwobble/mammoth/internal/archives/Archive;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/archives/Archives;->getInputStream(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$readImagedata$20$org-zwobble-mammoth-internal-docx-StatefulBodyXmlReader(Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 1

    .line 580
    const-string v0, "o:title"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    .line 581
    invoke-direct {p0, p2}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->relationshipIdToDocxPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 582
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0, p2}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda16;-><init>(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;Ljava/lang/String;)V

    invoke-direct {p0, p2, p1, v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readImage(Ljava/lang/String;Ljava/util/Optional;Lorg/zwobble/mammoth/internal/util/InputStreamSupplier;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$readParagraph$5$org-zwobble-mammoth-internal-docx-StatefulBodyXmlReader(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;Ljava/util/Optional;Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/DocumentElement;
    .locals 1

    .line 262
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Paragraph;

    invoke-direct {p0, p3, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readNumbering(Ljava/util/Optional;Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Ljava/util/Optional;

    move-result-object p1

    invoke-direct {v0, p3, p1, p2, p4}, Lorg/zwobble/mammoth/internal/documents/Paragraph;-><init>(Ljava/util/Optional;Ljava/util/Optional;Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;Ljava/util/List;)V

    return-object v0
.end method

.method synthetic lambda$readRun$0$org-zwobble-mammoth-internal-docx-StatefulBodyXmlReader(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Ljava/util/Optional;Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/DocumentElement;
    .locals 10

    .line 176
    invoke-direct {p0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->currentHyperlinkComplexField()Ljava/util/Optional;

    move-result-object v0

    .line 177
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 178
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$HyperlinkComplexField;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$HyperlinkComplexField;->access$500(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$HyperlinkComplexField;)Ljava/util/function/Function;

    move-result-object v0

    invoke-interface {v0, p3}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/zwobble/mammoth/internal/documents/DocumentElement;

    invoke-static {p3}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    :cond_0
    move-object v9, p3

    .line 181
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Run;

    .line 182
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->isBold(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Z

    move-result v1

    .line 183
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->isItalic(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Z

    move-result v2

    .line 184
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->isUnderline(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Z

    move-result v3

    .line 185
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->isStrikethrough(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Z

    move-result v4

    .line 186
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->isAllCaps(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Z

    move-result v5

    .line 187
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->isSmallCaps(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Z

    move-result v6

    .line 188
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readVerticalAlignment(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    move-result-object v7

    move-object v8, p2

    invoke-direct/range {v0 .. v9}, Lorg/zwobble/mammoth/internal/documents/Run;-><init>(ZZZZZZLorg/zwobble/mammoth/internal/documents/VerticalAlignment;Ljava/util/Optional;Ljava/util/List;)V

    return-object v0
.end method

.method synthetic lambda$readStyle$9$org-zwobble-mammoth-internal-docx-StatefulBodyXmlReader(Ljava/lang/String;Ljava/util/function/Function;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 0

    .line 317
    invoke-direct {p0, p1, p3, p2}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->findStyleById(Ljava/lang/String;Ljava/lang/String;Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$readTableCell$12$org-zwobble-mammoth-internal-docx-StatefulBodyXmlReader(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;ILjava/util/List;)Lorg/zwobble/mammoth/internal/documents/DocumentElement;
    .locals 2

    .line 505
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readVmerge(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;)Z

    move-result p1

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, p3, v1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$UnmergedTableCell;-><init>(ZILjava/util/List;Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$1;)V

    return-object v0
.end method

.method readElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 3

    .line 76
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v1, "w:commentRangeStart"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v2, 0x33

    goto/16 :goto_0

    :sswitch_1
    const-string v1, "w:endnoteRef"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v2, 0x32

    goto/16 :goto_0

    :sswitch_2
    const-string v1, "w:bookmarkEnd"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v2, 0x31

    goto/16 :goto_0

    :sswitch_3
    const-string v1, "w:noBreakHyphen"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v2, 0x30

    goto/16 :goto_0

    :sswitch_4
    const-string v1, "w:endnoteReference"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto/16 :goto_0

    :cond_4
    const/16 v2, 0x2f

    goto/16 :goto_0

    :sswitch_5
    const-string v1, "w:footnoteReference"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto/16 :goto_0

    :cond_5
    const/16 v2, 0x2e

    goto/16 :goto_0

    :sswitch_6
    const-string v1, "office-word:wrap"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto/16 :goto_0

    :cond_6
    const/16 v2, 0x2d

    goto/16 :goto_0

    :sswitch_7
    const-string v1, "w:fldChar"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto/16 :goto_0

    :cond_7
    const/16 v2, 0x2c

    goto/16 :goto_0

    :sswitch_8
    const-string v1, "w:softHyphen"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_0

    :cond_8
    const/16 v2, 0x2b

    goto/16 :goto_0

    :sswitch_9
    const-string v1, "w:tblGrid"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto/16 :goto_0

    :cond_9
    const/16 v2, 0x2a

    goto/16 :goto_0

    :sswitch_a
    const-string v1, "w:commentRangeEnd"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_0

    :cond_a
    const/16 v2, 0x29

    goto/16 :goto_0

    :sswitch_b
    const-string v1, "wp:inline"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    goto/16 :goto_0

    :cond_b
    const/16 v2, 0x28

    goto/16 :goto_0

    :sswitch_c
    const-string v1, "w:sectPr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_0

    :cond_c
    const/16 v2, 0x27

    goto/16 :goto_0

    :sswitch_d
    const-string v1, "w:object"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto/16 :goto_0

    :cond_d
    const/16 v2, 0x26

    goto/16 :goto_0

    :sswitch_e
    const-string v1, "w:tbl"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_0

    :cond_e
    const/16 v2, 0x25

    goto/16 :goto_0

    :sswitch_f
    const-string v1, "w:tab"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    goto/16 :goto_0

    :cond_f
    const/16 v2, 0x24

    goto/16 :goto_0

    :sswitch_10
    const-string v1, "w:sym"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_0

    :cond_10
    const/16 v2, 0x23

    goto/16 :goto_0

    :sswitch_11
    const-string v1, "w:sdt"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    goto/16 :goto_0

    :cond_11
    const/16 v2, 0x22

    goto/16 :goto_0

    :sswitch_12
    const-string v1, "w:rPr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    goto/16 :goto_0

    :cond_12
    const/16 v2, 0x21

    goto/16 :goto_0

    :sswitch_13
    const-string v1, "w:pPr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    goto/16 :goto_0

    :cond_13
    const/16 v2, 0x20

    goto/16 :goto_0

    :sswitch_14
    const-string v1, "w:ins"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    goto/16 :goto_0

    :cond_14
    const/16 v2, 0x1f

    goto/16 :goto_0

    :sswitch_15
    const-string v1, "w:del"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto/16 :goto_0

    :cond_15
    const/16 v2, 0x1e

    goto/16 :goto_0

    :sswitch_16
    const-string v1, "w:bookmarkStart"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    goto/16 :goto_0

    :cond_16
    const/16 v2, 0x1d

    goto/16 :goto_0

    :sswitch_17
    const-string v1, "wp:anchor"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    goto/16 :goto_0

    :cond_17
    const/16 v2, 0x1c

    goto/16 :goto_0

    :sswitch_18
    const-string v1, "w:smartTag"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    goto/16 :goto_0

    :cond_18
    const/16 v2, 0x1b

    goto/16 :goto_0

    :sswitch_19
    const-string v1, "w:tblPr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    goto/16 :goto_0

    :cond_19
    const/16 v2, 0x1a

    goto/16 :goto_0

    :sswitch_1a
    const-string v1, "w:tr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    goto/16 :goto_0

    :cond_1a
    const/16 v2, 0x19

    goto/16 :goto_0

    :sswitch_1b
    const-string v1, "w:tc"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    goto/16 :goto_0

    :cond_1b
    const/16 v2, 0x18

    goto/16 :goto_0

    :sswitch_1c
    const-string v1, "w:br"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    goto/16 :goto_0

    :cond_1c
    const/16 v2, 0x17

    goto/16 :goto_0

    :sswitch_1d
    const-string v1, "w:t"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    goto/16 :goto_0

    :cond_1d
    const/16 v2, 0x16

    goto/16 :goto_0

    :sswitch_1e
    const-string v1, "w:r"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    goto/16 :goto_0

    :cond_1e
    const/16 v2, 0x15

    goto/16 :goto_0

    :sswitch_1f
    const-string v1, "w:p"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    goto/16 :goto_0

    :cond_1f
    const/16 v2, 0x14

    goto/16 :goto_0

    :sswitch_20
    const-string v1, "v:roundrect"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    goto/16 :goto_0

    :cond_20
    const/16 v2, 0x13

    goto/16 :goto_0

    :sswitch_21
    const-string v1, "w:proofErr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    goto/16 :goto_0

    :cond_21
    const/16 v2, 0x12

    goto/16 :goto_0

    :sswitch_22
    const-string v1, "w:drawing"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    goto/16 :goto_0

    :cond_22
    const/16 v2, 0x11

    goto/16 :goto_0

    :sswitch_23
    const-string v1, "w:trPr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    goto/16 :goto_0

    :cond_23
    const/16 v2, 0x10

    goto/16 :goto_0

    :sswitch_24
    const-string v1, "w:tcPr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    goto/16 :goto_0

    :cond_24
    const/16 v2, 0xf

    goto/16 :goto_0

    :sswitch_25
    const-string v1, "w:pict"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    goto/16 :goto_0

    :cond_25
    const/16 v2, 0xe

    goto/16 :goto_0

    :sswitch_26
    const-string v1, "v:rect"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    goto/16 :goto_0

    :cond_26
    const/16 v2, 0xd

    goto/16 :goto_0

    :sswitch_27
    const-string v1, "v:shape"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    goto/16 :goto_0

    :cond_27
    const/16 v2, 0xc

    goto/16 :goto_0

    :sswitch_28
    const-string v1, "v:group"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    goto/16 :goto_0

    :cond_28
    const/16 v2, 0xb

    goto/16 :goto_0

    :sswitch_29
    const-string v1, "v:imagedata"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    goto/16 :goto_0

    :cond_29
    const/16 v2, 0xa

    goto/16 :goto_0

    :sswitch_2a
    const-string v1, "w:annotationRef"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    goto/16 :goto_0

    :cond_2a
    const/16 v2, 0x9

    goto/16 :goto_0

    :sswitch_2b
    const-string v1, "w:hyperlink"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    goto/16 :goto_0

    :cond_2b
    const/16 v2, 0x8

    goto/16 :goto_0

    :sswitch_2c
    const-string v1, "w:footnoteRef"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    goto :goto_0

    :cond_2c
    const/4 v2, 0x7

    goto :goto_0

    :sswitch_2d
    const-string v1, "v:shadow"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    goto :goto_0

    :cond_2d
    const/4 v2, 0x6

    goto :goto_0

    :sswitch_2e
    const-string v1, "w:txbxContent"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2e

    goto :goto_0

    :cond_2e
    const/4 v2, 0x5

    goto :goto_0

    :sswitch_2f
    const-string v1, "v:shapetype"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2f

    goto :goto_0

    :cond_2f
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_30
    const-string v1, "w:instrText"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    goto :goto_0

    :cond_30
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_31
    const-string v1, "v:textbox"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31

    goto :goto_0

    :cond_31
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_32
    const-string v1, "w:lastRenderedPageBreak"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    goto :goto_0

    :cond_32
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_33
    const-string v1, "w:commentReference"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    goto :goto_0

    :cond_33
    const/4 v2, 0x0

    :goto_0
    packed-switch v2, :pswitch_data_0

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "An unrecognised element was ignored: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 166
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->emptyWithWarning(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 92
    :pswitch_0
    new-instance p1, Lorg/zwobble/mammoth/internal/documents/Text;

    const-string v0, "\u2011"

    invoke-direct {p1, v0}, Lorg/zwobble/mammoth/internal/documents/Text;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->success(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 114
    :pswitch_1
    sget-object v0, Lorg/zwobble/mammoth/internal/documents/NoteType;->ENDNOTE:Lorg/zwobble/mammoth/internal/documents/NoteType;

    invoke-direct {p0, v0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readNoteReference(Lorg/zwobble/mammoth/internal/documents/NoteType;Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 112
    :pswitch_2
    sget-object v0, Lorg/zwobble/mammoth/internal/documents/NoteType;->FOOTNOTE:Lorg/zwobble/mammoth/internal/documents/NoteType;

    invoke-direct {p0, v0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readNoteReference(Lorg/zwobble/mammoth/internal/documents/NoteType;Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 85
    :pswitch_3
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readFieldChar(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 94
    :pswitch_4
    new-instance p1, Lorg/zwobble/mammoth/internal/documents/Text;

    const-string v0, "\u00ad"

    invoke-direct {p1, v0}, Lorg/zwobble/mammoth/internal/documents/Text;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->success(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 101
    :pswitch_5
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readTable(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 90
    :pswitch_6
    sget-object p1, Lorg/zwobble/mammoth/internal/documents/Tab;->TAB:Lorg/zwobble/mammoth/internal/documents/Tab;

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->success(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 96
    :pswitch_7
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readSymbol(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 129
    :pswitch_8
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readSdt(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 110
    :pswitch_9
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readBookmark(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 126
    :pswitch_a
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readInline(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 103
    :pswitch_b
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readTableRow(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 105
    :pswitch_c
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readTableCell(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 98
    :pswitch_d
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readBreak(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 78
    :pswitch_e
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Text;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->innerText()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/internal/documents/Text;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->success(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 80
    :pswitch_f
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readRun(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 82
    :pswitch_10
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readParagraph(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 119
    :pswitch_11
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readPict(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 122
    :pswitch_12
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readImagedata(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 108
    :pswitch_13
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readHyperlink(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 87
    :pswitch_14
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readInstrText(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 141
    :pswitch_15
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readElements(Ljava/lang/Iterable;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    .line 162
    :pswitch_16
    sget-object p1, Lorg/zwobble/mammoth/internal/docx/ReadResult;->EMPTY_SUCCESS:Lorg/zwobble/mammoth/internal/docx/ReadResult;

    return-object p1

    .line 116
    :pswitch_17
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readCommentReference(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1

    :sswitch_data_0
    .sparse-switch
        -0x79ff6bb1 -> :sswitch_33
        -0x7607ec3e -> :sswitch_32
        -0x73f31d86 -> :sswitch_31
        -0x6e6d810a -> :sswitch_30
        -0x6798d3a9 -> :sswitch_2f
        -0x591b2944 -> :sswitch_2e
        -0x57e76b5c -> :sswitch_2d
        -0x49439370 -> :sswitch_2c
        -0x44456edd -> :sswitch_2b
        -0x3d871adf -> :sswitch_2a
        -0x3a42867f -> :sswitch_29
        -0x3506a585 -> :sswitch_28
        -0x34624c63 -> :sswitch_27
        -0x333d7998 -> :sswitch_26
        -0x31897ab3 -> :sswitch_25
        -0x3187c20c -> :sswitch_24
        -0x318789bd -> :sswitch_23
        -0x192607e5 -> :sswitch_22
        -0x159bb2dc -> :sswitch_21
        -0x6316592 -> :sswitch_20
        0x1c62d -> :sswitch_1f
        0x1c62f -> :sswitch_1e
        0x1c631 -> :sswitch_1d
        0x36fe33 -> :sswitch_1c
        0x370052 -> :sswitch_1b
        0x370061 -> :sswitch_1a
        0x8f719d -> :sswitch_19
        0x1d5acb4 -> :sswitch_18
        0x63f6a76 -> :sswitch_17
        0x6a31309 -> :sswitch_16
        0x6a8ce88 -> :sswitch_15
        0x6a8e26b -> :sswitch_14
        0x6a8f90f -> :sswitch_13
        0x6a90091 -> :sswitch_12
        0x6a906c0 -> :sswitch_11
        0x6a90944 -> :sswitch_10
        0x6a90a12 -> :sswitch_f
        0x6a90a3b -> :sswitch_e
        0x8d5eba2 -> :sswitch_d
        0xfd09c08 -> :sswitch_c
        0x13ea4a5a -> :sswitch_b
        0x152becda -> :sswitch_a
        0x1a757421 -> :sswitch_9
        0x33d390df -> :sswitch_8
        0x467bf8d1 -> :sswitch_7
        0x49a418e9 -> :sswitch_6
        0x4f0c4188 -> :sswitch_5
        0x66fedb21 -> :sswitch_4
        0x68831ccd -> :sswitch_3
        0x6f5b5542 -> :sswitch_2
        0x78a46ce9 -> :sswitch_1
        0x7aac24a1 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_16
        :pswitch_15
        :pswitch_16
        :pswitch_16
        :pswitch_13
        :pswitch_16
        :pswitch_12
        :pswitch_15
        :pswitch_15
        :pswitch_15
        :pswitch_11
        :pswitch_16
        :pswitch_16
        :pswitch_15
        :pswitch_16
        :pswitch_15
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_16
        :pswitch_15
        :pswitch_a
        :pswitch_9
        :pswitch_16
        :pswitch_15
        :pswitch_16
        :pswitch_16
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_15
        :pswitch_16
        :pswitch_a
        :pswitch_16
        :pswitch_16
        :pswitch_4
        :pswitch_3
        :pswitch_16
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_16
        :pswitch_16
        :pswitch_16
    .end packed-switch
.end method

.method readElements(Ljava/lang/Iterable;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lorg/zwobble/mammoth/internal/xml/XmlNode;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/docx/ReadResult;"
        }
    .end annotation

    .line 253
    const-class v0, Lorg/zwobble/mammoth/internal/xml/XmlElement;

    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/util/Iterables;->lazyFilter(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/lang/Iterable;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda31;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda31;-><init>(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;)V

    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->flatMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method
