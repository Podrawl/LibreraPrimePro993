.class public Lorg/emdev/utils/collections/SymbolTree;
.super Ljava/lang/Object;
.source "SymbolTree.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/emdev/utils/collections/SymbolTree$Node;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final root:Lorg/emdev/utils/collections/SymbolTree$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/emdev/utils/collections/SymbolTree$Node<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    new-instance v0, Lorg/emdev/utils/collections/SymbolTree$Node;

    invoke-direct {v0}, Lorg/emdev/utils/collections/SymbolTree$Node;-><init>()V

    iput-object v0, p0, Lorg/emdev/utils/collections/SymbolTree;->root:Lorg/emdev/utils/collections/SymbolTree$Node;

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 9
    invoke-virtual {p2}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p0, p1, v0, v1, p2}, Lorg/emdev/utils/collections/SymbolTree;->add(Ljava/lang/Object;[CII)V

    return-void
.end method

.method public add(Ljava/lang/Object;[CII)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;[CII)V"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p0

    move/from16 v3, p4

    .line 13
    iget-object v4, v2, Lorg/emdev/utils/collections/SymbolTree;->root:Lorg/emdev/utils/collections/SymbolTree$Node;

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v3, :cond_9

    add-int v7, p3, v6

    .line 15
    aget-char v8, v1, v7

    .line 16
    iget-object v9, v4, Lorg/emdev/utils/collections/SymbolTree$Node;->children:Landroid/util/SparseArray;

    const/16 v10, 0x8

    if-nez v9, :cond_0

    .line 17
    new-instance v9, Landroid/util/SparseArray;

    invoke-direct {v9, v10}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v9, v4, Lorg/emdev/utils/collections/SymbolTree$Node;->children:Landroid/util/SparseArray;

    .line 20
    :cond_0
    iget-object v9, v4, Lorg/emdev/utils/collections/SymbolTree$Node;->children:Landroid/util/SparseArray;

    invoke-virtual {v9, v8}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/emdev/utils/collections/SymbolTree$Node;

    if-nez v9, :cond_1

    .line 22
    new-instance v5, Lorg/emdev/utils/collections/SymbolTree$Node;

    invoke-direct {v5}, Lorg/emdev/utils/collections/SymbolTree$Node;-><init>()V

    .line 23
    iput-object v1, v5, Lorg/emdev/utils/collections/SymbolTree$Node;->ch:[C

    add-int/lit8 v7, v7, 0x1

    .line 24
    iput v7, v5, Lorg/emdev/utils/collections/SymbolTree$Node;->start:I

    sub-int v1, v3, v6

    add-int/lit8 v1, v1, -0x1

    .line 25
    iput v1, v5, Lorg/emdev/utils/collections/SymbolTree$Node;->length:I

    .line 26
    iput-object v0, v5, Lorg/emdev/utils/collections/SymbolTree$Node;->value:Ljava/lang/Object;

    .line 27
    iget-object v0, v4, Lorg/emdev/utils/collections/SymbolTree$Node;->children:Landroid/util/SparseArray;

    invoke-virtual {v0, v8, v5}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    return-void

    .line 31
    :cond_1
    iget v11, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->length:I

    if-nez v11, :cond_2

    add-int/lit8 v6, v6, 0x1

    :goto_1
    move-object v4, v9

    goto :goto_0

    :cond_2
    sub-int v11, v3, v6

    add-int/lit8 v11, v11, -0x1

    if-gtz v11, :cond_3

    .line 39
    new-instance v1, Lorg/emdev/utils/collections/SymbolTree$Node;

    invoke-direct {v1}, Lorg/emdev/utils/collections/SymbolTree$Node;-><init>()V

    .line 40
    iget-object v3, v4, Lorg/emdev/utils/collections/SymbolTree$Node;->children:Landroid/util/SparseArray;

    invoke-virtual {v3, v8, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 42
    new-instance v3, Landroid/util/SparseArray;

    invoke-direct {v3, v10}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v3, v1, Lorg/emdev/utils/collections/SymbolTree$Node;->children:Landroid/util/SparseArray;

    .line 43
    iget-object v3, v1, Lorg/emdev/utils/collections/SymbolTree$Node;->children:Landroid/util/SparseArray;

    iget-object v4, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->ch:[C

    iget v5, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->start:I

    aget-char v4, v4, v5

    invoke-virtual {v3, v4, v9}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 45
    iget v3, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->start:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->start:I

    .line 46
    iget v3, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->length:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->length:I

    .line 48
    iput-object v0, v1, Lorg/emdev/utils/collections/SymbolTree$Node;->value:Ljava/lang/Object;

    return-void

    .line 54
    :cond_3
    iget v12, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->length:I

    invoke-static {v12, v11}, Ljava/lang/Math;->min(II)I

    move-result v12

    move v13, v5

    :goto_2
    if-ge v13, v12, :cond_5

    .line 55
    iget-object v14, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->ch:[C

    iget v15, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->start:I

    add-int/2addr v15, v13

    aget-char v14, v14, v15

    add-int/lit8 v15, v7, 0x1

    add-int/2addr v15, v13

    aget-char v15, v1, v15

    if-eq v14, v15, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    .line 60
    :cond_5
    :goto_3
    iget v7, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->length:I

    if-ne v13, v7, :cond_6

    add-int/lit8 v13, v13, 0x1

    add-int/2addr v6, v13

    goto :goto_1

    :cond_6
    if-lez v13, :cond_8

    .line 65
    new-instance v7, Lorg/emdev/utils/collections/SymbolTree$Node;

    invoke-direct {v7}, Lorg/emdev/utils/collections/SymbolTree$Node;-><init>()V

    .line 66
    iget-object v4, v4, Lorg/emdev/utils/collections/SymbolTree$Node;->children:Landroid/util/SparseArray;

    invoke-virtual {v4, v8, v7}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 68
    iget-object v4, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->ch:[C

    iput-object v4, v7, Lorg/emdev/utils/collections/SymbolTree$Node;->ch:[C

    .line 69
    iget v4, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->start:I

    iput v4, v7, Lorg/emdev/utils/collections/SymbolTree$Node;->start:I

    .line 70
    iput v13, v7, Lorg/emdev/utils/collections/SymbolTree$Node;->length:I

    const/4 v4, 0x0

    .line 71
    iput-object v4, v7, Lorg/emdev/utils/collections/SymbolTree$Node;->value:Ljava/lang/Object;

    .line 72
    new-instance v4, Landroid/util/SparseArray;

    invoke-direct {v4, v10}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v4, v7, Lorg/emdev/utils/collections/SymbolTree$Node;->children:Landroid/util/SparseArray;

    .line 73
    iget-object v4, v7, Lorg/emdev/utils/collections/SymbolTree$Node;->children:Landroid/util/SparseArray;

    iget-object v8, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->ch:[C

    iget v10, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->start:I

    add-int/2addr v10, v13

    aget-char v8, v8, v10

    invoke-virtual {v4, v8, v9}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 75
    iget v4, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->start:I

    add-int/lit8 v8, v13, 0x1

    add-int/2addr v4, v8

    iput v4, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->start:I

    .line 76
    iget v4, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->length:I

    sub-int/2addr v4, v8

    iput v4, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->length:I

    if-ne v11, v13, :cond_7

    .line 79
    iput-object v0, v7, Lorg/emdev/utils/collections/SymbolTree$Node;->value:Ljava/lang/Object;

    return-void

    :cond_7
    add-int/2addr v6, v8

    goto :goto_4

    .line 88
    :cond_8
    new-instance v7, Lorg/emdev/utils/collections/SymbolTree$Node;

    invoke-direct {v7}, Lorg/emdev/utils/collections/SymbolTree$Node;-><init>()V

    .line 89
    iget-object v4, v4, Lorg/emdev/utils/collections/SymbolTree$Node;->children:Landroid/util/SparseArray;

    invoke-virtual {v4, v8, v7}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 91
    new-instance v4, Landroid/util/SparseArray;

    invoke-direct {v4, v10}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v4, v7, Lorg/emdev/utils/collections/SymbolTree$Node;->children:Landroid/util/SparseArray;

    .line 92
    iget-object v4, v7, Lorg/emdev/utils/collections/SymbolTree$Node;->children:Landroid/util/SparseArray;

    iget-object v8, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->ch:[C

    iget v10, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->start:I

    aget-char v8, v8, v10

    invoke-virtual {v4, v8, v9}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 94
    iget v4, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->start:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->start:I

    .line 95
    iget v4, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->length:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v9, Lorg/emdev/utils/collections/SymbolTree$Node;->length:I

    add-int/lit8 v6, v6, 0x1

    :goto_4
    move-object v4, v7

    goto/16 :goto_0

    :cond_9
    return-void
.end method

.method public clear()V
    .locals 0

    return-void
.end method

.method public get(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TE;"
        }
    .end annotation

    .line 105
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, v0, v1, p1}, Lorg/emdev/utils/collections/SymbolTree;->get([CII)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public get([CII)Ljava/lang/Object;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([CII)TE;"
        }
    .end annotation

    .line 109
    iget-object v0, p0, Lorg/emdev/utils/collections/SymbolTree;->root:Lorg/emdev/utils/collections/SymbolTree$Node;

    const/4 v1, 0x0

    move v2, v1

    :cond_0
    :goto_0
    const/4 v3, 0x0

    if-ge v2, p3, :cond_9

    .line 111
    iget-object v4, v0, Lorg/emdev/utils/collections/SymbolTree$Node;->children:Landroid/util/SparseArray;

    if-nez v4, :cond_1

    return-object v3

    :cond_1
    add-int v4, p2, v2

    .line 114
    aget-char v5, p1, v4

    .line 115
    iget-object v0, v0, Lorg/emdev/utils/collections/SymbolTree$Node;->children:Landroid/util/SparseArray;

    invoke-virtual {v0, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/emdev/utils/collections/SymbolTree$Node;

    if-nez v0, :cond_2

    return-object v3

    :cond_2
    sub-int v5, p3, v2

    add-int/lit8 v5, v5, -0x1

    .line 120
    iget v6, v0, Lorg/emdev/utils/collections/SymbolTree$Node;->length:I

    if-nez v6, :cond_4

    if-nez v5, :cond_3

    .line 122
    iget-object p1, v0, Lorg/emdev/utils/collections/SymbolTree$Node;->value:Ljava/lang/Object;

    return-object p1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 129
    :cond_4
    iget v6, v0, Lorg/emdev/utils/collections/SymbolTree$Node;->length:I

    if-le v6, v5, :cond_5

    return-object v3

    .line 132
    :cond_5
    iget v6, v0, Lorg/emdev/utils/collections/SymbolTree$Node;->length:I

    if-gt v6, v5, :cond_0

    move v6, v1

    .line 133
    :goto_1
    iget v7, v0, Lorg/emdev/utils/collections/SymbolTree$Node;->length:I

    if-ge v6, v7, :cond_7

    .line 134
    iget-object v7, v0, Lorg/emdev/utils/collections/SymbolTree$Node;->ch:[C

    iget v8, v0, Lorg/emdev/utils/collections/SymbolTree$Node;->start:I

    add-int/2addr v8, v6

    aget-char v7, v7, v8

    add-int/lit8 v8, v4, 0x1

    add-int/2addr v8, v6

    aget-char v8, p1, v8

    if-eq v7, v8, :cond_6

    return-object v3

    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 138
    :cond_7
    iget v3, v0, Lorg/emdev/utils/collections/SymbolTree$Node;->length:I

    if-ne v3, v5, :cond_8

    .line 139
    iget-object p1, v0, Lorg/emdev/utils/collections/SymbolTree$Node;->value:Ljava/lang/Object;

    return-object p1

    .line 141
    :cond_8
    iget v3, v0, Lorg/emdev/utils/collections/SymbolTree$Node;->length:I

    add-int/lit8 v3, v3, 0x1

    add-int/2addr v2, v3

    goto :goto_0

    :cond_9
    return-object v3
.end method
