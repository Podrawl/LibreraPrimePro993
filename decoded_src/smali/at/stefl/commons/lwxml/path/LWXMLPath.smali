.class public Lat/stefl/commons/lwxml/path/LWXMLPath;
.super Ljava/lang/Object;
.source "LWXMLPath.java"


# static fields
.field private static final NODE_SEPARATOR:Ljava/lang/String; = "/"

.field private static final PATTERN:Ljava/util/regex/Pattern;


# instance fields
.field private final nodeIdentifierList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    const-string v0, "(.+?)(\\[(.+)\\])?$"

    .line 13
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lat/stefl/commons/lwxml/path/LWXMLPath;->PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/lwxml/path/LWXMLPath;Lat/stefl/commons/lwxml/path/LWXMLPath;)V
    .locals 3

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/path/LWXMLPath;->getDepth()I

    move-result v1

    .line 47
    invoke-virtual {p2}, Lat/stefl/commons/lwxml/path/LWXMLPath;->getDepth()I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lat/stefl/commons/lwxml/path/LWXMLPath;->nodeIdentifierList:Ljava/util/List;

    .line 49
    iget-object p1, p1, Lat/stefl/commons/lwxml/path/LWXMLPath;->nodeIdentifierList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 50
    iget-object p1, p2, Lat/stefl/commons/lwxml/path/LWXMLPath;->nodeIdentifierList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/lwxml/path/LWXMLPath;Ljava/lang/String;)V
    .locals 1

    .line 54
    new-instance v0, Lat/stefl/commons/lwxml/path/LWXMLPath;

    invoke-direct {v0, p2}, Lat/stefl/commons/lwxml/path/LWXMLPath;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1, v0}, Lat/stefl/commons/lwxml/path/LWXMLPath;-><init>(Lat/stefl/commons/lwxml/path/LWXMLPath;Lat/stefl/commons/lwxml/path/LWXMLPath;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 7

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/lwxml/path/LWXMLPath;->nodeIdentifierList:Ljava/util/List;

    .line 30
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    aget-object v3, p1, v2

    .line 31
    sget-object v4, Lat/stefl/commons/lwxml/path/LWXMLPath;->PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 33
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v4, 0x1

    .line 36
    invoke-virtual {v3, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x3

    .line 37
    invoke-virtual {v3, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_0

    move v3, v1

    goto :goto_1

    .line 38
    :cond_0
    invoke-virtual {v3, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 39
    :goto_1
    new-instance v5, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;

    invoke-direct {v5, v4, v3}, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;-><init>(Ljava/lang/String;I)V

    .line 41
    iget-object v3, p0, Lat/stefl/commons/lwxml/path/LWXMLPath;->nodeIdentifierList:Ljava/util/List;

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 33
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "invalid syntax"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;",
            ">;)V"
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lat/stefl/commons/lwxml/path/LWXMLPath;->nodeIdentifierList:Ljava/util/List;

    return-void
.end method

.method private constructor <init>(Ljava/util/List;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;",
            ">;Z)V"
        }
    .end annotation

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lat/stefl/commons/lwxml/path/LWXMLPath;->nodeIdentifierList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public append(Lat/stefl/commons/lwxml/path/LWXMLPath;)Lat/stefl/commons/lwxml/path/LWXMLPath;
    .locals 1

    .line 98
    new-instance v0, Lat/stefl/commons/lwxml/path/LWXMLPath;

    invoke-direct {v0, p0, p1}, Lat/stefl/commons/lwxml/path/LWXMLPath;-><init>(Lat/stefl/commons/lwxml/path/LWXMLPath;Lat/stefl/commons/lwxml/path/LWXMLPath;)V

    return-object v0
.end method

.method public endsWith(Lat/stefl/commons/lwxml/path/LWXMLPath;)Z
    .locals 4

    .line 128
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/path/LWXMLPath;->getDepth()I

    move-result v0

    invoke-virtual {p0}, Lat/stefl/commons/lwxml/path/LWXMLPath;->getDepth()I

    move-result v1

    if-gt v0, v1, :cond_2

    const/4 v0, 0x1

    move v1, v0

    .line 131
    :goto_0
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/path/LWXMLPath;->getDepth()I

    move-result v2

    if-gt v1, v2, :cond_1

    .line 132
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/path/LWXMLPath;->getDepth()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {p0, v2}, Lat/stefl/commons/lwxml/path/LWXMLPath;->getNodeIdentifier(I)Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;

    move-result-object v2

    .line 133
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/path/LWXMLPath;->getDepth()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-virtual {p1, v3}, Lat/stefl/commons/lwxml/path/LWXMLPath;->getNodeIdentifier(I)Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;

    move-result-object v3

    .line 132
    invoke-virtual {v2, v3}, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0

    .line 128
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "the argument is too big"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 74
    :cond_1
    instance-of v1, p1, Lat/stefl/commons/lwxml/path/LWXMLPath;

    if-nez v1, :cond_2

    return v0

    .line 75
    :cond_2
    check-cast p1, Lat/stefl/commons/lwxml/path/LWXMLPath;

    .line 77
    iget-object v0, p0, Lat/stefl/commons/lwxml/path/LWXMLPath;->nodeIdentifierList:Ljava/util/List;

    iget-object p1, p1, Lat/stefl/commons/lwxml/path/LWXMLPath;->nodeIdentifierList:Ljava/util/List;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getDepth()I
    .locals 1

    .line 86
    iget-object v0, p0, Lat/stefl/commons/lwxml/path/LWXMLPath;->nodeIdentifierList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getNodeIdentifier(I)Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;
    .locals 1

    .line 90
    iget-object v0, p0, Lat/stefl/commons/lwxml/path/LWXMLPath;->nodeIdentifierList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;

    return-object p1
.end method

.method public getNodeIdentifierList()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;",
            ">;"
        }
    .end annotation

    .line 94
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lat/stefl/commons/lwxml/path/LWXMLPath;->nodeIdentifierList:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 82
    iget-object v0, p0, Lat/stefl/commons/lwxml/path/LWXMLPath;->nodeIdentifierList:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public startsWith(Lat/stefl/commons/lwxml/path/LWXMLPath;)Z
    .locals 4

    .line 117
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/path/LWXMLPath;->getDepth()I

    move-result v0

    invoke-virtual {p0}, Lat/stefl/commons/lwxml/path/LWXMLPath;->getDepth()I

    move-result v1

    if-gt v0, v1, :cond_2

    const/4 v0, 0x0

    move v1, v0

    .line 120
    :goto_0
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/path/LWXMLPath;->getDepth()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 121
    invoke-virtual {p0, v1}, Lat/stefl/commons/lwxml/path/LWXMLPath;->getNodeIdentifier(I)Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;

    move-result-object v2

    invoke-virtual {p1, v1}, Lat/stefl/commons/lwxml/path/LWXMLPath;->getNodeIdentifier(I)Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;

    move-result-object v3

    invoke-virtual {v2, v3}, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1

    .line 117
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "the argument is too big"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public subPath(I)Lat/stefl/commons/lwxml/path/LWXMLPath;
    .locals 1

    .line 102
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/path/LWXMLPath;->getDepth()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lat/stefl/commons/lwxml/path/LWXMLPath;->subPath(II)Lat/stefl/commons/lwxml/path/LWXMLPath;

    move-result-object p1

    return-object p1
.end method

.method public subPath(II)Lat/stefl/commons/lwxml/path/LWXMLPath;
    .locals 2

    .line 106
    const-string v0, "start cannot be less than 0"

    if-ltz p1, :cond_2

    if-ltz p2, :cond_1

    if-gt p1, p2, :cond_0

    .line 113
    new-instance v0, Lat/stefl/commons/lwxml/path/LWXMLPath;

    iget-object v1, p0, Lat/stefl/commons/lwxml/path/LWXMLPath;->nodeIdentifierList:Ljava/util/List;

    invoke-interface {v1, p1, p2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x1

    invoke-direct {v0, p1, p2}, Lat/stefl/commons/lwxml/path/LWXMLPath;-><init>(Ljava/util/List;Z)V

    return-object v0

    .line 110
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "end must be greater than start"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 108
    :cond_1
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1, v0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 106
    :cond_2
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1, v0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 61
    iget-object v1, p0, Lat/stefl/commons/lwxml/path/LWXMLPath;->nodeIdentifierList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;

    .line 62
    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 66
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
