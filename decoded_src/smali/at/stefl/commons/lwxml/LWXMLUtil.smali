.class public Lat/stefl/commons/lwxml/LWXMLUtil;
.super Ljava/lang/Object;
.source "LWXMLUtil.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 389
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static flush(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static flushBranch(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLBranchReader;

    invoke-direct {v0, p0}, Lat/stefl/commons/lwxml/reader/LWXMLBranchReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    invoke-static {v0}, Lat/stefl/commons/lwxml/LWXMLUtil;->flush(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    return-void
.end method

.method public static flushElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    invoke-direct {v0, p0}, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    invoke-static {v0}, Lat/stefl/commons/lwxml/LWXMLUtil;->flush(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    return-void
.end method

.method public static flushEmptyElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 102
    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->START_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 105
    :cond_0
    :goto_0
    sget-object v1, Lat/stefl/commons/lwxml/LWXMLUtil$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_3

    const/4 v2, 0x3

    if-eq v1, v2, :cond_3

    const/4 v2, 0x4

    if-eq v1, v2, :cond_2

    const/4 v2, 0x5

    if-eq v1, v2, :cond_2

    const/4 v2, 0x6

    if-ne v1, v2, :cond_1

    goto :goto_1

    .line 114
    :cond_1
    new-instance p0, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {p0, v0}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    throw p0

    .line 117
    :cond_2
    :goto_1
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    goto :goto_0

    :cond_3
    return-void
.end method

.method public static flushStartElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 123
    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->START_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 126
    :cond_0
    :goto_0
    sget-object v1, Lat/stefl/commons/lwxml/LWXMLUtil$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x4

    if-eq v1, v2, :cond_2

    const/4 v2, 0x5

    if-eq v1, v2, :cond_2

    const/4 p0, 0x6

    if-ne v1, p0, :cond_1

    return-void

    .line 133
    :cond_1
    new-instance p0, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {p0, v0}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    throw p0

    .line 136
    :cond_2
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    goto :goto_0
.end method

.method public static flushUntilEndElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->END_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-static {p0, v0, p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushUntilEventValue(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/LWXMLEvent;Ljava/lang/String;)V

    return-void
.end method

.method public static flushUntilEvent(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/LWXMLEvent;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 142
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 145
    :cond_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 146
    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eq v0, v1, :cond_1

    if-ne v0, p1, :cond_0

    return-void

    :cond_1
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0

    .line 142
    :cond_2
    new-instance p0, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    throw p0
.end method

.method public static flushUntilEventNumber(Lat/stefl/commons/lwxml/reader/LWXMLReader;J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    :cond_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 94
    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eq v0, v1, :cond_1

    .line 96
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->getCurrentEventNumber()J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-ltz v0, :cond_0

    return-void

    .line 94
    :cond_1
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static flushUntilEventValue(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/LWXMLEvent;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 154
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 157
    :cond_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 158
    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eq v0, v1, :cond_1

    if-ne v0, p1, :cond_0

    .line 160
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 158
    :cond_1
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0

    .line 154
    :cond_2
    new-instance p0, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    throw p0
.end method

.method public static flushUntilPath(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/path/LWXMLPath;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    .line 56
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v4

    .line 57
    sget-object v5, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eq v4, v5, :cond_7

    .line 59
    sget-object v5, Lat/stefl/commons/lwxml/LWXMLUtil$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v4}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v4

    aget v4, v5, v4

    const/4 v5, 0x1

    if-eq v4, v5, :cond_2

    const/4 v5, 0x2

    if-eq v4, v5, :cond_0

    const/4 v5, 0x3

    if-eq v4, v5, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v1, v1, -0x1

    if-gt v2, v1, :cond_1

    goto :goto_0

    .line 81
    :cond_1
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v4, v2, 0x1

    if-le v1, v4, :cond_3

    goto :goto_0

    .line 65
    :cond_3
    invoke-virtual {p1, v2}, Lat/stefl/commons/lwxml/path/LWXMLPath;->getNodeIdentifier(I)Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;

    move-result-object v5

    .line 66
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;->getElementName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    goto :goto_0

    .line 68
    :cond_4
    invoke-virtual {v5}, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;->getIndex()I

    move-result v5

    if-ge v3, v5, :cond_5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 74
    :cond_5
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/path/LWXMLPath;->getDepth()I

    move-result v2

    if-lt v4, v2, :cond_6

    return-void

    :cond_6
    move v3, v0

    move v2, v4

    goto :goto_0

    .line 57
    :cond_7
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static flushUntilPath(Ljava/io/InputStream;Lat/stefl/commons/lwxml/path/LWXMLPath;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-direct {v0, p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-static {v0, p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushUntilPath(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/path/LWXMLPath;)V

    return-void
.end method

.method public static flushUntilPath(Ljava/io/Reader;Lat/stefl/commons/lwxml/path/LWXMLPath;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-direct {v0, p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/Reader;)V

    invoke-static {v0, p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushUntilPath(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/path/LWXMLPath;)V

    return-void
.end method

.method public static flushUntilStartElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 166
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLEvent;->START_ELEMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-static {p0, v0, p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushUntilEventValue(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/LWXMLEvent;Ljava/lang/String;)V

    return-void
.end method

.method public static getBranchReader(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/path/LWXMLPath;)Lat/stefl/commons/lwxml/reader/LWXMLBranchReader;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 186
    invoke-static {p0, p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushUntilPath(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/path/LWXMLPath;)V

    .line 187
    new-instance p1, Lat/stefl/commons/lwxml/reader/LWXMLBranchReader;

    invoke-direct {p1, p0}, Lat/stefl/commons/lwxml/reader/LWXMLBranchReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    return-object p1
.end method

.method public static getBranchReader(Ljava/io/InputStream;Lat/stefl/commons/lwxml/path/LWXMLPath;)Lat/stefl/commons/lwxml/reader/LWXMLBranchReader;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 176
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-direct {v0, p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-static {v0, p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->getBranchReader(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/path/LWXMLPath;)Lat/stefl/commons/lwxml/reader/LWXMLBranchReader;

    move-result-object p0

    return-object p0
.end method

.method public static getBranchReader(Ljava/io/Reader;Lat/stefl/commons/lwxml/path/LWXMLPath;)Lat/stefl/commons/lwxml/reader/LWXMLBranchReader;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 181
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-direct {v0, p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/Reader;)V

    invoke-static {v0, p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->getBranchReader(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/path/LWXMLPath;)Lat/stefl/commons/lwxml/reader/LWXMLBranchReader;

    move-result-object p0

    return-object p0
.end method

.method public static isEmptyElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 376
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_ATTRIBUTE_LIST:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-eq v0, v1, :cond_0

    invoke-static {p0}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushStartElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 378
    :cond_0
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLUtil$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object p0

    invoke-virtual {p0}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static parseAllAttributeValues(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLReader;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 264
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 267
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v1

    .line 269
    sget-object v2, Lat/stefl/commons/lwxml/LWXMLUtil$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v1}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v1

    aget v1, v2, v1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_2

    const/4 v2, 0x7

    if-eq v1, v2, :cond_1

    goto :goto_0

    :cond_1
    return-object v0

    .line 271
    :cond_2
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 272
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readFollowingValue()Ljava/lang/String;

    move-result-object v1

    .line 271
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public static parseAllAttributeValues(Ljava/io/InputStream;Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 254
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-direct {v0, p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-static {v0, p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->parseAllAttributeValues(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static parseAllAttributeValues(Ljava/io/Reader;Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/Reader;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 259
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-direct {v0, p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/Reader;)V

    invoke-static {v0, p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->parseAllAttributeValues(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static parseAllAttributes(Lat/stefl/commons/lwxml/reader/LWXMLReader;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLReader;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 284
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 287
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v1

    .line 289
    sget-object v2, Lat/stefl/commons/lwxml/LWXMLUtil$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v1}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/4 v3, 0x4

    if-eq v2, v3, :cond_1

    const/4 p0, 0x6

    if-ne v2, p0, :cond_0

    return-object v0

    .line 296
    :cond_0
    new-instance p0, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {p0, v1}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    throw p0

    .line 291
    :cond_1
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readFollowingValue()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public static parseAttributeValue(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/path/LWXMLPath;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 204
    invoke-static {p0, p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushUntilPath(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/path/LWXMLPath;)V

    .line 207
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object p1

    .line 209
    sget-object v0, Lat/stefl/commons/lwxml/LWXMLUtil$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x6

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return-object p0

    .line 211
    :cond_1
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    .line 212
    :cond_2
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readFollowingValue()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parseAttributeValue(Ljava/io/InputStream;Lat/stefl/commons/lwxml/path/LWXMLPath;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 192
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-direct {v0, p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-static {v0, p1, p2}, Lat/stefl/commons/lwxml/LWXMLUtil;->parseAttributeValue(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/path/LWXMLPath;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parseAttributeValue(Ljava/io/Reader;Lat/stefl/commons/lwxml/path/LWXMLPath;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 198
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-direct {v0, p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/Reader;)V

    invoke-static {v0, p1, p2}, Lat/stefl/commons/lwxml/LWXMLUtil;->parseAttributeValue(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/path/LWXMLPath;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parseAttributes(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/io/StreamableStringSet;)Ljava/util/HashMap;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLReader;",
            "Lat/stefl/commons/io/StreamableStringSet;",
            ")",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 350
    new-instance v0, Ljava/util/HashMap;

    .line 351
    invoke-virtual {p1}, Lat/stefl/commons/io/StreamableStringSet;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 352
    invoke-static {p0, p1, v0}, Lat/stefl/commons/lwxml/LWXMLUtil;->parseAttributes(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/io/StreamableStringSet;Ljava/util/Map;)V

    return-object v0
.end method

.method public static parseAttributes(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/io/StreamableStringMap;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLReader;",
            "Lat/stefl/commons/io/StreamableStringMap<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 329
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v1

    .line 331
    sget-object v2, Lat/stefl/commons/lwxml/LWXMLUtil$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v1}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/4 v3, 0x4

    if-eq v2, v3, :cond_2

    const/4 v3, 0x5

    if-eq v2, v3, :cond_0

    const/4 p0, 0x6

    if-ne v2, p0, :cond_1

    goto :goto_1

    .line 343
    :cond_1
    new-instance p0, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {p0, v1}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    throw p0

    .line 333
    :cond_2
    invoke-virtual {p1, p0}, Lat/stefl/commons/io/StreamableStringMap;->match(Ljava/io/Reader;)Lat/stefl/commons/util/collection/OrderedPair;

    move-result-object v1

    if-nez v1, :cond_3

    goto :goto_0

    .line 336
    :cond_3
    invoke-virtual {v1}, Lat/stefl/commons/util/collection/OrderedPair;->getElement1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readFollowingValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lat/stefl/commons/io/StreamableStringMap;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    .line 337
    invoke-virtual {p1}, Lat/stefl/commons/io/StreamableStringMap;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    :goto_1
    return-void
.end method

.method public static parseAttributes(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/io/StreamableStringSet;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLReader;",
            "Lat/stefl/commons/io/StreamableStringSet;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 305
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 307
    sget-object v1, Lat/stefl/commons/lwxml/LWXMLUtil$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x4

    if-eq v1, v2, :cond_2

    const/4 v2, 0x5

    if-eq v1, v2, :cond_0

    const/4 p0, 0x6

    if-ne v1, p0, :cond_1

    goto :goto_1

    .line 319
    :cond_1
    new-instance p0, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {p0, v0}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    throw p0

    .line 309
    :cond_2
    invoke-virtual {p1, p0}, Lat/stefl/commons/io/StreamableStringSet;->match(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 312
    :cond_3
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readFollowingValue()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 313
    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v0

    invoke-virtual {p1}, Lat/stefl/commons/io/StreamableStringSet;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    :goto_1
    return-void
.end method

.method public static parseFirstAttributeValue(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 238
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 240
    sget-object v1, Lat/stefl/commons/lwxml/LWXMLUtil$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0

    .line 242
    :cond_2
    invoke-static {p0, p1}, Lat/stefl/commons/io/CharStreamUtil;->matchChars(Ljava/io/Reader;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 243
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readFollowingValue()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parseFirstAttributeValue(Ljava/io/InputStream;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 225
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-direct {v0, p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-static {v0, p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->parseFirstAttributeValue(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parseFirstAttributeValue(Ljava/io/Reader;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-direct {v0, p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/Reader;)V

    invoke-static {v0, p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->parseFirstAttributeValue(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parseSingleAttribute(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 359
    :cond_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 361
    sget-object v1, Lat/stefl/commons/lwxml/LWXMLUtil$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x4

    if-eq v1, v2, :cond_2

    const/4 v2, 0x5

    if-eq v1, v2, :cond_0

    const/4 p0, 0x6

    if-ne v1, p0, :cond_1

    const/4 p0, 0x0

    return-object p0

    .line 370
    :cond_1
    new-instance p0, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {p0, v0}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    throw p0

    .line 363
    :cond_2
    invoke-static {p0, p1}, Lat/stefl/commons/io/CharStreamUtil;->matchChars(Ljava/io/Reader;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 364
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readFollowingValue()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
