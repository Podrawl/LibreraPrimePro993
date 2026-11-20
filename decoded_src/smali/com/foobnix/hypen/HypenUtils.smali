.class public Lcom/foobnix/hypen/HypenUtils;
.super Ljava/lang/Object;
.source "HypenUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/hypen/HypenUtils$TokensListener;
    }
.end annotation


# static fields
.field public static final SHY:Ljava/lang/String; = "&shy;"

.field public static cache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static ignore:Z

.field static ignore1:Z

.field private static instance:Lcom/foobnix/hypen/DefaultHyphenator;


# direct methods
.method static bridge synthetic -$$Nest$sfgetinstance()Lcom/foobnix/hypen/DefaultHyphenator;
    .locals 1

    sget-object v0, Lcom/foobnix/hypen/HypenUtils;->instance:Lcom/foobnix/hypen/DefaultHyphenator;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 20
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/foobnix/hypen/HypenUtils;->cache:Ljava/util/Map;

    const/4 v0, 0x0

    .line 21
    sput-boolean v0, Lcom/foobnix/hypen/HypenUtils;->ignore:Z

    .line 22
    sput-boolean v0, Lcom/foobnix/hypen/HypenUtils;->ignore1:Z

    .line 23
    new-instance v0, Lcom/foobnix/hypen/DefaultHyphenator;

    sget-object v1, Lcom/foobnix/hypen/HyphenPattern;->error:Lcom/foobnix/hypen/HyphenPattern;

    invoke-direct {v0, v1}, Lcom/foobnix/hypen/DefaultHyphenator;-><init>(Lcom/foobnix/hypen/HyphenPattern;)V

    sput-object v0, Lcom/foobnix/hypen/HypenUtils;->instance:Lcom/foobnix/hypen/DefaultHyphenator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyHypnes(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 58
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/model/AppData;->getAllTextReplaces()Ljava/util/List;

    move-result-object v0

    .line 59
    invoke-static {p0, v0}, Lcom/foobnix/hypen/HypenUtils;->applyHypnesNewMy(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static applyHypnes(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/foobnix/model/SimpleMeta;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 63
    invoke-static {p0, p1}, Lcom/foobnix/hypen/HypenUtils;->applyHypnesNewMy(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static applyHypnesNewMy(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/foobnix/model/SimpleMeta;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 67
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 72
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 74
    new-instance v1, Lcom/foobnix/hypen/HypenUtils$1;

    invoke-direct {v1, v0, p1}, Lcom/foobnix/hypen/HypenUtils$1;-><init>(Ljava/lang/StringBuilder;Ljava/util/List;)V

    invoke-static {p0, v1}, Lcom/foobnix/hypen/HypenUtils;->tokenize(Ljava/lang/String;Lcom/foobnix/hypen/HypenUtils$TokensListener;)V

    .line 128
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 68
    :cond_1
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method public static applyHypnesOld2(Ljava/lang/String;)Ljava/lang/String;
    .locals 18

    move-object/from16 v0, p0

    .line 135
    const-string v1, ""

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_7

    .line 139
    :cond_0
    const-string v2, "<"

    const-string v3, " <"

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v4, ">"

    const-string v5, "> "

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 141
    new-instance v6, Ljava/util/StringTokenizer;

    const-string v7, " "

    const/4 v8, 0x1

    invoke-direct {v6, v0, v7, v8}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 142
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 144
    :goto_0
    invoke-virtual {v6}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v9

    if-eqz v9, :cond_c

    .line 145
    invoke-virtual {v6}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v9

    .line 147
    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 148
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 152
    :cond_1
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    const/4 v11, 0x3

    if-gt v10, v11, :cond_2

    .line 153
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 157
    :cond_2
    invoke-virtual {v9, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_b

    invoke-virtual {v9, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_b

    const-string v10, "="

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_b

    const-string v10, "&"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_3

    goto/16 :goto_5

    :cond_3
    const/4 v10, 0x0

    .line 162
    invoke-virtual {v9, v10}, Ljava/lang/String;->charAt(I)C

    move-result v11

    .line 164
    invoke-static {v11}, Ljava/lang/Character;->isLetter(C)Z

    move-result v12

    if-nez v12, :cond_4

    .line 166
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    invoke-virtual {v9, v8, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    move v12, v8

    goto :goto_1

    :cond_4
    move v12, v10

    .line 171
    :goto_1
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v13

    div-int/lit8 v13, v13, 0x2

    add-int/2addr v13, v8

    :goto_2
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v14

    if-ge v13, v14, :cond_6

    .line 172
    invoke-virtual {v9, v13}, Ljava/lang/String;->charAt(I)C

    move-result v14

    invoke-static {v14}, Ljava/lang/Character;->isLetter(C)Z

    move-result v14

    if-nez v14, :cond_5

    .line 174
    invoke-virtual {v9, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v14

    .line 175
    invoke-virtual {v9, v10, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    goto :goto_3

    :cond_5
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_6
    const/4 v13, -0x1

    move-object v14, v1

    .line 181
    :goto_3
    const-string v15, "-"

    invoke-virtual {v9, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v16

    move/from16 p0, v8

    const-string v8, "&shy;"

    if-eqz v16, :cond_7

    move-object/from16 v16, v1

    .line 182
    invoke-virtual {v9, v15}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 183
    invoke-virtual {v9, v10, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    add-int/lit8 v1, v1, 0x1

    move-object/from16 v17, v6

    .line 184
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v9, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 185
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Lcom/foobnix/hypen/HypenUtils;->instance:Lcom/foobnix/hypen/DefaultHyphenator;

    invoke-virtual {v9, v10}, Lcom/foobnix/hypen/DefaultHyphenator;->hyphenate(Ljava/lang/String;)Ljava/util/List;

    move-result-object v9

    invoke-static {v9, v8}, Lcom/foobnix/hypen/HypenUtils;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v9, Lcom/foobnix/hypen/HypenUtils;->instance:Lcom/foobnix/hypen/DefaultHyphenator;

    invoke-virtual {v9, v1}, Lcom/foobnix/hypen/DefaultHyphenator;->hyphenate(Ljava/lang/String;)Ljava/util/List;

    move-result-object v9

    invoke-static {v9, v8}, Lcom/foobnix/hypen/HypenUtils;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 186
    invoke-virtual {v1, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 187
    const-string v1, "-&shy;"

    invoke-virtual {v6, v1, v15}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    goto :goto_4

    :cond_7
    move-object/from16 v16, v1

    move-object/from16 v17, v6

    .line 191
    sget-object v1, Lcom/foobnix/hypen/HypenUtils;->instance:Lcom/foobnix/hypen/DefaultHyphenator;

    invoke-virtual {v1, v9}, Lcom/foobnix/hypen/DefaultHyphenator;->hyphenate(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v8}, Lcom/foobnix/hypen/HypenUtils;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :cond_8
    :goto_4
    if-eqz v12, :cond_9

    .line 195
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v11}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_9
    move/from16 v1, p0

    if-le v13, v1, :cond_a

    .line 199
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 201
    :cond_a
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6

    :cond_b
    :goto_5
    move-object/from16 v16, v1

    move-object/from16 v17, v6

    move v1, v8

    .line 158
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_6
    move v8, v1

    move-object/from16 v1, v16

    move-object/from16 v6, v17

    goto/16 :goto_0

    .line 205
    :cond_c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 206
    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    :goto_7
    move-object/from16 v16, v1

    return-object v16
.end method

.method public static applyLanguage(Ljava/lang/String;)V
    .locals 7

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 30
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-le v1, v2, :cond_1

    .line 31
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 33
    :cond_1
    const-string v1, "sp"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 34
    const-string p0, "es"

    .line 37
    :cond_2
    sget-object v1, Lcom/foobnix/hypen/HyphenPattern;->error:Lcom/foobnix/hypen/HyphenPattern;

    .line 39
    invoke-static {}, Lcom/foobnix/hypen/HyphenPattern;->values()[Lcom/foobnix/hypen/HyphenPattern;

    move-result-object v2

    .line 40
    array-length v3, v2

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_4

    aget-object v5, v2, v4

    .line 41
    iget-object v6, v5, Lcom/foobnix/hypen/HyphenPattern;->lang:Ljava/lang/String;

    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    move-object v1, v5

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 45
    :cond_4
    sget-object p0, Lcom/foobnix/hypen/HypenUtils;->instance:Lcom/foobnix/hypen/DefaultHyphenator;

    iget-object p0, p0, Lcom/foobnix/hypen/DefaultHyphenator;->pattern:Lcom/foobnix/hypen/HyphenPattern;

    if-eq p0, v1, :cond_5

    .line 46
    new-instance p0, Lcom/foobnix/hypen/DefaultHyphenator;

    invoke-direct {p0, v1}, Lcom/foobnix/hypen/DefaultHyphenator;-><init>(Lcom/foobnix/hypen/HyphenPattern;)V

    sput-object p0, Lcom/foobnix/hypen/HypenUtils;->instance:Lcom/foobnix/hypen/DefaultHyphenator;

    .line 47
    sget-object p0, Lcom/foobnix/hypen/HypenUtils;->cache:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 50
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 51
    new-instance p0, Lcom/foobnix/hypen/DefaultHyphenator;

    sget-object v0, Lcom/foobnix/hypen/HyphenPattern;->error:Lcom/foobnix/hypen/HyphenPattern;

    invoke-direct {p0, v0}, Lcom/foobnix/hypen/DefaultHyphenator;-><init>(Lcom/foobnix/hypen/HyphenPattern;)V

    sput-object p0, Lcom/foobnix/hypen/HypenUtils;->instance:Lcom/foobnix/hypen/DefaultHyphenator;

    .line 53
    :cond_5
    :goto_1
    sget-object p0, Lcom/foobnix/hypen/HypenUtils;->instance:Lcom/foobnix/hypen/DefaultHyphenator;

    iget-object p0, p0, Lcom/foobnix/hypen/DefaultHyphenator;->pattern:Lcom/foobnix/hypen/HyphenPattern;

    iget-object p0, p0, Lcom/foobnix/hypen/HyphenPattern;->lang:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "My-pattern-lang"

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public static join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p0, :cond_2

    .line 211
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 214
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 215
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 216
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 218
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 212
    :cond_2
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method public static resetTokenizer()V
    .locals 1

    const/4 v0, 0x0

    .line 224
    sput-boolean v0, Lcom/foobnix/hypen/HypenUtils;->ignore:Z

    .line 225
    sput-boolean v0, Lcom/foobnix/hypen/HypenUtils;->ignore1:Z

    return-void
.end method

.method public static tokenize(Ljava/lang/String;Lcom/foobnix/hypen/HypenUtils$TokensListener;)V
    .locals 6

    .line 231
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 232
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_b

    .line 233
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x3c

    const/4 v5, 0x1

    if-ne v3, v4, :cond_0

    .line 236
    sput-boolean v5, Lcom/foobnix/hypen/HypenUtils;->ignore1:Z

    :cond_0
    const/16 v4, 0x3e

    if-ne v3, v4, :cond_1

    .line 239
    sput-boolean v1, Lcom/foobnix/hypen/HypenUtils;->ignore1:Z

    :cond_1
    const/16 v4, 0x26

    if-ne v3, v4, :cond_2

    .line 242
    sput-boolean v5, Lcom/foobnix/hypen/HypenUtils;->ignore:Z

    :cond_2
    const/16 v4, 0x3b

    if-ne v3, v4, :cond_3

    .line 245
    sput-boolean v1, Lcom/foobnix/hypen/HypenUtils;->ignore:Z

    :cond_3
    const/16 v4, 0x5f

    if-ne v3, v4, :cond_4

    .line 249
    sput-boolean v1, Lcom/foobnix/hypen/HypenUtils;->ignore:Z

    .line 252
    :cond_4
    sget-boolean v4, Lcom/foobnix/hypen/HypenUtils;->ignore:Z

    if-nez v4, :cond_8

    sget-boolean v4, Lcom/foobnix/hypen/HypenUtils;->ignore1:Z

    if-eqz v4, :cond_5

    goto :goto_1

    .line 262
    :cond_5
    invoke-static {v3}, Ljava/lang/Character;->isLetter(C)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 263
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 264
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isExperimental:Z

    if-eqz v3, :cond_a

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/16 v4, 0x1e

    if-lt v3, v4, :cond_a

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    rem-int/2addr v3, v4

    if-nez v3, :cond_a

    .line 265
    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 268
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_7

    .line 269
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4}, Lcom/foobnix/hypen/HypenUtils$TokensListener;->findText(Ljava/lang/String;)V

    .line 270
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 272
    :cond_7
    invoke-interface {p1, v3}, Lcom/foobnix/hypen/HypenUtils$TokensListener;->findOther(C)V

    goto :goto_2

    .line 253
    :cond_8
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_9

    .line 254
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4}, Lcom/foobnix/hypen/HypenUtils$TokensListener;->findText(Ljava/lang/String;)V

    .line 255
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 258
    :cond_9
    invoke-interface {p1, v3}, Lcom/foobnix/hypen/HypenUtils$TokensListener;->findOther(C)V

    :cond_a
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 276
    :cond_b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_c

    .line 277
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/foobnix/hypen/HypenUtils$TokensListener;->findText(Ljava/lang/String;)V

    .line 278
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    :cond_c
    return-void
.end method
