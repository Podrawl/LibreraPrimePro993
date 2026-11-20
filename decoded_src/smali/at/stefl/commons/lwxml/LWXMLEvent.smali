.class public final enum Lat/stefl/commons/lwxml/LWXMLEvent;
.super Ljava/lang/Enum;
.source "LWXMLEvent.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lat/stefl/commons/lwxml/LWXMLEvent;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lat/stefl/commons/lwxml/LWXMLEvent;

.field public static final enum ATTRIBUTE_NAME:Lat/stefl/commons/lwxml/LWXMLEvent;

.field public static final enum ATTRIBUTE_VALUE:Lat/stefl/commons/lwxml/LWXMLEvent;

.field public static final enum CDATA:Lat/stefl/commons/lwxml/LWXMLEvent;

.field public static final enum CHARACTERS:Lat/stefl/commons/lwxml/LWXMLEvent;

.field public static final enum COMMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

.field public static final enum END_ATTRIBUTE_LIST:Lat/stefl/commons/lwxml/LWXMLEvent;

.field public static final enum END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

.field public static final enum END_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

.field public static final enum END_EMPTY_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

.field public static final enum PROCESSING_INSTRUCTION_DATA:Lat/stefl/commons/lwxml/LWXMLEvent;

.field public static final enum PROCESSING_INSTRUCTION_TARGET:Lat/stefl/commons/lwxml/LWXMLEvent;

.field public static final enum START_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

.field public static final enum START_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;


# instance fields
.field private followingEvents:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lat/stefl/commons/lwxml/LWXMLEvent;",
            ">;"
        }
    .end annotation
.end field

.field private hasFollowingValue:Z

.field private final hasValue:Z


# direct methods
.method private static synthetic $values()[Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 13

    .line 8
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->START_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    sget-object v2, Lat/stefl/commons/lwxml/LWXMLEvent;->PROCESSING_INSTRUCTION_TARGET:Lat/stefl/commons/lwxml/LWXMLEvent;

    sget-object v3, Lat/stefl/commons/lwxml/LWXMLEvent;->PROCESSING_INSTRUCTION_DATA:Lat/stefl/commons/lwxml/LWXMLEvent;

    sget-object v4, Lat/stefl/commons/lwxml/LWXMLEvent;->COMMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    sget-object v5, Lat/stefl/commons/lwxml/LWXMLEvent;->CDATA:Lat/stefl/commons/lwxml/LWXMLEvent;

    sget-object v6, Lat/stefl/commons/lwxml/LWXMLEvent;->CHARACTERS:Lat/stefl/commons/lwxml/LWXMLEvent;

    sget-object v7, Lat/stefl/commons/lwxml/LWXMLEvent;->START_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    sget-object v8, Lat/stefl/commons/lwxml/LWXMLEvent;->END_EMPTY_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    sget-object v9, Lat/stefl/commons/lwxml/LWXMLEvent;->END_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    sget-object v10, Lat/stefl/commons/lwxml/LWXMLEvent;->ATTRIBUTE_NAME:Lat/stefl/commons/lwxml/LWXMLEvent;

    sget-object v11, Lat/stefl/commons/lwxml/LWXMLEvent;->ATTRIBUTE_VALUE:Lat/stefl/commons/lwxml/LWXMLEvent;

    sget-object v12, Lat/stefl/commons/lwxml/LWXMLEvent;->END_ATTRIBUTE_LIST:Lat/stefl/commons/lwxml/LWXMLEvent;

    filled-new-array/range {v0 .. v12}, [Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 17

    .line 10
    new-instance v0, Lat/stefl/commons/lwxml/LWXMLEvent;

    const-string v1, "START_DOCUMENT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lat/stefl/commons/lwxml/LWXMLEvent;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->START_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    new-instance v8, Lat/stefl/commons/lwxml/LWXMLEvent;

    const-string v1, "END_DOCUMENT"

    const/4 v11, 0x1

    invoke-direct {v8, v1, v11, v2}, Lat/stefl/commons/lwxml/LWXMLEvent;-><init>(Ljava/lang/String;IZ)V

    sput-object v8, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 12
    new-instance v3, Lat/stefl/commons/lwxml/LWXMLEvent;

    const-string v1, "PROCESSING_INSTRUCTION_TARGET"

    const/4 v4, 0x2

    invoke-direct {v3, v1, v4, v11}, Lat/stefl/commons/lwxml/LWXMLEvent;-><init>(Ljava/lang/String;IZ)V

    sput-object v3, Lat/stefl/commons/lwxml/LWXMLEvent;->PROCESSING_INSTRUCTION_TARGET:Lat/stefl/commons/lwxml/LWXMLEvent;

    new-instance v1, Lat/stefl/commons/lwxml/LWXMLEvent;

    const-string v4, "PROCESSING_INSTRUCTION_DATA"

    const/4 v5, 0x3

    invoke-direct {v1, v4, v5, v11}, Lat/stefl/commons/lwxml/LWXMLEvent;-><init>(Ljava/lang/String;IZ)V

    sput-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->PROCESSING_INSTRUCTION_DATA:Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 14
    new-instance v4, Lat/stefl/commons/lwxml/LWXMLEvent;

    const-string v5, "COMMENT"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6, v11}, Lat/stefl/commons/lwxml/LWXMLEvent;-><init>(Ljava/lang/String;IZ)V

    sput-object v4, Lat/stefl/commons/lwxml/LWXMLEvent;->COMMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    new-instance v7, Lat/stefl/commons/lwxml/LWXMLEvent;

    const-string v5, "CDATA"

    const/4 v6, 0x5

    invoke-direct {v7, v5, v6, v11}, Lat/stefl/commons/lwxml/LWXMLEvent;-><init>(Ljava/lang/String;IZ)V

    sput-object v7, Lat/stefl/commons/lwxml/LWXMLEvent;->CDATA:Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 16
    new-instance v6, Lat/stefl/commons/lwxml/LWXMLEvent;

    const-string v5, "CHARACTERS"

    const/4 v9, 0x6

    invoke-direct {v6, v5, v9, v11}, Lat/stefl/commons/lwxml/LWXMLEvent;-><init>(Ljava/lang/String;IZ)V

    sput-object v6, Lat/stefl/commons/lwxml/LWXMLEvent;->CHARACTERS:Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 18
    new-instance v5, Lat/stefl/commons/lwxml/LWXMLEvent;

    const-string v9, "START_ELEMENT"

    const/4 v10, 0x7

    invoke-direct {v5, v9, v10, v11}, Lat/stefl/commons/lwxml/LWXMLEvent;-><init>(Ljava/lang/String;IZ)V

    sput-object v5, Lat/stefl/commons/lwxml/LWXMLEvent;->START_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    new-instance v10, Lat/stefl/commons/lwxml/LWXMLEvent;

    const-string v9, "END_EMPTY_ELEMENT"

    const/16 v12, 0x8

    invoke-direct {v10, v9, v12, v2}, Lat/stefl/commons/lwxml/LWXMLEvent;-><init>(Ljava/lang/String;IZ)V

    sput-object v10, Lat/stefl/commons/lwxml/LWXMLEvent;->END_EMPTY_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    move-object v9, v7

    move-object v7, v6

    new-instance v6, Lat/stefl/commons/lwxml/LWXMLEvent;

    const-string v12, "END_ELEMENT"

    const/16 v13, 0x9

    invoke-direct {v6, v12, v13, v11}, Lat/stefl/commons/lwxml/LWXMLEvent;-><init>(Ljava/lang/String;IZ)V

    sput-object v6, Lat/stefl/commons/lwxml/LWXMLEvent;->END_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 20
    new-instance v12, Lat/stefl/commons/lwxml/LWXMLEvent;

    const-string v13, "ATTRIBUTE_NAME"

    const/16 v14, 0xa

    invoke-direct {v12, v13, v14, v11}, Lat/stefl/commons/lwxml/LWXMLEvent;-><init>(Ljava/lang/String;IZ)V

    sput-object v12, Lat/stefl/commons/lwxml/LWXMLEvent;->ATTRIBUTE_NAME:Lat/stefl/commons/lwxml/LWXMLEvent;

    new-instance v13, Lat/stefl/commons/lwxml/LWXMLEvent;

    const-string v14, "ATTRIBUTE_VALUE"

    const/16 v15, 0xb

    invoke-direct {v13, v14, v15, v11}, Lat/stefl/commons/lwxml/LWXMLEvent;-><init>(Ljava/lang/String;IZ)V

    sput-object v13, Lat/stefl/commons/lwxml/LWXMLEvent;->ATTRIBUTE_VALUE:Lat/stefl/commons/lwxml/LWXMLEvent;

    new-instance v14, Lat/stefl/commons/lwxml/LWXMLEvent;

    const-string v15, "END_ATTRIBUTE_LIST"

    const/16 v11, 0xc

    invoke-direct {v14, v15, v11, v2}, Lat/stefl/commons/lwxml/LWXMLEvent;-><init>(Ljava/lang/String;IZ)V

    sput-object v14, Lat/stefl/commons/lwxml/LWXMLEvent;->END_ATTRIBUTE_LIST:Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 8
    invoke-static {}, Lat/stefl/commons/lwxml/LWXMLEvent;->$values()[Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v11

    sput-object v11, Lat/stefl/commons/lwxml/LWXMLEvent;->$VALUES:[Lat/stefl/commons/lwxml/LWXMLEvent;

    move-object/from16 v16, v9

    move-object v9, v8

    move-object/from16 v8, v16

    .line 23
    filled-new-array/range {v3 .. v9}, [Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v11

    move-object v15, v9

    move-object v9, v8

    move-object v8, v15

    move-object v15, v6

    invoke-static {v11}, Lat/stefl/commons/util/array/ArrayUtil;->toHashSet([Ljava/lang/Object;)Ljava/util/HashSet;

    move-result-object v11

    move-object v6, v7

    move-object v7, v9

    .line 27
    filled-new-array/range {v3 .. v8}, [Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v9

    invoke-direct {v0, v9}, Lat/stefl/commons/lwxml/LWXMLEvent;->setFollowingEvents([Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 29
    new-array v0, v2, [Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-direct {v8, v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->setFollowingEvents([Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 31
    filled-new-array {v1}, [Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 32
    invoke-direct {v3, v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->setFollowingEvents([Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 33
    invoke-direct {v1, v11}, Lat/stefl/commons/lwxml/LWXMLEvent;->setFollowingEvents(Ljava/util/Set;)V

    .line 35
    invoke-direct {v6, v11}, Lat/stefl/commons/lwxml/LWXMLEvent;->setFollowingEvents(Ljava/util/Set;)V

    .line 37
    invoke-direct {v4, v11}, Lat/stefl/commons/lwxml/LWXMLEvent;->setFollowingEvents(Ljava/util/Set;)V

    .line 38
    invoke-direct {v7, v11}, Lat/stefl/commons/lwxml/LWXMLEvent;->setFollowingEvents(Ljava/util/Set;)V

    .line 40
    filled-new-array {v12, v14}, [Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    invoke-direct {v5, v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->setFollowingEvents([Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 41
    invoke-direct {v10, v11}, Lat/stefl/commons/lwxml/LWXMLEvent;->setFollowingEvents(Ljava/util/Set;)V

    .line 42
    invoke-direct {v15, v11}, Lat/stefl/commons/lwxml/LWXMLEvent;->setFollowingEvents(Ljava/util/Set;)V

    .line 44
    filled-new-array {v13}, [Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    invoke-direct {v12, v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->setFollowingEvents([Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 45
    filled-new-array {v12, v14}, [Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    invoke-direct {v13, v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->setFollowingEvents([Lat/stefl/commons/lwxml/LWXMLEvent;)V

    move-object v9, v8

    move-object v8, v6

    move-object v6, v10

    move-object v10, v9

    move-object v9, v7

    move-object v7, v15

    .line 46
    filled-new-array/range {v3 .. v10}, [Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    invoke-direct {v14, v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->setFollowingEvents([Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 50
    invoke-static {}, Lat/stefl/commons/lwxml/LWXMLEvent;->values()[Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    array-length v1, v0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 51
    iget-object v4, v3, Lat/stefl/commons/lwxml/LWXMLEvent;->followingEvents:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v4

    const/4 v5, 0x1

    if-eq v4, v5, :cond_0

    goto :goto_1

    .line 53
    :cond_0
    iget-object v4, v3, Lat/stefl/commons/lwxml/LWXMLEvent;->followingEvents:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 54
    iget-boolean v4, v4, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue:Z

    iput-boolean v4, v3, Lat/stefl/commons/lwxml/LWXMLEvent;->hasFollowingValue:Z

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)V"
        }
    .end annotation

    .line 87
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 88
    iput-boolean p3, p0, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue:Z

    return-void
.end method

.method public static hasFollowingValue(Lat/stefl/commons/lwxml/LWXMLEvent;)Z
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 79
    :cond_0
    iget-boolean p0, p0, Lat/stefl/commons/lwxml/LWXMLEvent;->hasFollowingValue:Z

    return p0
.end method

.method public static hasValue(Lat/stefl/commons/lwxml/LWXMLEvent;)Z
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 74
    :cond_0
    iget-boolean p0, p0, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue:Z

    return p0
.end method

.method public static isEnding(Lat/stefl/commons/lwxml/LWXMLEvent;)Z
    .locals 1

    .line 63
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-static {p0, v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->isFollowingEvent(Lat/stefl/commons/lwxml/LWXMLEvent;Lat/stefl/commons/lwxml/LWXMLEvent;)Z

    move-result p0

    return p0
.end method

.method public static isFollowingEvent(Lat/stefl/commons/lwxml/LWXMLEvent;Lat/stefl/commons/lwxml/LWXMLEvent;)Z
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 69
    :cond_0
    iget-object p0, p0, Lat/stefl/commons/lwxml/LWXMLEvent;->followingEvents:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isStarting(Lat/stefl/commons/lwxml/LWXMLEvent;)Z
    .locals 1

    .line 59
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->START_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-static {v0, p0}, Lat/stefl/commons/lwxml/LWXMLEvent;->isFollowingEvent(Lat/stefl/commons/lwxml/LWXMLEvent;Lat/stefl/commons/lwxml/LWXMLEvent;)Z

    move-result p0

    return p0
.end method

.method private setFollowingEvents(Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lat/stefl/commons/lwxml/LWXMLEvent;",
            ">;)V"
        }
    .end annotation

    .line 92
    iput-object p1, p0, Lat/stefl/commons/lwxml/LWXMLEvent;->followingEvents:Ljava/util/Set;

    return-void
.end method

.method private varargs setFollowingEvents([Lat/stefl/commons/lwxml/LWXMLEvent;)V
    .locals 0

    .line 96
    invoke-static {p1}, Lat/stefl/commons/util/array/ArrayUtil;->toHashSet([Ljava/lang/Object;)Ljava/util/HashSet;

    move-result-object p1

    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->setFollowingEvents(Ljava/util/Set;)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 8
    const-class v0, Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object p0
.end method

.method public static values()[Lat/stefl/commons/lwxml/LWXMLEvent;
    .locals 1

    .line 8
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->$VALUES:[Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {v0}, [Lat/stefl/commons/lwxml/LWXMLEvent;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lat/stefl/commons/lwxml/LWXMLEvent;

    return-object v0
.end method


# virtual methods
.method public hasFollowingValue()Z
    .locals 1

    .line 120
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/LWXMLEvent;->hasFollowingValue:Z

    return v0
.end method

.method public hasValue()Z
    .locals 1

    .line 116
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue:Z

    return v0
.end method

.method public isEndElement()Z
    .locals 1

    .line 100
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_EMPTY_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eq p0, v0, :cond_1

    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public isEndingEvent()Z
    .locals 1

    .line 108
    invoke-static {p0}, Lat/stefl/commons/lwxml/LWXMLEvent;->isEnding(Lat/stefl/commons/lwxml/LWXMLEvent;)Z

    move-result v0

    return v0
.end method

.method public isFollowingEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)Z
    .locals 0

    .line 112
    invoke-static {p0, p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->isFollowingEvent(Lat/stefl/commons/lwxml/LWXMLEvent;Lat/stefl/commons/lwxml/LWXMLEvent;)Z

    move-result p1

    return p1
.end method

.method public isStartingEvent()Z
    .locals 1

    .line 104
    invoke-static {p0}, Lat/stefl/commons/lwxml/LWXMLEvent;->isStarting(Lat/stefl/commons/lwxml/LWXMLEvent;)Z

    move-result v0

    return v0
.end method
