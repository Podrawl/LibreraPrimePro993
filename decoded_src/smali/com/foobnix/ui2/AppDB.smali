.class public Lcom/foobnix/ui2/AppDB;
.super Ljava/lang/Object;
.source "AppDB.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/ui2/AppDB$SEARCH_IN;,
        Lcom/foobnix/ui2/AppDB$SORT_BY;
    }
.end annotation


# static fields
.field private static final in:Lcom/foobnix/ui2/AppDB;


# instance fields
.field currentDB:Ljava/lang/String;

.field private daoSession:Lcom/foobnix/dao2/DaoSession;

.field private dictMetaDao:Lcom/foobnix/dao2/DictMetaDao;

.field private fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

.field helper:Lcom/foobnix/dao2/DatabaseUpgradeHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    new-instance v0, Lcom/foobnix/ui2/AppDB;

    invoke-direct {v0}, Lcom/foobnix/ui2/AppDB;-><init>()V

    sput-object v0, Lcom/foobnix/ui2/AppDB;->in:Lcom/foobnix/ui2/AppDB;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get()Lcom/foobnix/ui2/AppDB;
    .locals 1

    .line 51
    sget-object v0, Lcom/foobnix/ui2/AppDB;->in:Lcom/foobnix/ui2/AppDB;

    return-object v0
.end method

.method public static removeClouds(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_3

    .line 73
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 76
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 77
    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 78
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/dao2/FileMeta;

    .line 79
    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/Clouds;->isCloud(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 80
    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/Clouds;->getCacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 82
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/dao2/FileMeta;->setPath(Ljava/lang/String;)V

    goto :goto_0

    .line 84
    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method public static removeNotExist(Ljava/util/List;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_4

    .line 55
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 58
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 59
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 60
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/dao2/FileMeta;

    .line 61
    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/pdf/info/Clouds;->isCloud(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    .line 65
    :cond_2
    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_1

    .line 66
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_3
    return-object p0

    .line 56
    :cond_4
    :goto_1
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method


# virtual methods
.method public addRecent(Ljava/lang/String;)V
    .locals 4

    .line 215
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/UITab;->isShowRecent()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 219
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1

    .line 220
    const-string v0, "Can\'t add to recent, it\'s not a file"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 223
    :cond_1
    const-string v0, "Add Recent"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 224
    const-string v0, "json"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "temp.txt"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 225
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v0

    const/4 v1, 0x1

    .line 226
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/dao2/FileMeta;->setIsRecent(Ljava/lang/Boolean;)V

    .line 227
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/dao2/FileMeta;->setIsRecentTime(Ljava/lang/Long;)V

    .line 228
    iget-object v1, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v1, v0}, Lcom/foobnix/dao2/FileMetaDao;->update(Ljava/lang/Object;)V

    .line 230
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    new-instance v1, Lcom/foobnix/model/SimpleMeta;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v1, p1, v2, v3}, Lcom/foobnix/model/SimpleMeta;-><init>(Ljava/lang/String;J)V

    invoke-virtual {v0, v1}, Lcom/foobnix/model/AppData;->addRecent(Lcom/foobnix/model/SimpleMeta;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public addStarFile(Ljava/lang/String;)V
    .locals 2

    .line 236
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    .line 237
    const-string v0, "Can\'t add to recent, it\'s not a file"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 240
    :cond_0
    const-string v0, "addStarFile"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 241
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object p1

    const/4 v0, 0x1

    .line 242
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setIsStar(Ljava/lang/Boolean;)V

    .line 243
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setIsStarTime(Ljava/lang/Long;)V

    const/4 v0, 0x2

    .line 244
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 245
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v0, p1}, Lcom/foobnix/dao2/FileMetaDao;->update(Ljava/lang/Object;)V

    return-void
.end method

.method public addStarFolder(Ljava/lang/String;)V
    .locals 3

    .line 249
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    .line 250
    const-string v0, "Can\'t add to recent, it\'s not a file"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 253
    :cond_0
    const-string v0, "addStarFile"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 254
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v0

    .line 255
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/foobnix/dao2/FileMeta;->setPathTxt(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 256
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/foobnix/dao2/FileMeta;->setIsStar(Ljava/lang/Boolean;)V

    .line 257
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/foobnix/dao2/FileMeta;->setIsStarTime(Ljava/lang/Long;)V

    const/4 p1, 0x3

    .line 258
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 259
    iget-object p1, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMetaDao;->update(Ljava/lang/Object;)V

    return-void
.end method

.method public clearAllFavorites()V
    .locals 4

    .line 457
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    if-nez v0, :cond_0

    return-void

    .line 460
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/ui2/AppDB;->getRecentDeprecated()Ljava/util/List;

    move-result-object v0

    .line 461
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/foobnix/dao2/FileMeta;

    const/4 v3, 0x0

    .line 462
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/foobnix/dao2/FileMeta;->setIsStar(Ljava/lang/Boolean;)V

    goto :goto_0

    .line 464
    :cond_1
    iget-object v1, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v1, v0}, Lcom/foobnix/dao2/FileMetaDao;->updateInTx(Ljava/lang/Iterable;)V

    return-void
.end method

.method public clearAllRecent()V
    .locals 4

    .line 445
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    if-nez v0, :cond_0

    return-void

    .line 448
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/ui2/AppDB;->getRecentDeprecated()Ljava/util/List;

    move-result-object v0

    .line 449
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/foobnix/dao2/FileMeta;

    const/4 v3, 0x0

    .line 450
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/foobnix/dao2/FileMeta;->setIsRecent(Ljava/lang/Boolean;)V

    goto :goto_0

    .line 452
    :cond_1
    iget-object v1, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v1, v0}, Lcom/foobnix/dao2/FileMetaDao;->updateInTx(Ljava/lang/Iterable;)V

    return-void
.end method

.method public clearAllStars()V
    .locals 5

    .line 469
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    if-nez v0, :cond_0

    return-void

    .line 472
    :cond_0
    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMetaDao;->queryBuilder()Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsStar:Lorg/greenrobot/greendao/Property;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/greenrobot/greendao/Property;->eq(Ljava/lang/Object;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Lorg/greenrobot/greendao/query/WhereCondition;

    invoke-virtual {v0, v1, v3}, Lorg/greenrobot/greendao/query/QueryBuilder;->where(Lorg/greenrobot/greendao/query/WhereCondition;[Lorg/greenrobot/greendao/query/WhereCondition;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/greenrobot/greendao/query/QueryBuilder;->list()Ljava/util/List;

    move-result-object v0

    .line 473
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/foobnix/dao2/FileMeta;

    .line 474
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/foobnix/dao2/FileMeta;->setIsStar(Ljava/lang/Boolean;)V

    goto :goto_0

    .line 476
    :cond_1
    iget-object v1, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v1, v0}, Lcom/foobnix/dao2/FileMetaDao;->updateInTx(Ljava/lang/Iterable;)V

    return-void
.end method

.method public clearSession()V
    .locals 2

    .line 351
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->daoSession:Lcom/foobnix/dao2/DaoSession;

    invoke-virtual {v0}, Lcom/foobnix/dao2/DaoSession;->clear()V

    const/4 v0, 0x0

    .line 352
    iput-object v0, p0, Lcom/foobnix/ui2/AppDB;->currentDB:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 354
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public delete(Lcom/foobnix/dao2/FileMeta;)V
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v0, p1}, Lcom/foobnix/dao2/FileMetaDao;->delete(Ljava/lang/Object;)V

    return-void
.end method

.method public deleteAllData()V
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    if-nez v0, :cond_0

    return-void

    .line 170
    :cond_0
    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMetaDao;->deleteAll()V

    return-void
.end method

.method public deleteAllSafe()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 176
    :try_start_0
    iget-object v1, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMetaDao;->queryBuilder()Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v1

    sget-object v2, Lcom/foobnix/dao2/FileMetaDao$Properties;->Tag:Lorg/greenrobot/greendao/Property;

    invoke-virtual {v2}, Lorg/greenrobot/greendao/Property;->isNotNull()Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v2

    sget-object v3, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsStar:Lorg/greenrobot/greendao/Property;

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Lorg/greenrobot/greendao/Property;->eq(Ljava/lang/Object;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v3

    new-array v5, v4, [Lorg/greenrobot/greendao/query/WhereCondition;

    sget-object v6, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsRecent:Lorg/greenrobot/greendao/Property;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v6, v4}, Lorg/greenrobot/greendao/Property;->eq(Ljava/lang/Object;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v4

    aput-object v4, v5, v0

    invoke-virtual {v1, v2, v3, v5}, Lorg/greenrobot/greendao/query/QueryBuilder;->whereOr(Lorg/greenrobot/greendao/query/WhereCondition;Lorg/greenrobot/greendao/query/WhereCondition;[Lorg/greenrobot/greendao/query/WhereCondition;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v1

    invoke-virtual {v1}, Lorg/greenrobot/greendao/query/QueryBuilder;->list()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_0

    .line 178
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 180
    :cond_0
    iget-object v2, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMetaDao;->deleteAll()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v1

    .line 183
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 184
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public deleteBy(Ljava/lang/String;)V
    .locals 1

    .line 193
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v0, p1}, Lcom/foobnix/dao2/FileMetaDao;->deleteByKey(Ljava/lang/Object;)V

    return-void
.end method

.method public findDict(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 147
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 148
    const-string v0, "openDictDB findDict key"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 150
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->dictMetaDao:Lcom/foobnix/dao2/DictMetaDao;

    invoke-virtual {v0}, Lcom/foobnix/dao2/DictMetaDao;->queryBuilder()Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    sget-object v1, Lcom/foobnix/dao2/DictMetaDao$Properties;->Key:Lorg/greenrobot/greendao/Property;

    invoke-virtual {v1, p1}, Lorg/greenrobot/greendao/Property;->eq(Ljava/lang/Object;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Lorg/greenrobot/greendao/query/WhereCondition;

    invoke-virtual {v0, v1, v3}, Lorg/greenrobot/greendao/query/QueryBuilder;->where(Lorg/greenrobot/greendao/query/WhereCondition;[Lorg/greenrobot/greendao/query/WhereCondition;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/greenrobot/greendao/query/QueryBuilder;->list()Ljava/util/List;

    move-result-object v0

    .line 151
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isListNotEmpty(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 152
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/foobnix/dao2/DictMeta;

    invoke-virtual {p1}, Lcom/foobnix/dao2/DictMeta;->getValue()Ljava/lang/String;

    move-result-object p1

    .line 153
    const-string v0, "openDictDB findDict value"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_0
    return-object p1
.end method

.method public getAll()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 276
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMetaDao;->queryBuilder()Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/greenrobot/greendao/query/QueryBuilder;->list()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 278
    :catch_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getAll(Lcom/foobnix/ui2/AppDB$SEARCH_IN;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/ui2/AppDB$SEARCH_IN;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 389
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SELECT DISTINCT "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getProperty()Lorg/greenrobot/greendao/Property;

    move-result-object v1

    iget-object v1, v1, Lorg/greenrobot/greendao/Property;->columnName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " as c FROM FILE_META WHERE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsSearchBook:Lorg/greenrobot/greendao/Property;

    iget-object v1, v1, Lorg/greenrobot/greendao/Property;->columnName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " == 1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 391
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 392
    iget-object v2, p0, Lcom/foobnix/ui2/AppDB;->daoSession:Lcom/foobnix/dao2/DaoSession;

    invoke-virtual {v2}, Lcom/foobnix/dao2/DaoSession;->getDatabase()Lorg/greenrobot/greendao/database/Database;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v2, v0, v3}, Lorg/greenrobot/greendao/database/Database;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 394
    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_4

    :cond_0
    const/4 v2, 0x0

    .line 396
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 397
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 400
    :cond_1
    sget-object v4, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->TAGS:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    if-ne p1, v4, :cond_2

    .line 401
    invoke-static {v3, v1}, Lcom/foobnix/android/utils/TxtUtils;->addFilteredTags(Ljava/lang/String;Ljava/util/List;)V

    goto :goto_0

    .line 403
    :cond_2
    invoke-static {v3, v1, v2}, Lcom/foobnix/android/utils/TxtUtils;->addFilteredGenreSeries(Ljava/lang/String;Ljava/util/List;Z)V

    .line 405
    :cond_3
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    .line 408
    :cond_4
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 410
    sget-object p1, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-static {v1, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v1

    :catchall_0
    move-exception p1

    .line 408
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 409
    throw p1
.end method

.method public getAllByState(I)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 284
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMetaDao;->queryBuilder()Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->State:Lorg/greenrobot/greendao/Property;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/greenrobot/greendao/Property;->eq(Ljava/lang/Object;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object p1

    const/4 v1, 0x0

    new-array v1, v1, [Lorg/greenrobot/greendao/query/WhereCondition;

    invoke-virtual {v0, p1, v1}, Lorg/greenrobot/greendao/query/QueryBuilder;->where(Lorg/greenrobot/greendao/query/WhereCondition;[Lorg/greenrobot/greendao/query/WhereCondition;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/greenrobot/greendao/query/QueryBuilder;->list()Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 286
    :catch_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getAllWithProgress()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 508
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMetaDao;->queryBuilder()Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 511
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMetaDao;->queryBuilder()Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    .line 512
    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsRecentProgress:Lorg/greenrobot/greendao/Property;

    invoke-virtual {v1}, Lorg/greenrobot/greendao/Property;->isNotNull()Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Lorg/greenrobot/greendao/query/WhereCondition;

    sget-object v3, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsRecentProgress:Lorg/greenrobot/greendao/Property;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/greenrobot/greendao/Property;->eq(Ljava/lang/Object;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Lorg/greenrobot/greendao/query/QueryBuilder;->where(Lorg/greenrobot/greendao/query/WhereCondition;[Lorg/greenrobot/greendao/query/WhereCondition;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    .line 514
    :try_start_0
    invoke-virtual {v0}, Lorg/greenrobot/greendao/query/QueryBuilder;->list()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :cond_1
    invoke-virtual {v0}, Lorg/greenrobot/greendao/query/QueryBuilder;->list()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 516
    :catch_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 509
    :cond_2
    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public getAllWithTag()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 494
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMetaDao;->queryBuilder()Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 497
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMetaDao;->queryBuilder()Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    .line 498
    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->Tag:Lorg/greenrobot/greendao/Property;

    invoke-virtual {v1}, Lorg/greenrobot/greendao/Property;->isNotNull()Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Lorg/greenrobot/greendao/query/WhereCondition;

    sget-object v3, Lcom/foobnix/dao2/FileMetaDao$Properties;->Tag:Lorg/greenrobot/greendao/Property;

    const-string v4, ""

    invoke-virtual {v3, v4}, Lorg/greenrobot/greendao/Property;->notEq(Ljava/lang/Object;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Lorg/greenrobot/greendao/query/QueryBuilder;->where(Lorg/greenrobot/greendao/query/WhereCondition;[Lorg/greenrobot/greendao/query/WhereCondition;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    .line 500
    :try_start_0
    invoke-virtual {v0}, Lorg/greenrobot/greendao/query/QueryBuilder;->list()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :cond_1
    invoke-virtual {v0}, Lorg/greenrobot/greendao/query/QueryBuilder;->list()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 502
    :catch_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 495
    :cond_2
    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public getAllWithTag(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    const-string v0, "%"

    .line 480
    const-string v1, "getAllWithTag"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 482
    :try_start_0
    iget-object v1, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMetaDao;->queryBuilder()Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v1

    .line 483
    sget-object v2, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->TAGS:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    invoke-virtual {v2}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getProperty()Lorg/greenrobot/greendao/Property;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v3, Lcom/foobnix/android/utils/StringDB;->DIVIDER:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lorg/greenrobot/greendao/Property;->like(Ljava/lang/String;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object p1

    const/4 v0, 0x1

    new-array v2, v0, [Lorg/greenrobot/greendao/query/WhereCondition;

    sget-object v3, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsSearchBook:Lorg/greenrobot/greendao/Property;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Lorg/greenrobot/greendao/Property;->eq(Ljava/lang/Object;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v0

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-virtual {v1, p1, v2}, Lorg/greenrobot/greendao/query/QueryBuilder;->where(Lorg/greenrobot/greendao/query/WhereCondition;[Lorg/greenrobot/greendao/query/WhereCondition;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object p1

    .line 485
    invoke-virtual {p1}, Lorg/greenrobot/greendao/query/QueryBuilder;->list()Ljava/util/List;

    move-result-object p1

    .line 486
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->removeNotFound(Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 489
    :catch_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    return-object p1
.end method

.method public getCount()J
    .locals 2

    .line 268
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMetaDao;->queryBuilder()Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/greenrobot/greendao/query/QueryBuilder;->count()J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getDao()Lcom/foobnix/dao2/FileMetaDao;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    return-object v0
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;
    .locals 4

    .line 319
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    if-nez v0, :cond_0

    .line 320
    new-instance v0, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v0, p1}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    const/16 p1, 0xc8

    .line 321
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/foobnix/dao2/FileMeta;->setPages(Ljava/lang/Integer;)V

    return-object v0

    :cond_0
    const/4 v1, 0x0

    .line 326
    :try_start_0
    invoke-virtual {v0, p1}, Lcom/foobnix/dao2/FileMetaDao;->load(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/dao2/FileMeta;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-nez v0, :cond_1

    .line 330
    :try_start_1
    new-instance v1, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v1, p1}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 331
    :try_start_2
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v0, v1}, Lcom/foobnix/dao2/FileMetaDao;->insert(Ljava/lang/Object;)J
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_0
    move-exception v1

    move-object v3, v1

    move-object v1, v0

    move-object v0, v3

    goto :goto_0

    :catch_1
    move-exception v0

    :goto_0
    const/4 v2, 0x0

    .line 335
    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_1
    move-object v0, v1

    :cond_1
    if-nez v0, :cond_2

    .line 338
    new-instance v0, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v0, p1}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    const/16 p1, 0x64

    .line 339
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/foobnix/dao2/FileMeta;->setPages(Ljava/lang/Integer;)V

    .line 342
    :cond_2
    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getState()Ljava/lang/Integer;

    move-result-object p1

    if-nez p1, :cond_3

    .line 343
    sget p1, Lcom/foobnix/ui2/FileMetaCore;->STATE_NONE:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/foobnix/dao2/FileMeta;->setState(Ljava/lang/Integer;)V

    :cond_3
    return-object v0
.end method

.method public getRecentDeprecated()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 198
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMetaDao;->queryBuilder()Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsRecent:Lorg/greenrobot/greendao/Property;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/greenrobot/greendao/Property;->eq(Ljava/lang/Object;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v1

    const/4 v3, 0x0

    new-array v4, v3, [Lorg/greenrobot/greendao/query/WhereCondition;

    invoke-virtual {v0, v1, v4}, Lorg/greenrobot/greendao/query/QueryBuilder;->where(Lorg/greenrobot/greendao/query/WhereCondition;[Lorg/greenrobot/greendao/query/WhereCondition;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    new-array v1, v2, [Lorg/greenrobot/greendao/Property;

    sget-object v2, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsRecentTime:Lorg/greenrobot/greendao/Property;

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Lorg/greenrobot/greendao/query/QueryBuilder;->orderDesc([Lorg/greenrobot/greendao/Property;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/greenrobot/greendao/query/QueryBuilder;->list()Ljava/util/List;

    move-result-object v0

    .line 199
    invoke-static {v0}, Lcom/foobnix/ui2/AppDB;->removeNotExist(Ljava/util/List;)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 201
    :catch_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public getRecentLastNoFolder()Lcom/foobnix/dao2/FileMeta;
    .locals 5

    .line 206
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMetaDao;->queryBuilder()Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsRecent:Lorg/greenrobot/greendao/Property;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/greenrobot/greendao/Property;->eq(Ljava/lang/Object;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v1

    const/4 v3, 0x0

    new-array v4, v3, [Lorg/greenrobot/greendao/query/WhereCondition;

    invoke-virtual {v0, v1, v4}, Lorg/greenrobot/greendao/query/QueryBuilder;->where(Lorg/greenrobot/greendao/query/WhereCondition;[Lorg/greenrobot/greendao/query/WhereCondition;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    new-array v1, v2, [Lorg/greenrobot/greendao/Property;

    sget-object v4, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsRecentTime:Lorg/greenrobot/greendao/Property;

    aput-object v4, v1, v3

    invoke-virtual {v0, v1}, Lorg/greenrobot/greendao/query/QueryBuilder;->orderDesc([Lorg/greenrobot/greendao/Property;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Lorg/greenrobot/greendao/query/QueryBuilder;->limit(I)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/greenrobot/greendao/query/QueryBuilder;->list()Ljava/util/List;

    move-result-object v0

    .line 207
    invoke-static {v0}, Lcom/foobnix/ui2/AppDB;->removeNotExist(Ljava/util/List;)Ljava/util/List;

    if-eqz v0, :cond_1

    .line 208
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 211
    :cond_0
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/dao2/FileMeta;

    return-object v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getStarsFilesDeprecated()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 415
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMetaDao;->queryBuilder()Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    .line 416
    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsStar:Lorg/greenrobot/greendao/Property;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/greenrobot/greendao/Property;->eq(Ljava/lang/Object;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v1

    new-array v3, v2, [Lorg/greenrobot/greendao/query/WhereCondition;

    sget-object v4, Lcom/foobnix/dao2/FileMetaDao$Properties;->CusType:Lorg/greenrobot/greendao/Property;

    invoke-virtual {v4}, Lorg/greenrobot/greendao/Property;->isNull()Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v4

    sget-object v5, Lcom/foobnix/dao2/FileMetaDao$Properties;->CusType:Lorg/greenrobot/greendao/Property;

    const/4 v6, 0x2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/greenrobot/greendao/Property;->eq(Ljava/lang/Object;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v5

    const/4 v6, 0x0

    new-array v7, v6, [Lorg/greenrobot/greendao/query/WhereCondition;

    invoke-virtual {v0, v4, v5, v7}, Lorg/greenrobot/greendao/query/QueryBuilder;->or(Lorg/greenrobot/greendao/query/WhereCondition;Lorg/greenrobot/greendao/query/WhereCondition;[Lorg/greenrobot/greendao/query/WhereCondition;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-virtual {v0, v1, v3}, Lorg/greenrobot/greendao/query/QueryBuilder;->where(Lorg/greenrobot/greendao/query/WhereCondition;[Lorg/greenrobot/greendao/query/WhereCondition;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    new-array v1, v2, [Lorg/greenrobot/greendao/Property;

    sget-object v2, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsStarTime:Lorg/greenrobot/greendao/Property;

    aput-object v2, v1, v6

    invoke-virtual {v0, v1}, Lorg/greenrobot/greendao/query/QueryBuilder;->orderDesc([Lorg/greenrobot/greendao/Property;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/greenrobot/greendao/query/QueryBuilder;->list()Ljava/util/List;

    move-result-object v0

    .line 417
    invoke-static {v0}, Lcom/foobnix/ui2/AppDB;->removeNotExist(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getStarsFoldersDeprecated()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 421
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMetaDao;->queryBuilder()Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsStar:Lorg/greenrobot/greendao/Property;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/greenrobot/greendao/Property;->eq(Ljava/lang/Object;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v1

    new-array v3, v2, [Lorg/greenrobot/greendao/query/WhereCondition;

    sget-object v4, Lcom/foobnix/dao2/FileMetaDao$Properties;->CusType:Lorg/greenrobot/greendao/Property;

    const/4 v5, 0x3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/greenrobot/greendao/Property;->eq(Ljava/lang/Object;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Lorg/greenrobot/greendao/query/QueryBuilder;->where(Lorg/greenrobot/greendao/query/WhereCondition;[Lorg/greenrobot/greendao/query/WhereCondition;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    new-array v1, v2, [Lorg/greenrobot/greendao/Property;

    sget-object v2, Lcom/foobnix/dao2/FileMetaDao$Properties;->PathTxt:Lorg/greenrobot/greendao/Property;

    aput-object v2, v1, v5

    invoke-virtual {v0, v1}, Lorg/greenrobot/greendao/query/QueryBuilder;->orderAsc([Lorg/greenrobot/greendao/Property;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/greenrobot/greendao/query/QueryBuilder;->list()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public isFolder(Lcom/foobnix/dao2/FileMeta;)Z
    .locals 1

    .line 96
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getCusType()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getCusType()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isStarFolder(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    .line 434
    :try_start_0
    iget-object v1, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v1, p1}, Lcom/foobnix/dao2/FileMetaDao;->load(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/foobnix/dao2/FileMeta;

    if-nez p1, :cond_0

    return v0

    :cond_0
    if-eqz p1, :cond_1

    .line 438
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getIsStar()Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_1
    return v0
.end method

.method public isStarFolderByFiles(Ljava/lang/String;)Z
    .locals 2

    .line 427
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    .line 428
    invoke-virtual {v0}, Lcom/foobnix/model/AppData;->getAllFavoriteFolders()Ljava/util/List;

    move-result-object v0

    .line 429
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isListNotEmpty(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v1, p1}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public load(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;
    .locals 1

    .line 312
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 315
    :cond_0
    invoke-virtual {v0, p1}, Lcom/foobnix/dao2/FileMetaDao;->load(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/foobnix/dao2/FileMeta;

    return-object p1
.end method

.method public declared-synchronized open(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 102
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->currentDB:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    const-string p1, "Open-DB skip"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 104
    monitor-exit p0

    return-void

    .line 106
    :cond_0
    :try_start_1
    const-string v0, "Open-DB"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 107
    iput-object p2, p0, Lcom/foobnix/ui2/AppDB;->currentDB:Ljava/lang/String;

    .line 109
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->helper:Lcom/foobnix/dao2/DatabaseUpgradeHelper;

    if-eqz v0, :cond_1

    .line 110
    invoke-virtual {v0}, Lcom/foobnix/dao2/DatabaseUpgradeHelper;->close()V

    .line 112
    :cond_1
    new-instance v0, Lcom/foobnix/dao2/DatabaseUpgradeHelper;

    invoke-direct {v0, p1, p2}, Lcom/foobnix/dao2/DatabaseUpgradeHelper;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/foobnix/ui2/AppDB;->helper:Lcom/foobnix/dao2/DatabaseUpgradeHelper;

    .line 115
    invoke-virtual {v0}, Lcom/foobnix/dao2/DatabaseUpgradeHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    .line 116
    new-instance p2, Lcom/foobnix/dao2/DaoMaster;

    invoke-direct {p2, p1}, Lcom/foobnix/dao2/DaoMaster;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 119
    invoke-virtual {p2}, Lcom/foobnix/dao2/DaoMaster;->newSession()Lcom/foobnix/dao2/DaoSession;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/AppDB;->daoSession:Lcom/foobnix/dao2/DaoSession;

    .line 121
    invoke-virtual {p1}, Lcom/foobnix/dao2/DaoSession;->getFileMetaDao()Lcom/foobnix/dao2/FileMetaDao;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    .line 123
    sget-boolean p1, Lcom/foobnix/pdf/info/AppsConfig;->IS_LOG:Z

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    .line 124
    sput-boolean p1, Lorg/greenrobot/greendao/query/QueryBuilder;->LOG_SQL:Z

    .line 125
    sput-boolean p1, Lorg/greenrobot/greendao/query/QueryBuilder;->LOG_VALUES:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 128
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public openDictDB(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 131
    new-instance v0, Lcom/foobnix/ui2/AppDB$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/foobnix/ui2/AppDB$1;-><init>(Lcom/foobnix/ui2/AppDB;Landroid/content/Context;Ljava/lang/String;)V

    .line 138
    invoke-virtual {v0}, Lcom/foobnix/dao2/DaoMaster$OpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    .line 139
    new-instance v0, Lcom/foobnix/dao2/DaoMaster;

    invoke-direct {v0, p1}, Lcom/foobnix/dao2/DaoMaster;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 140
    invoke-virtual {v0}, Lcom/foobnix/dao2/DaoMaster;->newSession()Lcom/foobnix/dao2/DaoSession;

    move-result-object p1

    .line 142
    invoke-virtual {p1}, Lcom/foobnix/dao2/DaoSession;->getDictMetaDao()Lcom/foobnix/dao2/DictMetaDao;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/AppDB;->dictMetaDao:Lcom/foobnix/dao2/DictMetaDao;

    .line 143
    const-string p1, "openDictDB open"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public save(Lcom/foobnix/dao2/FileMeta;)V
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v0, p1}, Lcom/foobnix/dao2/FileMetaDao;->save(Ljava/lang/Object;)V

    return-void
.end method

.method public saveAll(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;)V"
        }
    .end annotation

    .line 359
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    if-nez v0, :cond_0

    return-void

    .line 363
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v2, 0x0

    .line 364
    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "Save all begin"

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 365
    iget-object v2, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    const/4 v3, 0x1

    invoke-virtual {v2, p1, v3}, Lcom/foobnix/dao2/FileMetaDao;->insertOrReplaceInTx(Ljava/lang/Iterable;Z)V

    .line 366
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/16 v0, 0x3e8

    .line 367
    div-long/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Save all end"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public searchBy(Ljava/lang/String;Lcom/foobnix/ui2/AppDB$SORT_BY;Z)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/foobnix/ui2/AppDB$SORT_BY;",
            "Z)",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 523
    const-string v0, "%"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "searchBy"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v1, 0x0

    .line 525
    :try_start_0
    iget-object v3, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v3}, Lcom/foobnix/dao2/FileMetaDao;->queryBuilder()Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v3

    .line 526
    invoke-virtual {v3}, Lorg/greenrobot/greendao/query/QueryBuilder;->preferLocalizedStringOrder()Lorg/greenrobot/greendao/query/QueryBuilder;

    .line 529
    invoke-static {}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->values()[Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    move-result-object v4

    array-length v5, v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v6, v1

    :goto_0
    const-string v7, ""

    const/4 v8, 0x1

    if-ge v6, v5, :cond_1

    :try_start_1
    aget-object v9, v4, v6

    .line 530
    invoke-virtual {v9}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getDotPrefix()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 531
    invoke-virtual {v9}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getDotPrefix()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 533
    sget-object v4, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->LANGUAGES:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    if-ne v9, v4, :cond_2

    .line 534
    const-string v4, "("

    invoke-virtual {p1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v4, v8

    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v4, ")"

    invoke-virtual {p1, v4, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    const/4 v9, 0x0

    .line 542
    :cond_2
    :goto_1
    sget-object v4, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->TAGS:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    if-ne v9, v4, :cond_3

    .line 543
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v4, Lcom/foobnix/android/utils/StringDB;->DIVIDER:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 546
    :cond_3
    const-string v4, "-"

    filled-new-array {v9, p1, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 547
    const-string/jumbo v2, "\u00a0"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 548
    invoke-virtual {v9}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getProperty()Lorg/greenrobot/greendao/Property;

    move-result-object p1

    invoke-virtual {p1, v7}, Lorg/greenrobot/greendao/Property;->like(Ljava/lang/String;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object p1

    invoke-virtual {v9}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getProperty()Lorg/greenrobot/greendao/Property;

    move-result-object v0

    invoke-virtual {v0}, Lorg/greenrobot/greendao/Property;->isNull()Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v0

    new-array v2, v1, [Lorg/greenrobot/greendao/query/WhereCondition;

    invoke-virtual {v3, p1, v0, v2}, Lorg/greenrobot/greendao/query/QueryBuilder;->whereOr(Lorg/greenrobot/greendao/query/WhereCondition;Lorg/greenrobot/greendao/query/WhereCondition;[Lorg/greenrobot/greendao/query/WhereCondition;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v3

    goto :goto_2

    .line 550
    :cond_4
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 551
    const-string v2, " "

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "*"

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 552
    sget-object v2, Lcom/foobnix/android/utils/StringDB;->EXACTMATCHCHAR:Ljava/lang/String;

    sget-object v4, Lcom/foobnix/android/utils/StringDB;->DIVIDER:Ljava/lang/String;

    invoke-virtual {p1, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 554
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 557
    const-string v0, "searchBy-final"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz v9, :cond_5

    .line 560
    invoke-virtual {v9}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getProperty()Lorg/greenrobot/greendao/Property;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/greenrobot/greendao/Property;->like(Ljava/lang/String;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v0

    invoke-virtual {v9}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getProperty()Lorg/greenrobot/greendao/Property;

    move-result-object v2

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lorg/greenrobot/greendao/Property;->like(Ljava/lang/String;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object p1

    new-array v2, v1, [Lorg/greenrobot/greendao/query/WhereCondition;

    invoke-virtual {v3, v0, p1, v2}, Lorg/greenrobot/greendao/query/QueryBuilder;->whereOr(Lorg/greenrobot/greendao/query/WhereCondition;Lorg/greenrobot/greendao/query/WhereCondition;[Lorg/greenrobot/greendao/query/WhereCondition;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v3

    goto :goto_2

    .line 562
    :cond_5
    sget-object v0, Lcom/foobnix/dao2/FileMetaDao$Properties;->PathTxt:Lorg/greenrobot/greendao/Property;

    .line 563
    invoke-virtual {v0, p1}, Lorg/greenrobot/greendao/Property;->like(Ljava/lang/String;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v0

    sget-object v2, Lcom/foobnix/dao2/FileMetaDao$Properties;->Title:Lorg/greenrobot/greendao/Property;

    .line 564
    invoke-virtual {v2, p1}, Lorg/greenrobot/greendao/Property;->like(Ljava/lang/String;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v2

    new-array v4, v8, [Lorg/greenrobot/greendao/query/WhereCondition;

    sget-object v5, Lcom/foobnix/dao2/FileMetaDao$Properties;->Author:Lorg/greenrobot/greendao/Property;

    .line 565
    invoke-virtual {v5, p1}, Lorg/greenrobot/greendao/Property;->like(Ljava/lang/String;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object p1

    aput-object p1, v4, v1

    .line 562
    invoke-virtual {v3, v0, v2, v4}, Lorg/greenrobot/greendao/query/QueryBuilder;->whereOr(Lorg/greenrobot/greendao/query/WhereCondition;Lorg/greenrobot/greendao/query/WhereCondition;[Lorg/greenrobot/greendao/query/WhereCondition;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object v3

    .line 570
    :cond_6
    :goto_2
    sget-object p1, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsSearchBook:Lorg/greenrobot/greendao/Property;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/greenrobot/greendao/Property;->eq(Ljava/lang/Object;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object p1

    new-array v0, v1, [Lorg/greenrobot/greendao/query/WhereCondition;

    invoke-virtual {v3, p1, v0}, Lorg/greenrobot/greendao/query/QueryBuilder;->where(Lorg/greenrobot/greendao/query/WhereCondition;[Lorg/greenrobot/greendao/query/WhereCondition;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object p1

    .line 572
    sget-object v0, Lcom/foobnix/ui2/AppDB$SORT_BY;->RECENT_TIME:Lcom/foobnix/ui2/AppDB$SORT_BY;

    if-ne p2, v0, :cond_7

    .line 573
    sget-object v0, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsRecentTime:Lorg/greenrobot/greendao/Property;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/greenrobot/greendao/Property;->ge(Ljava/lang/Object;)Lorg/greenrobot/greendao/query/WhereCondition;

    move-result-object v0

    new-array v2, v1, [Lorg/greenrobot/greendao/query/WhereCondition;

    invoke-virtual {p1, v0, v2}, Lorg/greenrobot/greendao/query/QueryBuilder;->where(Lorg/greenrobot/greendao/query/WhereCondition;[Lorg/greenrobot/greendao/query/WhereCondition;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object p1

    :cond_7
    if-eqz p3, :cond_8

    .line 578
    new-array p3, v8, [Lorg/greenrobot/greendao/Property;

    invoke-virtual {p2}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getProperty()Lorg/greenrobot/greendao/Property;

    move-result-object v0

    aput-object v0, p3, v1

    invoke-virtual {p1, p3}, Lorg/greenrobot/greendao/query/QueryBuilder;->orderAsc([Lorg/greenrobot/greendao/Property;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object p1

    goto :goto_3

    .line 580
    :cond_8
    new-array p3, v8, [Lorg/greenrobot/greendao/Property;

    invoke-virtual {p2}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getProperty()Lorg/greenrobot/greendao/Property;

    move-result-object v0

    aput-object v0, p3, v1

    invoke-virtual {p1, p3}, Lorg/greenrobot/greendao/query/QueryBuilder;->orderDesc([Lorg/greenrobot/greendao/Property;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object p1

    .line 582
    :goto_3
    sget-object p3, Lcom/foobnix/ui2/AppDB$SORT_BY;->SERIES:Lcom/foobnix/ui2/AppDB$SORT_BY;

    if-ne p2, p3, :cond_9

    .line 583
    new-array p3, v8, [Lorg/greenrobot/greendao/Property;

    sget-object v0, Lcom/foobnix/dao2/FileMetaDao$Properties;->SIndex:Lorg/greenrobot/greendao/Property;

    aput-object v0, p3, v1

    invoke-virtual {p1, p3}, Lorg/greenrobot/greendao/query/QueryBuilder;->orderAsc([Lorg/greenrobot/greendao/Property;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object p1

    .line 587
    :cond_9
    sget-object p3, Lcom/foobnix/ui2/AppDB$SORT_BY;->TITLE:Lcom/foobnix/ui2/AppDB$SORT_BY;

    if-eq p2, p3, :cond_a

    .line 588
    new-array p2, v8, [Lorg/greenrobot/greendao/Property;

    sget-object p3, Lcom/foobnix/ui2/AppDB$SORT_BY;->TITLE:Lcom/foobnix/ui2/AppDB$SORT_BY;

    invoke-virtual {p3}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getProperty()Lorg/greenrobot/greendao/Property;

    move-result-object p3

    aput-object p3, p2, v1

    invoke-virtual {p1, p2}, Lorg/greenrobot/greendao/query/QueryBuilder;->orderAsc([Lorg/greenrobot/greendao/Property;)Lorg/greenrobot/greendao/query/QueryBuilder;

    move-result-object p1

    .line 592
    :cond_a
    invoke-virtual {p1}, Lorg/greenrobot/greendao/query/QueryBuilder;->list()Ljava/util/List;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 595
    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 596
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    return-object p1
.end method

.method public setIsSearchBook(Ljava/lang/String;Z)V
    .locals 1

    .line 291
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/AppDB;->load(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 293
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/foobnix/dao2/FileMeta;->setIsSearchBook(Ljava/lang/Boolean;)V

    .line 294
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/foobnix/ui2/AppDB;->update(Lcom/foobnix/dao2/FileMeta;)V

    :cond_0
    return-void
.end method

.method public update(Lcom/foobnix/dao2/FileMeta;)V
    .locals 1

    .line 299
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    if-eqz v0, :cond_0

    .line 300
    invoke-virtual {v0, p1}, Lcom/foobnix/dao2/FileMetaDao;->save(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public updateAll(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;)V"
        }
    .end annotation

    .line 371
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 377
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 378
    const-string v3, "udpdate all begin"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 379
    iget-object v3, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    invoke-virtual {v3, p1}, Lcom/foobnix/dao2/FileMetaDao;->updateInTx(Ljava/lang/Iterable;)V

    .line 380
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v1

    .line 381
    const-string v1, "update all end"

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 384
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public updateUpdate(Lcom/foobnix/dao2/FileMeta;)V
    .locals 1

    .line 305
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB;->fileMetaDao:Lcom/foobnix/dao2/FileMetaDao;

    if-eqz v0, :cond_0

    .line 306
    invoke-virtual {v0, p1}, Lcom/foobnix/dao2/FileMetaDao;->update(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
