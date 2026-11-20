.class public Lat/stefl/commons/lwxml/LWXMLConstants;
.super Ljava/lang/Object;
.source "LWXMLConstants.java"


# static fields
.field public static final NEW_LINE:Ljava/lang/String; = "\n"

.field public static final WHITESPACE_SET:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Character;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    .line 13
    new-array v0, v0, [C

    fill-array-data v0, :array_0

    .line 14
    invoke-static {v0}, Lat/stefl/commons/util/array/ArrayUtil;->toHashSet([C)Ljava/util/HashSet;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lat/stefl/commons/lwxml/LWXMLConstants;->WHITESPACE_SET:Ljava/util/Set;

    return-void

    nop

    :array_0
    .array-data 2
        0x20s
        0x9s
        0xds
        0xas
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isCharacter(C)Z
    .locals 2

    .line 43
    invoke-static {p0}, Lat/stefl/commons/lwxml/LWXMLConstants;->isWhitespace(C)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x20

    if-le p0, v0, :cond_1

    const v0, 0xd7ff

    if-gt p0, v0, :cond_1

    return v1

    :cond_1
    const v0, 0xe000

    if-lt p0, v0, :cond_2

    const v0, 0xfffd

    if-gt p0, v0, :cond_2

    return v1

    :cond_2
    const/high16 v0, 0x10000

    if-lt p0, v0, :cond_3

    const v0, 0x10ffff

    if-gt p0, v0, :cond_3

    return v1

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public static isWhitespace(C)Z
    .locals 1

    const/16 v0, 0x9

    if-eq p0, v0, :cond_0

    const/16 v0, 0xa

    if-eq p0, v0, :cond_0

    const/16 v0, 0xd

    if-eq p0, v0, :cond_0

    const/16 v0, 0x20

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isWhitespace(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    .line 33
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 34
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 35
    invoke-static {v2}, Lat/stefl/commons/lwxml/LWXMLConstants;->isWhitespace(C)Z

    move-result v2

    if-nez v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method
