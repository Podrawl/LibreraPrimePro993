.class public Lorg/ebookdroid/common/settings/books/SharedBooks;
.super Ljava/lang/Object;
.source "SharedBooks.java"


# static fields
.field public static cache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/foobnix/model/AppBook;",
            ">;"
        }
    .end annotation
.end field

.field static phash:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 50
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lorg/ebookdroid/common/settings/books/SharedBooks;->cache:Ljava/util/Map;

    const/4 v0, -0x1

    .line 130
    sput v0, Lorg/ebookdroid/common/settings/books/SharedBooks;->phash:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static deleteProgress(Ljava/lang/String;)V
    .locals 5

    .line 53
    sget-object v0, Lorg/ebookdroid/common/settings/books/SharedBooks;->cache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 54
    const-string v0, "app-Progress.json"

    invoke-static {v0}, Lcom/foobnix/model/AppProfile;->getAllFiles(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 55
    invoke-static {v1}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v2

    .line 56
    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 57
    invoke-virtual {v2, v3}, Lorg/librera/LinkedJSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 58
    invoke-virtual {v2, v3}, Lorg/librera/LinkedJSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 59
    invoke-static {v1, v2}, Lcom/foobnix/android/utils/IO;->writeObjAsync(Ljava/io/File;Ljava/lang/Object;)V

    .line 60
    const-string v1, "deleteProgress"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static load(Ljava/lang/String;)Lcom/foobnix/model/AppBook;
    .locals 9

    .line 66
    const-string v0, "SharedBooks-load"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 68
    sget-object v0, Lorg/ebookdroid/common/settings/books/SharedBooks;->cache:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 69
    const-string v0, "SharedBooks-load-from-cache"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 70
    sget-object v0, Lorg/ebookdroid/common/settings/books/SharedBooks;->cache:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/foobnix/model/AppBook;

    return-object p0

    .line 73
    :cond_0
    new-instance v0, Lcom/foobnix/model/AppBook;

    invoke-direct {v0, p0}, Lcom/foobnix/model/AppBook;-><init>(Ljava/lang/String;)V

    .line 76
    const-string v1, "app-Progress.json"

    invoke-static {v1}, Lcom/foobnix/model/AppProfile;->getAllFiles(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    .line 77
    invoke-static {v3}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v4

    invoke-static {v4, p0}, Lorg/ebookdroid/common/settings/books/SharedBooks;->load(Lorg/librera/LinkedJSONObject;Ljava/lang/String;)Lcom/foobnix/model/AppBook;

    move-result-object v4

    .line 78
    iget-object v5, v4, Lcom/foobnix/model/AppBook;->path:Ljava/lang/String;

    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_0

    .line 81
    :cond_2
    iput-object p0, v4, Lcom/foobnix/model/AppBook;->path:Ljava/lang/String;

    .line 83
    sget-object v5, Lcom/foobnix/model/AppProfile;->syncProgress:Ljava/io/File;

    invoke-virtual {v3, v5}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    move-object v2, v4

    .line 87
    :cond_3
    iget-wide v5, v4, Lcom/foobnix/model/AppBook;->t:J

    iget-wide v7, v0, Lcom/foobnix/model/AppBook;->t:J

    cmp-long v3, v5, v7

    if-ltz v3, :cond_1

    move-object v0, v4

    goto :goto_0

    :cond_4
    if-eqz v2, :cond_5

    .line 92
    iget v1, v0, Lcom/foobnix/model/AppBook;->p:F

    iput v1, v2, Lcom/foobnix/model/AppBook;->p:F

    .line 93
    iget-wide v3, v0, Lcom/foobnix/model/AppBook;->t:J

    iget-wide v5, v2, Lcom/foobnix/model/AppBook;->t:J

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    iput-wide v3, v2, Lcom/foobnix/model/AppBook;->t:J

    .line 94
    iget v0, v0, Lcom/foobnix/model/AppBook;->p:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "SharedBooks-load1 original"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 95
    sget-object v0, Lorg/ebookdroid/common/settings/books/SharedBooks;->cache:Ljava/util/Map;

    invoke-interface {v0, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v2

    .line 99
    :cond_5
    iget v1, v0, Lcom/foobnix/model/AppBook;->p:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "SharedBooks-load1 general"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 100
    sget-object v1, Lorg/ebookdroid/common/settings/books/SharedBooks;->cache:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private static load(Lorg/librera/LinkedJSONObject;Ljava/lang/String;)Lcom/foobnix/model/AppBook;
    .locals 3

    .line 106
    new-instance v0, Lcom/foobnix/model/AppBook;

    invoke-direct {v0, p1}, Lcom/foobnix/model/AppBook;-><init>(Ljava/lang/String;)V

    .line 109
    :try_start_0
    const-string v1, "SharedBooks-load"

    iget-object v2, v0, Lcom/foobnix/model/AppBook;->path:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 110
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 111
    invoke-virtual {p0, p1}, Lorg/librera/LinkedJSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 114
    :cond_0
    invoke-virtual {p0, p1}, Lorg/librera/LinkedJSONObject;->getJSONObject(Ljava/lang/String;)Lorg/librera/LinkedJSONObject;

    move-result-object p0

    .line 115
    invoke-static {v0, p0}, Lcom/foobnix/android/utils/Objects;->loadFromJson(Ljava/lang/Object;Lorg/librera/LinkedJSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    .line 117
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static save(Lcom/foobnix/model/AppBook;)V
    .locals 1

    const/4 v0, 0x1

    .line 123
    invoke-static {p0, v0}, Lorg/ebookdroid/common/settings/books/SharedBooks;->save(Lcom/foobnix/model/AppBook;Z)V

    return-void
.end method

.method private static save(Lcom/foobnix/model/AppBook;Z)V
    .locals 6

    .line 133
    const-string v0, "SharedBooks-Save"

    if-nez p0, :cond_0

    .line 134
    const-string p0, "null"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 138
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/model/AppBook;->hashCode()I

    move-result v1

    .line 139
    sget v2, Lorg/ebookdroid/common/settings/books/SharedBooks;->phash:I

    if-ne v2, v1, :cond_1

    .line 140
    const-string p0, "skip"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 143
    :cond_1
    sput v1, Lorg/ebookdroid/common/settings/books/SharedBooks;->phash:I

    .line 144
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "inThread "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 147
    iget-object v1, p0, Lcom/foobnix/model/AppBook;->path:Ljava/lang/String;

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 148
    const-string p0, "Can\'t save AppBook"

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 153
    :cond_2
    :try_start_0
    sget-object v1, Lcom/foobnix/model/AppProfile;->syncProgress:Ljava/io/File;

    invoke-static {v1}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v1

    .line 155
    iget v3, p0, Lcom/foobnix/model/AppBook;->p:F

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v3, v3, v4

    const/4 v4, 0x0

    if-gtz v3, :cond_3

    iget v3, p0, Lcom/foobnix/model/AppBook;->p:F

    cmpg-float v3, v3, v4

    if-gez v3, :cond_4

    .line 156
    :cond_3
    iput v4, p0, Lcom/foobnix/model/AppBook;->p:F

    .line 159
    :cond_4
    iget-object v3, p0, Lcom/foobnix/model/AppBook;->path:Ljava/lang/String;

    invoke-static {v3}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 160
    invoke-static {p0}, Lcom/foobnix/android/utils/Objects;->toJSONObject(Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    move-result-object v4

    .line 161
    invoke-virtual {v1, v3, v4}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 162
    sget-object v5, Lorg/ebookdroid/common/settings/books/SharedBooks;->cache:Ljava/util/Map;

    invoke-interface {v5, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz p1, :cond_5

    .line 168
    sget-object p0, Lcom/foobnix/model/AppProfile;->syncProgress:Ljava/io/File;

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/IO;->writeObj(Ljava/io/File;Ljava/lang/Object;)V

    return-void

    .line 170
    :cond_5
    sget-object p0, Lcom/foobnix/model/AppProfile;->syncProgress:Ljava/io/File;

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/IO;->writeObjAsync(Ljava/io/File;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 173
    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static saveAsync(Lcom/foobnix/model/AppBook;)V
    .locals 1

    const/4 v0, 0x0

    .line 127
    invoke-static {p0, v0}, Lorg/ebookdroid/common/settings/books/SharedBooks;->save(Lcom/foobnix/model/AppBook;Z)V

    return-void
.end method

.method public static updateProgress(Ljava/util/List;ZI)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;ZI)V"
        }
    .end annotation

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-eq p2, v0, :cond_0

    .line 26
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, p2, :cond_0

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0, v1, p2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object p0, v0

    .line 33
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 34
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/dao2/FileMeta;

    .line 36
    :try_start_0
    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/ebookdroid/common/settings/books/SharedBooks;->load(Ljava/lang/String;)Lcom/foobnix/model/AppBook;

    move-result-object v4

    .line 37
    iget v5, v4, Lcom/foobnix/model/AppBook;->p:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/foobnix/dao2/FileMeta;->setIsRecentProgress(Ljava/lang/Float;)V

    if-eqz p1, :cond_1

    .line 39
    iget-wide v4, v4, Lcom/foobnix/model/AppBook;->t:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/foobnix/dao2/FileMeta;->setIsRecentTime(Ljava/lang/Long;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 42
    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {v0, v4}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto :goto_0

    .line 45
    :cond_2
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/foobnix/ui2/AppDB;->updateAll(Ljava/util/List;)V

    .line 46
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    sub-long/2addr p1, v2

    .line 47
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    long-to-double p1, p1

    const-wide v0, 0x408f400000000000L    # 1000.0

    div-double/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "updateProgress-time:"

    invoke-static {p1, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method
