.class public Lcom/foobnix/model/AppData;
.super Ljava/lang/Object;
.source "AppData.java"


# static fields
.field public static final LIMIT:I = 0x3

.field static inst:Lcom/foobnix/model/AppData;


# instance fields
.field recentCache:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field recentCacheTime:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    new-instance v0, Lcom/foobnix/model/AppData;

    invoke-direct {v0}, Lcom/foobnix/model/AppData;-><init>()V

    sput-object v0, Lcom/foobnix/model/AppData;->inst:Lcom/foobnix/model/AppData;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 387
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/foobnix/model/AppData;->recentCache:Ljava/util/List;

    const-wide/16 v0, 0x0

    .line 388
    iput-wide v0, p0, Lcom/foobnix/model/AppData;->recentCacheTime:J

    return-void
.end method

.method public static addSimpleMeta(Ljava/util/List;Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/model/SimpleMeta;",
            ">;",
            "Ljava/io/File;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 67
    invoke-static {p0, p1, v0}, Lcom/foobnix/model/AppData;->readSimpleMeta1(Ljava/util/List;Ljava/io/File;Z)V

    return-void
.end method

.method public static contains(Ljava/util/List;Ljava/lang/String;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 51
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/dao2/FileMeta;

    .line 52
    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static convert(Ljava/util/List;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/foobnix/model/SimpleMeta;",
            ">;"
        }
    .end annotation

    .line 120
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 121
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 122
    new-instance v2, Lcom/foobnix/model/SimpleMeta;

    invoke-direct {v2, v1}, Lcom/foobnix/model/SimpleMeta;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static get()Lcom/foobnix/model/AppData;
    .locals 1

    .line 47
    sget-object v0, Lcom/foobnix/model/AppData;->inst:Lcom/foobnix/model/AppData;

    return-object v0
.end method

.method private getAll(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/foobnix/model/SimpleMeta;",
            ">;"
        }
    .end annotation

    .line 255
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 256
    invoke-static {p1}, Lcom/foobnix/model/AppProfile;->getAllFiles(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 257
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 258
    invoke-static {v0, v1}, Lcom/foobnix/model/AppData;->addSimpleMeta(Ljava/util/List;Ljava/io/File;)V

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private getDictionaries(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 147
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 148
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->toLang:Ljava/lang/String;

    .line 149
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppState;->fromLang:Ljava/lang/String;

    .line 150
    invoke-static {p1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 152
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v3

    invoke-direct {v3, p2}, Lcom/foobnix/model/AppData;->getAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    .line 153
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/foobnix/model/SimpleMeta;

    .line 154
    invoke-virtual {v3}, Lcom/foobnix/model/SimpleMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    .line 155
    invoke-virtual {v3}, Lcom/foobnix/model/SimpleMeta;->getName()Ljava/lang/String;

    move-result-object v3

    .line 156
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "_"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    .line 161
    :cond_1
    :try_start_0
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 164
    :catch_0
    :try_start_1
    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 167
    :catch_1
    :try_start_2
    filled-new-array {v2, v1, p1}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 174
    :goto_1
    const-string v5, "getDictionaries"

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 175
    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :catch_2
    move-exception v3

    const/4 v4, 0x0

    .line 169
    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static getSimpleMeta(Ljava/io/File;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Lcom/foobnix/model/SimpleMeta;",
            ">;"
        }
    .end annotation

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x1

    .line 62
    invoke-static {v0, p0, v1}, Lcom/foobnix/model/AppData;->readSimpleMeta1(Ljava/util/List;Ljava/io/File;Z)V

    return-object v0
.end method

.method public static getTestFileName()Ljava/io/File;
    .locals 5

    .line 131
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->syncTestFolder:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    .line 132
    invoke-static {v3}, Lcom/foobnix/android/utils/Apps;->getApplicationName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v4, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-static {v4}, Lcom/foobnix/android/utils/Apps;->getVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/foobnix/pdf/info/AppsConfig;->MUPDF_FZ_VERSION:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "t+_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".txt"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static readSimpleMeta1(Ljava/util/List;Ljava/io/File;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/model/SimpleMeta;",
            ">;",
            "Ljava/io/File;",
            "Z)V"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 72
    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 74
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_1

    .line 78
    :cond_1
    invoke-static {p1}, Lcom/foobnix/android/utils/IO;->readString(Ljava/io/File;)Ljava/lang/String;

    move-result-object p2

    .line 79
    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    .line 84
    :try_start_0
    new-instance v1, Lorg/librera/JSONArray;

    invoke-direct {v1, p2}, Lorg/librera/JSONArray;-><init>(Ljava/lang/String;)V

    move p2, v0

    .line 85
    :goto_0
    invoke-virtual {v1}, Lorg/librera/JSONArray;->length()I

    move-result v2

    if-ge p2, v2, :cond_3

    .line 86
    invoke-virtual {v1, p2}, Lorg/librera/JSONArray;->getJSONObject(I)Lorg/librera/LinkedJSONObject;

    move-result-object v2

    .line 87
    new-instance v3, Lcom/foobnix/model/SimpleMeta;

    invoke-direct {v3}, Lcom/foobnix/model/SimpleMeta;-><init>()V

    .line 88
    sget-object v4, Lcom/foobnix/model/SimpleMeta;->JSON_NAME:Ljava/lang/String;

    invoke-virtual {v2, v4}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/foobnix/model/SimpleMeta;->name:Ljava/lang/String;

    .line 89
    sget-object v4, Lcom/foobnix/model/SimpleMeta;->JSON_PATH:Ljava/lang/String;

    invoke-virtual {v2, v4}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/foobnix/model/SimpleMeta;->path:Ljava/lang/String;

    .line 90
    sget-object v4, Lcom/foobnix/model/SimpleMeta;->JSON_TIME:Ljava/lang/String;

    invoke-virtual {v2, v4}, Lorg/librera/LinkedJSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v3, Lcom/foobnix/model/SimpleMeta;->time:J

    .line 91
    iput-object p1, v3, Lcom/foobnix/model/SimpleMeta;->file:Ljava/io/File;

    .line 92
    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-void

    :catch_0
    move-exception p0

    .line 95
    new-array p1, v0, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static writeSimpleMeta(Ljava/util/List;Ljava/io/File;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/model/SimpleMeta;",
            ">;",
            "Ljava/io/File;",
            ")V"
        }
    .end annotation

    .line 101
    new-instance v0, Lorg/librera/JSONArray;

    invoke-direct {v0}, Lorg/librera/JSONArray;-><init>()V

    .line 102
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/model/SimpleMeta;

    .line 103
    new-instance v2, Lorg/librera/LinkedJSONObject;

    invoke-direct {v2}, Lorg/librera/LinkedJSONObject;-><init>()V

    .line 105
    :try_start_0
    sget-object v3, Lcom/foobnix/model/SimpleMeta;->JSON_NAME:Ljava/lang/String;

    iget-object v4, v1, Lcom/foobnix/model/SimpleMeta;->name:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 106
    sget-object v3, Lcom/foobnix/model/SimpleMeta;->JSON_PATH:Ljava/lang/String;

    iget-object v4, v1, Lcom/foobnix/model/SimpleMeta;->path:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 107
    sget-object v3, Lcom/foobnix/model/SimpleMeta;->JSON_TIME:Ljava/lang/String;

    iget-wide v4, v1, Lcom/foobnix/model/SimpleMeta;->time:J

    invoke-virtual {v2, v3, v4, v5}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;J)Lorg/librera/LinkedJSONObject;
    :try_end_0
    .catch Lorg/librera/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    const/4 v3, 0x0

    .line 109
    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v3}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 111
    :goto_1
    invoke-virtual {v0, v2}, Lorg/librera/JSONArray;->put(Ljava/lang/Object;)Lorg/librera/JSONArray;

    .line 112
    const-string/jumbo v1, "writeSimpleMeta"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    .line 115
    :cond_0
    invoke-static {p1, v0}, Lcom/foobnix/android/utils/IO;->writeObjAsync(Ljava/io/File;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public add(Lcom/foobnix/model/SimpleMeta;Ljava/io/File;)V
    .locals 3

    const-wide/16 v0, 0x0

    .line 183
    iput-wide v0, p0, Lcom/foobnix/model/AppData;->recentCacheTime:J

    .line 184
    invoke-static {p2}, Lcom/foobnix/model/AppData;->getSimpleMeta(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 186
    invoke-static {p1}, Lcom/foobnix/model/SimpleMeta;->SyncSimpleMeta(Lcom/foobnix/model/SimpleMeta;)Lcom/foobnix/model/SimpleMeta;

    move-result-object v1

    .line 187
    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 188
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 190
    invoke-static {v0, p2}, Lcom/foobnix/model/AppData;->writeSimpleMeta(Ljava/util/List;Ljava/io/File;)V

    .line 191
    invoke-virtual {p1}, Lcom/foobnix/model/SimpleMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    iget-wide v1, p1, Lcom/foobnix/model/SimpleMeta;->time:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string v1, "SAVE Recent"

    filled-new-array {v1, v0, p2, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Objects-save-add"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 192
    invoke-static {}, Lcom/foobnix/pdf/info/widget/RecentUpates;->updateAll()V

    return-void
.end method

.method public addExclue(Ljava/lang/String;)V
    .locals 1

    .line 277
    new-instance v0, Lcom/foobnix/model/SimpleMeta;

    invoke-direct {v0, p1}, Lcom/foobnix/model/SimpleMeta;-><init>(Ljava/lang/String;)V

    sget-object p1, Lcom/foobnix/model/AppProfile;->syncExclude:Ljava/io/File;

    invoke-virtual {p0, v0, p1}, Lcom/foobnix/model/AppData;->add(Lcom/foobnix/model/SimpleMeta;Ljava/io/File;)V

    return-void
.end method

.method public addFavorite(Lcom/foobnix/model/SimpleMeta;)V
    .locals 1

    .line 271
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncFavorite:Ljava/io/File;

    invoke-virtual {p0, p1, v0}, Lcom/foobnix/model/AppData;->add(Lcom/foobnix/model/SimpleMeta;Ljava/io/File;)V

    .line 272
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;

    invoke-direct {v0}, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;-><init>()V

    .line 273
    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public addRecent(Lcom/foobnix/model/SimpleMeta;)V
    .locals 4

    .line 264
    iget-wide v0, p1, Lcom/foobnix/model/SimpleMeta;->time:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 265
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/foobnix/model/SimpleMeta;->time:J

    .line 267
    :cond_0
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncRecent:Ljava/io/File;

    invoke-virtual {p0, p1, v0}, Lcom/foobnix/model/AppData;->add(Lcom/foobnix/model/SimpleMeta;Ljava/io/File;)V

    return-void
.end method

.method public calculateHash(Ljava/util/List;)J
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/model/SimpleMeta;",
            ">;)J"
        }
    .end annotation

    .line 371
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-wide/16 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/foobnix/model/SimpleMeta;

    .line 372
    iget-object v3, v2, Lcom/foobnix/model/SimpleMeta;->name:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    iget-object v2, v2, Lcom/foobnix/model/SimpleMeta;->path:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v3, v2

    int-to-long v2, v3

    add-long/2addr v0, v2

    goto :goto_0

    .line 374
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isEnableTextReplacement:Z

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    int-to-long v2, p1

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public clearAll(Ljava/lang/String;)V
    .locals 2

    const-wide/16 v0, 0x0

    .line 246
    iput-wide v0, p0, Lcom/foobnix/model/AppData;->recentCacheTime:J

    .line 247
    invoke-static {p1}, Lcom/foobnix/model/AppProfile;->getAllFiles(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 248
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 249
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1, v0}, Lcom/foobnix/model/AppData;->writeSimpleMeta(Ljava/util/List;Ljava/io/File;)V

    goto :goto_0

    .line 251
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/widget/RecentUpates;->updateAll()V

    return-void
.end method

.method public clearFavorites()V
    .locals 1

    .line 283
    const-string v0, "app-Favorite.json"

    invoke-virtual {p0, v0}, Lcom/foobnix/model/AppData;->clearAll(Ljava/lang/String;)V

    return-void
.end method

.method public clearRecents()V
    .locals 1

    .line 287
    const-string v0, "app-Recent.json"

    invoke-virtual {p0, v0}, Lcom/foobnix/model/AppData;->clearAll(Ljava/lang/String;)V

    return-void
.end method

.method public getAllExcluded()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/model/SimpleMeta;",
            ">;"
        }
    .end annotation

    .line 433
    const-string v0, "app-Exclude.json"

    invoke-direct {p0, v0}, Lcom/foobnix/model/AppData;->getAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getAllFavoriteFiles(Z)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 303
    const-string v0, "getAllFavoriteFiles-check"

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getAllFavoriteFiles"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 305
    const-string v0, "app-Favorite.json"

    invoke-direct {p0, v0}, Lcom/foobnix/model/AppData;->getAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 307
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 309
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v2

    invoke-virtual {v2}, Lcom/foobnix/ui2/AppDB;->clearAllFavorites()V

    .line 311
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/foobnix/model/SimpleMeta;

    .line 312
    invoke-static {v2}, Lcom/foobnix/model/SimpleMeta;->SyncSimpleMeta(Lcom/foobnix/model/SimpleMeta;)Lcom/foobnix/model/SimpleMeta;

    move-result-object v2

    .line 314
    new-instance v3, Ljava/io/File;

    invoke-virtual {v2}, Lcom/foobnix/model/SimpleMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2}, Lcom/foobnix/model/SimpleMeta;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/foobnix/pdf/info/Clouds;->isCloudFile(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 315
    :cond_1
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v3

    invoke-virtual {v2}, Lcom/foobnix/model/SimpleMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v3

    const/4 v4, 0x1

    .line 316
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/foobnix/dao2/FileMeta;->setIsStar(Ljava/lang/Boolean;)V

    .line 317
    iget-wide v5, v2, Lcom/foobnix/model/SimpleMeta;->time:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/foobnix/dao2/FileMeta;->setIsStarTime(Ljava/lang/Long;)V

    .line 318
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/foobnix/dao2/FileMeta;->setIsSearchBook(Ljava/lang/Boolean;)V

    const/4 v2, 0x0

    .line 319
    invoke-virtual {v3, v2}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 320
    invoke-interface {v1, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 321
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 322
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/foobnix/ui2/AppDB;->update(Lcom/foobnix/dao2/FileMeta;)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    const/4 p1, 0x3

    .line 326
    invoke-static {v1, v0, p1}, Lorg/ebookdroid/common/settings/books/SharedBooks;->updateProgress(Ljava/util/List;ZI)V

    .line 329
    :cond_3
    :try_start_0
    sget-object p1, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_DATE:Ljava/util/Comparator;

    invoke-static {v1, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 331
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 334
    :goto_1
    invoke-static {v1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    return-object v1
.end method

.method public getAllFavoriteFolders()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 339
    const-string v0, "app-Favorite.json"

    invoke-direct {p0, v0}, Lcom/foobnix/model/AppData;->getAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 341
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 342
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/foobnix/model/SimpleMeta;

    .line 344
    new-instance v3, Ljava/io/File;

    invoke-virtual {v2}, Lcom/foobnix/model/SimpleMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2}, Lcom/foobnix/model/SimpleMeta;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/foobnix/pdf/info/Clouds;->isCloudDir(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 345
    :cond_1
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v3

    invoke-virtual {v2}, Lcom/foobnix/model/SimpleMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v3

    const/4 v4, 0x1

    .line 346
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/foobnix/dao2/FileMeta;->setIsStar(Ljava/lang/Boolean;)V

    .line 347
    invoke-virtual {v2}, Lcom/foobnix/model/SimpleMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/foobnix/dao2/FileMeta;->setPathTxt(Ljava/lang/String;)V

    const/4 v4, 0x0

    .line 348
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/foobnix/dao2/FileMeta;->setIsSearchBook(Ljava/lang/Boolean;)V

    .line 349
    iget-wide v4, v2, Lcom/foobnix/model/SimpleMeta;->time:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/foobnix/dao2/FileMeta;->setIsStarTime(Ljava/lang/Long;)V

    const/4 v2, 0x3

    .line 350
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 351
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 355
    :cond_2
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_DATE:Ljava/util/Comparator;

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 356
    invoke-static {v1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    return-object v1
.end method

.method public getAllRecent(Z)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 392
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/foobnix/model/AppData;->recentCacheTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    const-string v1, "getAllRecent"

    if-gez v0, :cond_0

    .line 393
    const-string p1, "getAllRecent-check cache"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 394
    iget-object p1, p0, Lcom/foobnix/model/AppData;->recentCache:Ljava/util/List;

    return-object p1

    .line 396
    :cond_0
    const-string v0, "getAllRecent-check update"

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v0, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 398
    const-string v0, "app-Recent.json"

    invoke-direct {p0, v0}, Lcom/foobnix/model/AppData;->getAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 399
    sget-object v2, Lcom/foobnix/pdf/info/FileMetaComparators;->SIMPLE_META_BY_TIME:Ljava/util/Comparator;

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 v2, 0x0

    .line 401
    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v1, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 402
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 404
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/foobnix/model/SimpleMeta;

    .line 405
    invoke-static {v3}, Lcom/foobnix/model/SimpleMeta;->SyncSimpleMeta(Lcom/foobnix/model/SimpleMeta;)Lcom/foobnix/model/SimpleMeta;

    move-result-object v3

    .line 407
    new-instance v4, Ljava/io/File;

    invoke-virtual {v3}, Lcom/foobnix/model/SimpleMeta;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4

    if-nez v4, :cond_1

    .line 408
    invoke-virtual {v3}, Lcom/foobnix/model/SimpleMeta;->getPath()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "getAllRecent can\'t find file"

    invoke-static {v4, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    .line 412
    :cond_1
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v4

    invoke-virtual {v3}, Lcom/foobnix/model/SimpleMeta;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v4

    .line 413
    invoke-interface {v1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_0

    :cond_2
    if-eqz p1, :cond_3

    .line 416
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 417
    invoke-static {v4}, Lcom/foobnix/ui2/FileMetaCore;->reUpdateIfNeed(Lcom/foobnix/dao2/FileMeta;)V

    .line 420
    :cond_3
    iget-wide v5, v3, Lcom/foobnix/model/SimpleMeta;->time:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/foobnix/dao2/FileMeta;->setIsRecentTime(Ljava/lang/Long;)V

    .line 421
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    if-eqz p1, :cond_5

    const/4 p1, 0x3

    .line 425
    invoke-static {v1, v2, p1}, Lorg/ebookdroid/common/settings/books/SharedBooks;->updateProgress(Ljava/util/List;ZI)V

    .line 427
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/foobnix/model/AppData;->recentCacheTime:J

    .line 428
    iput-object v1, p0, Lcom/foobnix/model/AppData;->recentCache:Ljava/util/List;

    return-object v1
.end method

.method public getAllRecentSimple()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/model/SimpleMeta;",
            ">;"
        }
    .end annotation

    .line 384
    const-string v0, "app-Recent.json"

    invoke-direct {p0, v0}, Lcom/foobnix/model/AppData;->getAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getAllSyncBooks()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 292
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 294
    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_BOOKS:Ljava/io/File;

    sget-object v2, Lcom/foobnix/pdf/info/ExtUtils;->browseExts:Ljava/util/List;

    invoke-static {v0, v1, v2}, Lcom/foobnix/pdf/info/io/SearchCore;->search(Ljava/util/List;Ljava/io/File;Ljava/util/List;)V

    .line 296
    sget-object v1, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_SYNC_DATE:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 297
    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    return-object v0
.end method

.method public getAllTestedBooks()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 437
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 438
    invoke-static {}, Lcom/foobnix/model/AppData;->getTestFileName()Ljava/io/File;

    move-result-object v1

    .line 441
    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, v1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 443
    const-string v1, ""

    .line 444
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 445
    const-string v4, "Error"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 446
    new-instance v4, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v4, v1}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    move-object v1, v3

    goto :goto_0

    .line 450
    :cond_1
    const-string v3, "Finish"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 451
    new-instance v3, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v3, v1}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 453
    :cond_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    const/4 v2, 0x0

    .line 455
    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public getAllTextReplaces()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/model/SimpleMeta;",
            ">;"
        }
    .end annotation

    .line 361
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File;

    const-string v2, "app-TextReplacement.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 362
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 363
    invoke-static {v1, v0}, Lcom/foobnix/model/AppData;->addSimpleMeta(Ljava/util/List;Ljava/io/File;)V

    .line 365
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_DATE_SIMPLE_META:Ljava/util/Comparator;

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v1
.end method

.method public getWebDictionaries(Ljava/lang/String;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 138
    const-string v0, "app-WebDict.json"

    invoke-direct {p0, p1, v0}, Lcom/foobnix/model/AppData;->getDictionaries(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method public getWebSearch(Ljava/lang/String;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 142
    const-string v0, "app-WebSearch.json"

    invoke-direct {p0, p1, v0}, Lcom/foobnix/model/AppData;->getDictionaries(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method public removeAll(Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;)V
    .locals 6

    const-wide/16 v0, 0x0

    .line 203
    iput-wide v0, p0, Lcom/foobnix/model/AppData;->recentCacheTime:J

    .line 204
    invoke-static {p2}, Lcom/foobnix/model/AppProfile;->getAllFiles(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    .line 205
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 206
    invoke-static {v0}, Lcom/foobnix/model/AppData;->getSimpleMeta(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    .line 208
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    .line 209
    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 210
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/foobnix/model/SimpleMeta;

    .line 211
    invoke-virtual {v4}, Lcom/foobnix/model/SimpleMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 212
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    const/4 v3, 0x1

    goto :goto_1

    :cond_2
    if-eqz v3, :cond_0

    .line 217
    invoke-static {v1, v0}, Lcom/foobnix/model/AppData;->writeSimpleMeta(Ljava/util/List;Ljava/io/File;)V

    goto :goto_0

    .line 220
    :cond_3
    invoke-static {}, Lcom/foobnix/pdf/info/widget/RecentUpates;->updateAll()V

    return-void
.end method

.method public removeExcluded(Lcom/foobnix/dao2/FileMeta;)V
    .locals 1

    .line 242
    const-string v0, "app-Exclude.json"

    invoke-virtual {p0, p1, v0}, Lcom/foobnix/model/AppData;->removeAll(Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;)V

    return-void
.end method

.method public removeFavorite(Lcom/foobnix/dao2/FileMeta;)V
    .locals 1

    .line 231
    const-string v0, "app-Favorite.json"

    invoke-virtual {p0, p1, v0}, Lcom/foobnix/model/AppData;->removeAll(Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;)V

    .line 232
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;

    invoke-direct {v0}, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;-><init>()V

    .line 233
    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public removeFavorite(Ljava/lang/String;)V
    .locals 1

    .line 236
    new-instance v0, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v0, p1}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    const-string p1, "app-Favorite.json"

    invoke-virtual {p0, v0, p1}, Lcom/foobnix/model/AppData;->removeAll(Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;)V

    .line 237
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;

    invoke-direct {v0}, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;-><init>()V

    .line 238
    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public declared-synchronized removeIt(Lcom/foobnix/model/SimpleMeta;)V
    .locals 2

    monitor-enter p0

    .line 196
    :try_start_0
    iget-object v0, p1, Lcom/foobnix/model/SimpleMeta;->file:Ljava/io/File;

    invoke-static {v0}, Lcom/foobnix/model/AppData;->getSimpleMeta(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 197
    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 198
    iget-object v1, p1, Lcom/foobnix/model/SimpleMeta;->file:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/foobnix/model/AppData;->writeSimpleMeta(Ljava/util/List;Ljava/io/File;)V

    .line 199
    const-string v0, "AppData removeFavorite"

    invoke-virtual {p1}, Lcom/foobnix/model/SimpleMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 200
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public removeRecent(Lcom/foobnix/dao2/FileMeta;)V
    .locals 2

    .line 224
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "removeRecent"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 225
    const-string v0, "app-Recent.json"

    invoke-virtual {p0, p1, v0}, Lcom/foobnix/model/AppData;->removeAll(Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;)V

    .line 226
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;

    invoke-direct {v0}, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;-><init>()V

    .line 227
    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public saveAllTextReplaces(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/model/SimpleMeta;",
            ">;)V"
        }
    .end annotation

    .line 379
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File;

    const-string v2, "app-TextReplacement.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 380
    invoke-static {p1, v0}, Lcom/foobnix/model/AppData;->writeSimpleMeta(Ljava/util/List;Ljava/io/File;)V

    return-void
.end method
