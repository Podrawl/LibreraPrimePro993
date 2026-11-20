.class public Lcom/foobnix/hypen/DefaultHyphenator;
.super Ljava/lang/Object;
.source "DefaultHyphenator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;
    }
.end annotation


# instance fields
.field isErrorPattern:Z

.field private leftMin:I

.field public pattern:Lcom/foobnix/hypen/HyphenPattern;

.field private rightMin:I

.field private trie:Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;


# direct methods
.method public constructor <init>(Lcom/foobnix/hypen/HyphenPattern;)V
    .locals 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 54
    iput-boolean v0, p0, Lcom/foobnix/hypen/DefaultHyphenator;->isErrorPattern:Z

    .line 60
    iput-object p1, p0, Lcom/foobnix/hypen/DefaultHyphenator;->pattern:Lcom/foobnix/hypen/HyphenPattern;

    .line 61
    sget-object v1, Lcom/foobnix/hypen/HyphenPattern;->error:Lcom/foobnix/hypen/HyphenPattern;

    if-ne p1, v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    iput-boolean v0, p0, Lcom/foobnix/hypen/DefaultHyphenator;->isErrorPattern:Z

    .line 62
    iget-object v0, p1, Lcom/foobnix/hypen/HyphenPattern;->patternObject:Ljava/util/Map;

    invoke-direct {p0, v0}, Lcom/foobnix/hypen/DefaultHyphenator;->createTrie(Ljava/util/Map;)Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/hypen/DefaultHyphenator;->trie:Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;

    .line 63
    iget v0, p1, Lcom/foobnix/hypen/HyphenPattern;->leftMin:I

    iput v0, p0, Lcom/foobnix/hypen/DefaultHyphenator;->leftMin:I

    .line 64
    iget p1, p1, Lcom/foobnix/hypen/HyphenPattern;->rightMin:I

    iput p1, p0, Lcom/foobnix/hypen/DefaultHyphenator;->rightMin:I

    return-void
.end method

.method private createTrie(Ljava/util/Map;)Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;"
        }
    .end annotation

    .line 69
    iget-boolean v0, p0, Lcom/foobnix/hypen/DefaultHyphenator;->isErrorPattern:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 73
    :cond_0
    new-instance v0, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;

    invoke-direct {v0, p0, v1}, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;-><init>(Lcom/foobnix/hypen/DefaultHyphenator;Lcom/foobnix/hypen/DefaultHyphenator-IA;)V

    .line 75
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 76
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 77
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 79
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    div-int/2addr v4, v3

    const/4 v5, 0x0

    move v6, v5

    :cond_2
    if-ge v6, v4, :cond_1

    mul-int v7, v6, v3

    add-int/lit8 v6, v6, 0x1

    mul-int v8, v6, v3

    .line 81
    invoke-virtual {v2, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    move-object v9, v0

    move v8, v5

    .line 84
    :goto_0
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v8, v10, :cond_5

    .line 85
    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v10

    .line 86
    invoke-static {v10}, Ljava/lang/Character;->isDigit(C)Z

    move-result v10

    if-eqz v10, :cond_3

    goto :goto_1

    .line 89
    :cond_3
    invoke-virtual {v7, v8}, Ljava/lang/String;->codePointAt(I)I

    move-result v10

    .line 90
    iget-object v11, v9, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;->codePoint:Ljava/util/Map;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-nez v11, :cond_4

    .line 91
    iget-object v11, v9, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;->codePoint:Ljava/util/Map;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v13, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;

    invoke-direct {v13, p0, v1}, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;-><init>(Lcom/foobnix/hypen/DefaultHyphenator;Lcom/foobnix/hypen/DefaultHyphenator-IA;)V

    invoke-interface {v11, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    :cond_4
    iget-object v9, v9, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;->codePoint:Ljava/util/Map;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;

    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 96
    :cond_5
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const/4 v10, -0x1

    move v11, v5

    move v12, v10

    .line 98
    :goto_2
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v11, v13, :cond_a

    .line 99
    invoke-virtual {v7, v11}, Ljava/lang/String;->charAt(I)C

    move-result v13

    invoke-static {v13}, Ljava/lang/Character;->isDigit(C)Z

    move-result v13

    if-eqz v13, :cond_7

    if-gez v12, :cond_6

    move v12, v11

    .line 103
    :cond_6
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v13

    add-int/lit8 v13, v13, -0x1

    if-ne v11, v13, :cond_9

    .line 105
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v13

    invoke-virtual {v7, v12, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    .line 106
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v8, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_7
    if-ltz v12, :cond_8

    .line 110
    invoke-virtual {v7, v12, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    .line 111
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v8, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v12, v10

    goto :goto_3

    .line 114
    :cond_8
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v8, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    :goto_3
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 117
    :cond_a
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v7

    new-array v7, v7, [I

    iput-object v7, v9, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;->points:[I

    move v7, v5

    .line 118
    :goto_4
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v10

    if-ge v7, v10, :cond_2

    .line 119
    iget-object v10, v9, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;->points:[I

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    aput v11, v10, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_b
    return-object v0
.end method


# virtual methods
.method public hyphenate(Ljava/lang/String;)Ljava/util/List;
    .locals 16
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

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 128
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 129
    iget-boolean v3, v0, Lcom/foobnix/hypen/DefaultHyphenator;->isErrorPattern:Z

    if-eqz v3, :cond_0

    .line 130
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v2

    .line 134
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 135
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 137
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    .line 139
    new-array v5, v4, [I

    .line 140
    new-array v6, v4, [I

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    if-ge v8, v4, :cond_1

    .line 142
    aput v7, v5, v8

    .line 143
    invoke-virtual {v3, v8}, Ljava/lang/String;->codePointAt(I)I

    move-result v9

    aput v9, v6, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 146
    :cond_1
    iget-object v3, v0, Lcom/foobnix/hypen/DefaultHyphenator;->trie:Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;

    move v8, v7

    :goto_1
    if-ge v8, v4, :cond_4

    move-object v10, v3

    move v9, v8

    :goto_2
    if-ge v9, v4, :cond_3

    .line 151
    iget-object v10, v10, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;->codePoint:Ljava/util/Map;

    aget v11, v6, v9

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;

    if-eqz v10, :cond_3

    .line 153
    iget-object v11, v10, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;->points:[I

    if-eqz v11, :cond_2

    .line 155
    array-length v12, v11

    move v13, v7

    :goto_3
    if-ge v13, v12, :cond_2

    add-int v14, v8, v13

    .line 156
    aget v15, v5, v14

    aget v7, v11, v13

    invoke-static {v15, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    aput v7, v5, v14

    add-int/lit8 v13, v13, 0x1

    const/4 v7, 0x0

    goto :goto_3

    :cond_2
    add-int/lit8 v9, v9, 0x1

    const/4 v7, 0x0

    goto :goto_2

    :cond_3
    add-int/lit8 v8, v8, 0x1

    const/4 v7, 0x0

    goto :goto_1

    :cond_4
    const/4 v3, 0x1

    move v6, v3

    move v7, v6

    :goto_4
    add-int/lit8 v8, v4, -0x1

    if-ge v6, v8, :cond_6

    .line 167
    iget v8, v0, Lcom/foobnix/hypen/DefaultHyphenator;->leftMin:I

    if-le v6, v8, :cond_5

    iget v8, v0, Lcom/foobnix/hypen/DefaultHyphenator;->rightMin:I

    sub-int v8, v4, v8

    if-ge v6, v8, :cond_5

    aget v8, v5, v6

    rem-int/lit8 v8, v8, 0x2

    if-lez v8, :cond_5

    .line 168
    invoke-virtual {v1, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v7, v6

    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 172
    :cond_6
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v3

    if-ge v7, v4, :cond_7

    .line 173
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-virtual {v1, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    return-object v2
.end method

.method public hyphenate(Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 179
    iget-boolean v3, v0, Lcom/foobnix/hypen/DefaultHyphenator;->isErrorPattern:Z

    if-eqz v3, :cond_0

    .line 180
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    .line 184
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 185
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 187
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    .line 189
    new-array v5, v4, [I

    .line 190
    new-array v6, v4, [I

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    if-ge v8, v4, :cond_1

    .line 192
    aput v7, v5, v8

    .line 193
    invoke-virtual {v3, v8}, Ljava/lang/String;->codePointAt(I)I

    move-result v9

    aput v9, v6, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 196
    :cond_1
    iget-object v3, v0, Lcom/foobnix/hypen/DefaultHyphenator;->trie:Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;

    move v8, v7

    :goto_1
    if-ge v8, v4, :cond_4

    move-object v10, v3

    move v9, v8

    :goto_2
    if-ge v9, v4, :cond_3

    .line 201
    iget-object v10, v10, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;->codePoint:Ljava/util/Map;

    aget v11, v6, v9

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;

    if-eqz v10, :cond_3

    .line 203
    iget-object v11, v10, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;->points:[I

    if-eqz v11, :cond_2

    .line 205
    array-length v12, v11

    move v13, v7

    :goto_3
    if-ge v13, v12, :cond_2

    add-int v14, v8, v13

    .line 206
    aget v15, v5, v14

    aget v7, v11, v13

    invoke-static {v15, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    aput v7, v5, v14

    add-int/lit8 v13, v13, 0x1

    const/4 v7, 0x0

    goto :goto_3

    :cond_2
    add-int/lit8 v9, v9, 0x1

    const/4 v7, 0x0

    goto :goto_2

    :cond_3
    add-int/lit8 v8, v8, 0x1

    const/4 v7, 0x0

    goto :goto_1

    :cond_4
    const/4 v3, 0x1

    move v6, v3

    move v7, v6

    :goto_4
    add-int/lit8 v8, v4, -0x1

    if-ge v6, v8, :cond_6

    .line 217
    iget v8, v0, Lcom/foobnix/hypen/DefaultHyphenator;->leftMin:I

    if-le v6, v8, :cond_5

    iget v8, v0, Lcom/foobnix/hypen/DefaultHyphenator;->rightMin:I

    sub-int v8, v4, v8

    if-ge v6, v8, :cond_5

    aget v8, v5, v6

    rem-int/lit8 v8, v8, 0x2

    if-lez v8, :cond_5

    .line 218
    invoke-virtual {v1, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 219
    invoke-virtual/range {p2 .. p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v7, v6

    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 223
    :cond_6
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v3

    if-ge v7, v4, :cond_7

    .line 224
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-virtual {v1, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    return-void
.end method
