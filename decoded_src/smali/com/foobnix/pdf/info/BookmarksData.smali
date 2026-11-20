.class public Lcom/foobnix/pdf/info/BookmarksData;
.super Ljava/lang/Object;
.source "BookmarksData.java"


# static fields
.field static final BY_PERCENT:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;"
        }
    .end annotation
.end field

.field static final BY_TIME:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;"
        }
    .end annotation
.end field

.field static final instance:Lcom/foobnix/pdf/info/BookmarksData;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    new-instance v0, Lcom/foobnix/pdf/info/BookmarksData;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/BookmarksData;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/BookmarksData;->instance:Lcom/foobnix/pdf/info/BookmarksData;

    .line 186
    new-instance v0, Lcom/foobnix/pdf/info/BookmarksData$1;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/BookmarksData$1;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/BookmarksData;->BY_PERCENT:Ljava/util/Comparator;

    .line 194
    new-instance v0, Lcom/foobnix/pdf/info/BookmarksData$2;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/BookmarksData$2;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/BookmarksData;->BY_TIME:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get()Lcom/foobnix/pdf/info/BookmarksData;
    .locals 1

    .line 30
    sget-object v0, Lcom/foobnix/pdf/info/BookmarksData;->instance:Lcom/foobnix/pdf/info/BookmarksData;

    return-object v0
.end method


# virtual methods
.method public add(Lcom/foobnix/model/AppBookmark;)V
    .locals 5

    const-string v0, ""

    .line 35
    iget v1, p1, Lcom/foobnix/model/AppBookmark;->p:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-object v2, p1, Lcom/foobnix/model/AppBookmark;->text:Ljava/lang/String;

    iget-object v3, p1, Lcom/foobnix/model/AppBookmark;->path:Ljava/lang/String;

    const-string v4, "add"

    filled-new-array {v4, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "BookmarksData"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 38
    iget v1, p1, Lcom/foobnix/model/AppBookmark;->p:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    const/4 v1, 0x0

    .line 39
    iput v1, p1, Lcom/foobnix/model/AppBookmark;->p:F

    .line 42
    :cond_0
    :try_start_0
    sget-object v1, Lcom/foobnix/model/AppProfile;->syncBookmarks:Ljava/io/File;

    invoke-static {v1}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v1

    .line 43
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p1, Lcom/foobnix/model/AppBookmark;->t:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/foobnix/android/utils/Objects;->toJSONObject(Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 44
    sget-object p1, Lcom/foobnix/model/AppProfile;->syncBookmarks:Ljava/io/File;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/IO;->writeObjAsync(Ljava/io/File;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 46
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public cleanBookmarks()V
    .locals 2

    .line 210
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    const-string v1, "app-Bookmarks.json"

    invoke-virtual {v0, v1}, Lcom/foobnix/model/AppData;->clearAll(Ljava/lang/String;)V

    return-void
.end method

.method public getAll()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;"
        }
    .end annotation

    .line 102
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 106
    :try_start_0
    const-string v1, "app-Bookmarks.json"

    invoke-static {v1}, Lcom/foobnix/model/AppProfile;->getAllFiles(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 107
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 108
    invoke-static {v2}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v3

    .line 111
    invoke-virtual {v3}, Lorg/librera/LinkedJSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    .line 112
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 113
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 115
    new-instance v6, Lcom/foobnix/model/AppBookmark;

    invoke-direct {v6}, Lcom/foobnix/model/AppBookmark;-><init>()V

    .line 116
    iput-object v2, v6, Lcom/foobnix/model/AppBookmark;->file:Ljava/io/File;

    .line 117
    invoke-virtual {v3, v5}, Lorg/librera/LinkedJSONObject;->getJSONObject(Ljava/lang/String;)Lorg/librera/LinkedJSONObject;

    move-result-object v5

    .line 118
    invoke-static {v6, v5}, Lcom/foobnix/android/utils/Objects;->loadFromJson(Ljava/lang/Object;Lorg/librera/LinkedJSONObject;)V

    .line 119
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const/4 v2, 0x0

    .line 123
    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 135
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "getAll-size"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 136
    sget-object v1, Lcom/foobnix/pdf/info/BookmarksData;->BY_TIME:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method public declared-synchronized getAll(Landroid/content/Context;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 73
    :try_start_0
    const-string v0, "AppBookmark-get"

    const-string v1, "getAll"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 75
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/BookmarksData;->getAll()Ljava/util/List;

    move-result-object v0

    .line 76
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 77
    sget v2, Lcom/foobnix/pdf/info/R$string;->fast_bookmark:I

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 78
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 79
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/foobnix/model/AppBookmark;

    .line 81
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowOnlyAvailabeBooks:Z

    if-eqz v3, :cond_1

    .line 82
    new-instance v3, Ljava/io/File;

    invoke-virtual {v2}, Lcom/foobnix/model/AppBookmark;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_1

    .line 83
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 88
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowFastBookmarks:Z

    if-nez v3, :cond_0

    .line 89
    iget-object v2, v2, Lcom/foobnix/model/AppBookmark;->text:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 90
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 96
    :cond_2
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public getBookmarksByBook(Ljava/io/File;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 67
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    return-object p1

    .line 69
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/BookmarksData;->getBookmarksByBook(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getBookmarksByBook(Ljava/lang/String;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;"
        }
    .end annotation

    .line 143
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 146
    const-string v1, "app-Bookmarks.json"

    invoke-static {v1}, Lcom/foobnix/model/AppProfile;->getAllFiles(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 147
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 148
    invoke-static {v2}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v3

    .line 150
    :try_start_0
    invoke-virtual {v3}, Lorg/librera/LinkedJSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    .line 151
    :cond_1
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 152
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 154
    new-instance v6, Lcom/foobnix/model/AppBookmark;

    invoke-direct {v6}, Lcom/foobnix/model/AppBookmark;-><init>()V

    .line 155
    iput-object v2, v6, Lcom/foobnix/model/AppBookmark;->file:Ljava/io/File;

    .line 156
    invoke-virtual {v3, v5}, Lorg/librera/LinkedJSONObject;->getJSONObject(Ljava/lang/String;)Lorg/librera/LinkedJSONObject;

    move-result-object v5

    .line 157
    invoke-static {v6, v5}, Lcom/foobnix/android/utils/Objects;->loadFromJson(Ljava/lang/Object;Lorg/librera/LinkedJSONObject;)V

    .line 158
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 159
    invoke-virtual {v6}, Lcom/foobnix/model/AppBookmark;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 160
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 161
    iput-object p1, v6, Lcom/foobnix/model/AppBookmark;->path:Ljava/lang/String;

    .line 162
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    const/4 v3, 0x0

    .line 166
    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto :goto_0

    .line 171
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p1, v1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "getBookmarksByBook"

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 172
    sget-object p1, Lcom/foobnix/pdf/info/BookmarksData;->BY_PERCENT:Ljava/util/Comparator;

    invoke-static {v0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method public getBookmarksMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;>;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public hasBookmark(Ljava/lang/String;II)Z
    .locals 2

    .line 177
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/BookmarksData;->getBookmarksByBook(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 178
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/model/AppBookmark;

    .line 179
    invoke-virtual {v0}, Lcom/foobnix/model/AppBookmark;->getPercent()F

    move-result v0

    int-to-float v1, p3

    mul-float/2addr v0, v1

    int-to-float v1, p2

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public remove(Lcom/foobnix/model/AppBookmark;)V
    .locals 5

    const-string v0, ""

    .line 52
    iget-wide v1, p1, Lcom/foobnix/model/AppBookmark;->t:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object v2, p1, Lcom/foobnix/model/AppBookmark;->file:Ljava/io/File;

    const-string v3, "remove"

    filled-new-array {v3, v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "BookmarksData"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 55
    :try_start_0
    iget-object v1, p1, Lcom/foobnix/model/AppBookmark;->file:Ljava/io/File;

    invoke-static {v1}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v1

    .line 56
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p1, Lcom/foobnix/model/AppBookmark;->t:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/librera/LinkedJSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 57
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p1, Lcom/foobnix/model/AppBookmark;->t:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/librera/LinkedJSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 59
    :cond_0
    iget-object p1, p1, Lcom/foobnix/model/AppBookmark;->file:Ljava/io/File;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/IO;->writeObjAsync(Ljava/io/File;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 61
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method
