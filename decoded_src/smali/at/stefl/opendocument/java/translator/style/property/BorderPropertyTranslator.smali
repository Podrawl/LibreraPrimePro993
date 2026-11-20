.class public Lat/stefl/opendocument/java/translator/style/property/BorderPropertyTranslator;
.super Ljava/lang/Object;
.source "BorderPropertyTranslator.java"

# interfaces
.implements Lat/stefl/opendocument/java/translator/style/property/PropertyTranslator;


# static fields
.field private static final DEFAULT_LIMIT_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEFAULT_MM_LIMIT:D = 0.262

.field private static final SIZE_PATTERN:Ljava/util/regex/Pattern;


# instance fields
.field private final limitMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x3fd0c49ba5e353f8L    # 0.262

    .line 15
    invoke-static {v0, v1}, Lat/stefl/opendocument/java/translator/style/property/BorderPropertyTranslator;->createLimitMapByMM(D)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lat/stefl/opendocument/java/translator/style/property/BorderPropertyTranslator;->DEFAULT_LIMIT_MAP:Ljava/util/Map;

    .line 31
    const-string v0, "(\\d+(\\.\\d+)?)\\s*?(\\w*)"

    .line 32
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lat/stefl/opendocument/java/translator/style/property/BorderPropertyTranslator;->SIZE_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 41
    sget-object v0, Lat/stefl/opendocument/java/translator/style/property/BorderPropertyTranslator;->DEFAULT_LIMIT_MAP:Ljava/util/Map;

    invoke-direct {p0, v0}, Lat/stefl/opendocument/java/translator/style/property/BorderPropertyTranslator;-><init>(Ljava/util/Map;)V

    return-void
.end method

.method public constructor <init>(D)V
    .locals 0

    .line 45
    invoke-static {p1, p2}, Lat/stefl/opendocument/java/translator/style/property/BorderPropertyTranslator;->createLimitMapByMM(D)Ljava/util/Map;

    move-result-object p1

    invoke-direct {p0, p1}, Lat/stefl/opendocument/java/translator/style/property/BorderPropertyTranslator;-><init>(Ljava/util/Map;)V

    return-void
.end method

.method private constructor <init>(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lat/stefl/opendocument/java/translator/style/property/BorderPropertyTranslator;->limitMap:Ljava/util/Map;

    return-void
.end method

.method private static createLimitMapByMM(D)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(D)",
            "Ljava/util/Map<",
            "Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 19
    new-instance v0, Ljava/util/EnumMap;

    const-class v1, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    invoke-direct {v0, v1}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 22
    invoke-static {}, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->values()[Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 23
    sget-object v5, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->MM:Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    .line 24
    invoke-virtual {v5, v4}, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->getConversionFactor(Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;)D

    move-result-wide v5

    mul-double/2addr v5, p0

    .line 25
    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public translate(Ljava/lang/String;Ljava/lang/String;)Lat/stefl/opendocument/java/css/StyleProperty;
    .locals 5

    const/16 v0, 0x3a

    .line 50
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    add-int/2addr v0, v2

    .line 51
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 53
    :cond_0
    sget-object v0, Lat/stefl/opendocument/java/translator/style/property/BorderPropertyTranslator;->SIZE_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 55
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 56
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    const/4 v3, 0x3

    .line 57
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    .line 58
    invoke-static {v3}, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->getBySymbol(Ljava/lang/String;)Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 62
    iget-object v4, p0, Lat/stefl/opendocument/java/translator/style/property/BorderPropertyTranslator;->limitMap:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    cmpg-double v1, v1, v3

    if-gez v1, :cond_1

    .line 65
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v3

    invoke-virtual {p2, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "1px"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 66
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 71
    :cond_1
    new-instance v0, Lat/stefl/opendocument/java/css/StyleProperty;

    invoke-direct {v0, p1, p2}, Lat/stefl/opendocument/java/css/StyleProperty;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
