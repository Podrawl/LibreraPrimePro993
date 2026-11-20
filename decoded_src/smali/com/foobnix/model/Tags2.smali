.class public Lcom/foobnix/model/Tags2;
.super Ljava/lang/Object;
.source "Tags2.java"


# direct methods
.method public static synthetic $r8$lambda$NWbxcntm2Ld6f6PMnOAuDD_YUiw(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createTag(Ljava/lang/String;)V
    .locals 2

    .line 35
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 38
    :cond_0
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncTags2:Ljava/io/File;

    invoke-static {v0}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v0

    .line 39
    invoke-virtual {v0, p0}, Lorg/librera/LinkedJSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 40
    new-instance v1, Lorg/librera/JSONArray;

    invoke-direct {v1}, Lorg/librera/JSONArray;-><init>()V

    invoke-virtual {v0, p0, v1}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 42
    :cond_1
    sget-object v1, Lcom/foobnix/model/AppProfile;->syncTags2:Ljava/io/File;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/IO;->writeObjAsync(Ljava/io/File;Ljava/lang/Object;)V

    .line 43
    const-string v0, "createTag"

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Tags2"

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public static deleteTag(Ljava/lang/String;)V
    .locals 2

    .line 47
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 50
    :cond_0
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncTags2:Ljava/io/File;

    invoke-static {v0}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v0

    .line 51
    invoke-virtual {v0, p0}, Lorg/librera/LinkedJSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 52
    sget-object v1, Lcom/foobnix/model/AppProfile;->syncTags2:Ljava/io/File;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/IO;->writeObjAsync(Ljava/io/File;Ljava/lang/Object;)V

    .line 53
    const-string v0, "deleteTag"

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Tags2"

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public static getAllFilesByTag(Ljava/lang/String;)Ljava/util/List;
    .locals 1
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

    if-nez p0, :cond_0

    .line 105
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 107
    :cond_0
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncTags2:Ljava/io/File;

    invoke-static {v0}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v0

    .line 108
    invoke-virtual {v0, p0}, Lorg/librera/LinkedJSONObject;->optJSONArray(Ljava/lang/String;)Lorg/librera/JSONArray;

    move-result-object p0

    if-nez p0, :cond_1

    .line 110
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 113
    :cond_1
    invoke-virtual {p0}, Lorg/librera/JSONArray;->toList()Ljava/util/List;

    move-result-object p0

    .line 114
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda6;-><init>()V

    .line 115
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 116
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static getAllTags()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 57
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncTags2:Ljava/io/File;

    invoke-static {v0}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v0

    .line 58
    invoke-virtual {v0}, Lorg/librera/LinkedJSONObject;->length()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "getAllTags"

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Tags2"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 59
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Lorg/librera/LinkedJSONObject;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 60
    sget-object v0, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v1
.end method

.method public static getAllTagsByFile(Ljava/io/File;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 86
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 88
    :cond_0
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncTags2:Ljava/io/File;

    invoke-static {v0}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v0

    .line 89
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 90
    invoke-virtual {v0}, Lorg/librera/LinkedJSONObject;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 91
    invoke-virtual {v0, v3}, Lorg/librera/LinkedJSONObject;->optJSONArray(Ljava/lang/String;)Lorg/librera/JSONArray;

    move-result-object v4

    if-nez v4, :cond_2

    goto :goto_0

    .line 95
    :cond_2
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/foobnix/model/Tags2;->getIndex(Lorg/librera/JSONArray;Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_1

    .line 97
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method public static getAllTagsWithCount()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/core/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 65
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncTags2:Ljava/io/File;

    invoke-static {v0}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v0

    .line 66
    invoke-virtual {v0}, Lorg/librera/LinkedJSONObject;->length()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "getAllTags"

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Tags2"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 67
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 68
    invoke-virtual {v0}, Lorg/librera/LinkedJSONObject;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 69
    invoke-virtual {v0, v3}, Lorg/librera/LinkedJSONObject;->optJSONArray(Ljava/lang/String;)Lorg/librera/JSONArray;

    move-result-object v4

    if-nez v4, :cond_0

    .line 71
    new-instance v4, Landroidx/core/util/Pair;

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v4, v3, v5}, Landroidx/core/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 74
    :cond_0
    invoke-virtual {v4}, Lorg/librera/JSONArray;->toList()Ljava/util/List;

    move-result-object v4

    .line 75
    invoke-interface {v4}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda0;-><init>()V

    .line 76
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v4

    .line 77
    invoke-interface {v4}, Ljava/util/stream/Stream;->count()J

    move-result-wide v4

    .line 78
    new-instance v6, Landroidx/core/util/Pair;

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v6, v3, v4}, Landroidx/core/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static getIndex(Lorg/librera/JSONArray;Ljava/lang/String;)I
    .locals 4

    const/4 v0, -0x1

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    move v2, v1

    .line 145
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Lorg/librera/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    const/4 v3, 0x0

    .line 146
    invoke-virtual {p0, v2, v3}, Lorg/librera/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_1

    return v2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    move-exception p0

    .line 151
    new-array p1, v1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_2
    :goto_1
    return v0
.end method

.method static synthetic lambda$getAllFilesByTag$1(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 115
    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method static synthetic lambda$getAllTagsWithCount$0(Ljava/lang/Object;)Z
    .locals 1

    .line 76
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$migration$2(Ljava/lang/String;)Z
    .locals 0

    .line 175
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$migration$3(Ljava/lang/String;)Ljava/util/HashSet;
    .locals 0

    .line 182
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$migration$4(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 182
    new-instance v0, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p0, p2, v0}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 183
    invoke-virtual {p0, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic lambda$migration$5(Lorg/librera/LinkedJSONObject;Ljava/lang/String;Ljava/util/HashSet;)V
    .locals 2

    .line 190
    const-string v0, "migrationTagRes"

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 191
    new-instance v0, Lorg/librera/JSONArray;

    invoke-direct {v0, p2}, Lorg/librera/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0, p1, v0}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    return-void
.end method

.method static synthetic lambda$updateTagsDB$6(Ljava/io/File;)Ljava/util/Set;
    .locals 0

    .line 222
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method public static migration()V
    .locals 7

    .line 158
    :try_start_0
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncTags:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "migrationTag"

    if-eqz v0, :cond_4

    :try_start_1
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncTags2:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_4

    .line 159
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncTags:Ljava/io/File;

    invoke-static {v0}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v0

    .line 161
    invoke-virtual {v0}, Lorg/librera/LinkedJSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 162
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 163
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 164
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 165
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_0

    .line 168
    :cond_0
    invoke-static {v4}, Lcom/foobnix/model/MyPath;->toAbsolute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 169
    const-string v6, ""

    invoke-virtual {v0, v4, v6}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 170
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_0

    .line 173
    :cond_1
    const-string v6, ","

    invoke-virtual {v4, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v6, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda2;

    invoke-direct {v6}, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda2;-><init>()V

    .line 174
    invoke-interface {v4, v6}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v6, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda3;

    invoke-direct {v6}, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda3;-><init>()V

    .line 175
    invoke-interface {v4, v6}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v4

    .line 176
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 177
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_0

    .line 181
    :cond_2
    new-instance v6, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda4;

    invoke-direct {v6, v3, v5}, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda4;-><init>(Ljava/util/Map;Ljava/lang/String;)V

    invoke-interface {v4, v6}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 186
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v5, v4, v6}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    .line 188
    :cond_3
    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-direct {v0}, Lorg/librera/LinkedJSONObject;-><init>()V

    .line 189
    new-instance v2, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda5;

    invoke-direct {v2, v0}, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda5;-><init>(Lorg/librera/LinkedJSONObject;)V

    invoke-interface {v3, v2}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 193
    sget-object v2, Lcom/foobnix/model/AppProfile;->syncTags2:Ljava/io/File;

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/IO;->writeObjAsync(Ljava/io/File;Ljava/lang/Object;)V

    .line 194
    const-string v0, "Success"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 196
    :cond_4
    const-string v0, "No Need"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 199
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 200
    sget-boolean v1, Lcom/foobnix/pdf/info/AppsConfig;->IS_LOG:Z

    if-nez v1, :cond_5

    return-void

    .line 201
    :cond_5
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static setTags(Ljava/io/File;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 120
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncTags2:Ljava/io/File;

    invoke-static {v0}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v0

    .line 121
    invoke-virtual {v0}, Lorg/librera/LinkedJSONObject;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 122
    invoke-interface {p1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    .line 123
    invoke-virtual {v0, v2}, Lorg/librera/LinkedJSONObject;->getJSONArray(Ljava/lang/String;)Lorg/librera/JSONArray;

    move-result-object v2

    .line 124
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/foobnix/model/Tags2;->getIndex(Lorg/librera/JSONArray;Ljava/lang/String;)I

    move-result v4

    if-eqz v3, :cond_1

    if-gez v4, :cond_0

    .line 128
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/librera/JSONArray;->put(Ljava/lang/Object;)Lorg/librera/JSONArray;

    goto :goto_0

    .line 131
    :cond_1
    invoke-virtual {v2, v4}, Lorg/librera/JSONArray;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 135
    :cond_2
    sget-object v1, Lcom/foobnix/model/AppProfile;->syncTags2:Ljava/io/File;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/IO;->writeObjAsync(Ljava/io/File;Ljava/lang/Object;)V

    .line 136
    const-string v0, "addTags"

    filled-new-array {v0, p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Tags2"

    invoke-static {p1, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public static updateTagsDB()V
    .locals 8

    .line 208
    const-string v0, "updateTagsDB"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Tags2"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 209
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    .line 210
    invoke-virtual {v0}, Lcom/foobnix/ui2/AppDB;->getAllWithTag()Ljava/util/List;

    move-result-object v0

    .line 211
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/foobnix/dao2/FileMeta;

    const/4 v4, 0x0

    .line 212
    invoke-virtual {v3, v4}, Lcom/foobnix/dao2/FileMeta;->setTag(Ljava/lang/String;)V

    goto :goto_0

    .line 214
    :cond_0
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v2

    .line 215
    invoke-virtual {v2, v0}, Lcom/foobnix/ui2/AppDB;->updateAll(Ljava/util/List;)V

    .line 217
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncTags2:Ljava/io/File;

    invoke-static {v0}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v0

    .line 218
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 219
    invoke-virtual {v0}, Lorg/librera/LinkedJSONObject;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 220
    invoke-virtual {v0, v4}, Lorg/librera/LinkedJSONObject;->getJSONArray(Ljava/lang/String;)Lorg/librera/JSONArray;

    move-result-object v5

    .line 221
    invoke-virtual {v5}, Lorg/librera/JSONArray;->toList()Ljava/util/List;

    move-result-object v5

    .line 220
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 222
    new-instance v7, Ljava/io/File;

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v6, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda7;

    invoke-direct {v6}, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda7;-><init>()V

    invoke-interface {v2, v7, v6}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Set;

    .line 223
    invoke-interface {v6, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 226
    :cond_2
    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    .line 227
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_2

    .line 230
    :cond_3
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v4

    .line 231
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v4

    const/4 v5, 0x1

    .line 232
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/foobnix/dao2/FileMeta;->setIsSearchBook(Ljava/lang/Boolean;)V

    .line 233
    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    .line 234
    invoke-interface {v3}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    .line 235
    const-string v5, ","

    invoke-static {v5}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 236
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 237
    invoke-virtual {v4, v3}, Lcom/foobnix/dao2/FileMeta;->setTag(Ljava/lang/String;)V

    .line 238
    const-string v5, "set"

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v5, v3, v6}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 239
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v3

    .line 240
    invoke-virtual {v3, v4}, Lcom/foobnix/ui2/AppDB;->updateUpdate(Lcom/foobnix/dao2/FileMeta;)V

    goto :goto_2

    .line 243
    :cond_4
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;

    invoke-direct {v1}, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;-><init>()V

    .line 244
    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
