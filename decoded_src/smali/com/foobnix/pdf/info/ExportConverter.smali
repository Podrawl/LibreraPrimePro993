.class public Lcom/foobnix/pdf/info/ExportConverter;
.super Ljava/lang/Object;
.source "ExportConverter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static copyPlaylists()V
    .locals 7

    .line 37
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    const-string v2, "Librera/Playlist"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 38
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 41
    sget-object v1, Lcom/foobnix/model/AppProfile;->syncPlaylist:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 42
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 43
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "copyPlaylists"

    invoke-static {v5, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 44
    new-instance v4, Ljava/io/File;

    sget-object v5, Lcom/foobnix/model/AppProfile;->syncPlaylist:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/IO;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static covertJSONtoNew(Landroid/content/Context;Ljava/io/File;)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 50
    const-string v1, "Error covertJSONtoNew"

    const-string v0, "covertJSONtoNew"

    filled-new-array/range {p1 .. p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 53
    invoke-static/range {p1 .. p1}, Lcom/foobnix/android/utils/IO;->readString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 54
    new-instance v2, Lorg/librera/LinkedJSONObject;

    invoke-direct {v2, v0}, Lorg/librera/LinkedJSONObject;-><init>(Ljava/lang/String;)V

    .line 57
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncState:Ljava/io/File;

    const-string v3, "pdf"

    invoke-virtual {v2, v3}, Lorg/librera/LinkedJSONObject;->getJSONObject(Ljava/lang/String;)Lorg/librera/LinkedJSONObject;

    move-result-object v3

    invoke-virtual {v3}, Lorg/librera/LinkedJSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/foobnix/android/utils/IO;->writeString(Ljava/io/File;Ljava/lang/String;)Z

    .line 58
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncCSS:Ljava/io/File;

    const-string v3, "BookCSS"

    invoke-virtual {v2, v3}, Lorg/librera/LinkedJSONObject;->getJSONObject(Ljava/lang/String;)Lorg/librera/LinkedJSONObject;

    move-result-object v3

    invoke-virtual {v3}, Lorg/librera/LinkedJSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/foobnix/android/utils/IO;->writeString(Ljava/io/File;Ljava/lang/String;)Z

    .line 60
    const-string v0, "Recent"

    invoke-virtual {v2, v0}, Lorg/librera/LinkedJSONObject;->getJSONArray(Ljava/lang/String;)Lorg/librera/JSONArray;

    move-result-object v0

    .line 61
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v5, 0x0

    move v6, v5

    .line 62
    :goto_0
    invoke-virtual {v0}, Lorg/librera/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_0

    .line 63
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v7

    new-instance v8, Lcom/foobnix/model/SimpleMeta;

    invoke-virtual {v0, v6}, Lorg/librera/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    int-to-long v10, v6

    sub-long v10, v3, v10

    invoke-direct {v8, v9, v10, v11}, Lcom/foobnix/model/SimpleMeta;-><init>(Ljava/lang/String;J)V

    invoke-virtual {v7, v8}, Lcom/foobnix/model/AppData;->addRecent(Lcom/foobnix/model/SimpleMeta;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 66
    :cond_0
    const-string v0, "StarsBook"

    invoke-virtual {v2, v0}, Lorg/librera/LinkedJSONObject;->getJSONArray(Ljava/lang/String;)Lorg/librera/JSONArray;

    move-result-object v0

    move v3, v5

    .line 67
    :goto_1
    invoke-virtual {v0}, Lorg/librera/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 68
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v4

    new-instance v6, Lcom/foobnix/model/SimpleMeta;

    invoke-virtual {v0, v3}, Lorg/librera/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v7

    int-to-long v8, v3

    invoke-direct {v6, v7, v8, v9}, Lcom/foobnix/model/SimpleMeta;-><init>(Ljava/lang/String;J)V

    invoke-virtual {v4, v6}, Lcom/foobnix/model/AppData;->addFavorite(Lcom/foobnix/model/SimpleMeta;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 71
    :cond_1
    const-string v0, "StarsFolder"

    invoke-virtual {v2, v0}, Lorg/librera/LinkedJSONObject;->getJSONArray(Ljava/lang/String;)Lorg/librera/JSONArray;

    move-result-object v0

    move v3, v5

    .line 72
    :goto_2
    invoke-virtual {v0}, Lorg/librera/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 73
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v4

    new-instance v6, Lcom/foobnix/model/SimpleMeta;

    invoke-virtual {v0, v3}, Lorg/librera/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v7

    int-to-long v8, v3

    invoke-direct {v6, v7, v8, v9}, Lcom/foobnix/model/SimpleMeta;-><init>(Ljava/lang/String;J)V

    invoke-virtual {v4, v6}, Lcom/foobnix/model/AppData;->addFavorite(Lcom/foobnix/model/SimpleMeta;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 76
    :cond_2
    const-string v0, "TAGS"

    invoke-virtual {v2, v0}, Lorg/librera/LinkedJSONObject;->getJSONArray(Ljava/lang/String;)Lorg/librera/JSONArray;

    move-result-object v0

    move v3, v5

    .line 77
    :goto_3
    invoke-virtual {v0}, Lorg/librera/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_3

    .line 78
    invoke-virtual {v0, v3}, Lorg/librera/JSONArray;->getJSONObject(I)Lorg/librera/LinkedJSONObject;

    move-result-object v4

    .line 79
    const-string v6, "path"

    invoke-virtual {v4, v6}, Lorg/librera/LinkedJSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 80
    const-string v6, "tag"

    invoke-virtual {v4, v6}, Lorg/librera/LinkedJSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 84
    :cond_3
    invoke-static {}, Lcom/foobnix/model/TagData;->restoreTags()V

    .line 86
    const-string v0, "BOOKS"

    invoke-virtual {v2, v0}, Lorg/librera/LinkedJSONObject;->getJSONObject(Ljava/lang/String;)Lorg/librera/LinkedJSONObject;

    move-result-object v0

    .line 87
    invoke-virtual {v0}, Lorg/librera/LinkedJSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    .line 88
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 90
    sget-object v6, Lcom/foobnix/model/AppProfile;->syncProgress:Ljava/io/File;

    invoke-static {v6}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v6

    .line 91
    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x2

    const-string v11, ""

    const/4 v12, 0x1

    if-eqz v7, :cond_7

    .line 93
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v7}, Lorg/librera/LinkedJSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 94
    const-string v13, "\\\""

    invoke-virtual {v7, v13, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    const-string v13, "\\"

    invoke-virtual {v7, v13, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    .line 96
    new-array v11, v5, [Ljava/lang/Object;

    invoke-static {v7, v11}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 98
    new-instance v11, Lorg/librera/LinkedJSONObject;

    invoke-direct {v11, v7}, Lorg/librera/LinkedJSONObject;-><init>(Ljava/lang/String;)V

    .line 101
    new-instance v7, Lcom/foobnix/model/AppBook;

    const-string v13, "fileName"

    invoke-virtual {v11, v13}, Lorg/librera/LinkedJSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v7, v13}, Lcom/foobnix/model/AppBook;-><init>(Ljava/lang/String;)V

    .line 102
    const-string/jumbo v13, "zoom"

    invoke-virtual {v11, v13}, Lorg/librera/LinkedJSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    iput v13, v7, Lcom/foobnix/model/AppBook;->z:I

    .line 103
    const-string v13, "splitPages"

    invoke-virtual {v11, v13}, Lorg/librera/LinkedJSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v13

    iput-boolean v13, v7, Lcom/foobnix/model/AppBook;->sp:Z

    .line 104
    const-string v13, "cropPages"

    invoke-virtual {v11, v13}, Lorg/librera/LinkedJSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v13

    iput-boolean v13, v7, Lcom/foobnix/model/AppBook;->cp:Z

    .line 105
    const-string v13, "doublePages"

    invoke-virtual {v11, v13}, Lorg/librera/LinkedJSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v13

    iput-boolean v13, v7, Lcom/foobnix/model/AppBook;->dp:Z

    .line 106
    const-string v13, "doublePagesCover"

    invoke-virtual {v11, v13}, Lorg/librera/LinkedJSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v13

    iput-boolean v13, v7, Lcom/foobnix/model/AppBook;->dc:Z

    .line 107
    const-string v13, "isLocked"

    invoke-virtual {v11, v13}, Lorg/librera/LinkedJSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v13

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    invoke-virtual {v7, v13}, Lcom/foobnix/model/AppBook;->setLock(Ljava/lang/Boolean;)V

    .line 108
    const-string v13, "speed"

    invoke-virtual {v11, v13}, Lorg/librera/LinkedJSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    iput v13, v7, Lcom/foobnix/model/AppBook;->s:I

    .line 109
    const-string v13, "pageDelta"

    invoke-virtual {v11, v13, v5}, Lorg/librera/LinkedJSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    iput v13, v7, Lcom/foobnix/model/AppBook;->d:I

    .line 111
    const-string v13, "currentPage"

    invoke-virtual {v11, v13}, Lorg/librera/LinkedJSONObject;->getJSONObject(Ljava/lang/String;)Lorg/librera/LinkedJSONObject;

    move-result-object v13

    .line 112
    const-string v14, "pages"

    invoke-virtual {v11, v14, v5}, Lorg/librera/LinkedJSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    .line 113
    const-string v15, "docIndex"

    invoke-virtual {v13, v15}, Lorg/librera/LinkedJSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    add-int/2addr v13, v12

    if-lez v14, :cond_4

    int-to-float v10, v13

    int-to-float v12, v14

    div-float/2addr v10, v12

    .line 115
    iput v10, v7, Lcom/foobnix/model/AppBook;->p:F

    goto :goto_5

    :cond_4
    if-lt v13, v10, :cond_5

    int-to-float v10, v13

    .line 117
    iput v10, v7, Lcom/foobnix/model/AppBook;->p:F

    .line 119
    :cond_5
    :goto_5
    const-string v10, "offsetX"

    invoke-virtual {v11, v10}, Lorg/librera/LinkedJSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    int-to-float v10, v10

    iput v10, v7, Lcom/foobnix/model/AppBook;->x:F

    .line 120
    const-string v10, "offsetY"

    invoke-virtual {v11, v10}, Lorg/librera/LinkedJSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    int-to-float v10, v10

    iput v10, v7, Lcom/foobnix/model/AppBook;->y:F

    .line 122
    iget-object v10, v7, Lcom/foobnix/model/AppBook;->path:Ljava/lang/String;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v4, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    iget-object v10, v7, Lcom/foobnix/model/AppBook;->path:Ljava/lang/String;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v10, v11}, [Ljava/lang/Object;

    move-result-object v10

    const-string v11, "Export-PUT"

    invoke-static {v11, v10}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 128
    iget v10, v7, Lcom/foobnix/model/AppBook;->p:F

    cmpl-float v9, v10, v9

    if-lez v9, :cond_6

    .line 129
    iput v8, v7, Lcom/foobnix/model/AppBook;->p:F

    .line 131
    :cond_6
    iget-object v8, v7, Lcom/foobnix/model/AppBook;->path:Ljava/lang/String;

    invoke-static {v8}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 132
    invoke-static {v7}, Lcom/foobnix/android/utils/Objects;->toJSONObject(Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    move-result-object v7

    invoke-virtual {v6, v8, v7}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    goto/16 :goto_4

    .line 134
    :cond_7
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncProgress:Ljava/io/File;

    invoke-static {v0, v6}, Lcom/foobnix/android/utils/IO;->writeObj(Ljava/io/File;Ljava/lang/Object;)V

    .line 136
    const-string v0, "ViewerPreferences"

    invoke-virtual {v2, v0}, Lorg/librera/LinkedJSONObject;->getJSONObject(Ljava/lang/String;)Lorg/librera/LinkedJSONObject;

    move-result-object v2

    .line 137
    invoke-virtual {v2}, Lorg/librera/LinkedJSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    .line 139
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncBookmarks:Ljava/io/File;

    invoke-static {v0}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v6

    .line 141
    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 142
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2, v0}, Lorg/librera/LinkedJSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 143
    new-array v0, v5, [Ljava/lang/Object;

    invoke-static {v7, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 144
    const-string/jumbo v0, "~"

    invoke-virtual {v7, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    .line 146
    new-instance v14, Lcom/foobnix/model/AppBookmark;

    invoke-direct {v14}, Lcom/foobnix/model/AppBookmark;-><init>()V

    .line 147
    aget-object v15, v13, v5

    .line 148
    invoke-virtual {v14, v15}, Lcom/foobnix/model/AppBookmark;->setPath(Ljava/lang/String;)V

    .line 149
    aget-object v0, v13, v12

    iput-object v0, v14, Lcom/foobnix/model/AppBookmark;->text:Ljava/lang/String;

    const/16 v16, 0x4

    .line 151
    :try_start_0
    aget-object v0, v13, v16
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move/from16 p1, v9

    move/from16 p0, v10

    :try_start_1
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    iput-wide v9, v14, Lcom/foobnix/model/AppBookmark;->t:J
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_8

    :catch_0
    move-exception v0

    goto :goto_7

    :catch_1
    move-exception v0

    move/from16 p1, v9

    move/from16 p0, v10

    .line 153
    :goto_7
    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v1, v9}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 154
    new-array v9, v5, [Ljava/lang/Object;

    invoke-static {v0, v9}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 157
    :goto_8
    :try_start_2
    aget-object v0, v13, v16

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    iput-wide v9, v14, Lcom/foobnix/model/AppBookmark;->t:J

    .line 158
    array-length v0, v13

    const/4 v9, 0x5

    if-le v0, v9, :cond_8

    .line 159
    aget-object v0, v13, v9

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    iput v0, v14, Lcom/foobnix/model/AppBookmark;->p:F

    goto/16 :goto_a

    .line 161
    :cond_8
    invoke-interface {v4, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 162
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v15}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_a

    sget-object v0, Lorg/ebookdroid/BookType;->PDF:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, v15}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    sget-object v0, Lorg/ebookdroid/BookType;->DJVU:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, v15}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 163
    :cond_9
    invoke-static {v15, v11}, Lcom/foobnix/sys/ImageExtractor;->singleCodecContext(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v0

    .line 164
    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getPageCount()I

    move-result v9

    .line 165
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v4, v15, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    const-string v10, "Page-counts update "

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v15, v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v10, v9}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 167
    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    goto :goto_9

    .line 169
    :cond_a
    const-string v0, "Page-counts not found"

    filled-new-array {v15}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 172
    :cond_b
    :goto_9
    invoke-interface {v4, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    if-eqz v0, :cond_c

    .line 174
    :try_start_3
    aget-object v0, v13, p0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    int-to-float v0, v0

    invoke-interface {v4, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v0, v9

    iput v0, v14, Lcom/foobnix/model/AppBookmark;->p:F

    .line 175
    const-string v0, "Page-counts percent"

    iget v9, v14, Lcom/foobnix/model/AppBookmark;->p:F

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    filled-new-array {v15, v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_a

    :catch_2
    move-exception v0

    .line 177
    :try_start_4
    new-array v9, v5, [Ljava/lang/Object;

    invoke-static {v0, v9}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_a

    :catch_3
    move-exception v0

    .line 182
    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v1, v7}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 184
    new-array v7, v5, [Ljava/lang/Object;

    invoke-static {v0, v7}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 187
    :cond_c
    :goto_a
    iget v0, v14, Lcom/foobnix/model/AppBookmark;->p:F

    cmpl-float v0, v0, p1

    if-lez v0, :cond_d

    .line 188
    iput v8, v14, Lcom/foobnix/model/AppBookmark;->p:F

    .line 191
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v9, v14, Lcom/foobnix/model/AppBookmark;->t:J

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14}, Lcom/foobnix/android/utils/Objects;->toJSONObject(Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    move-result-object v7

    invoke-virtual {v6, v0, v7}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    move/from16 v10, p0

    move/from16 v9, p1

    goto/16 :goto_6

    .line 194
    :cond_e
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncBookmarks:Ljava/io/File;

    invoke-static {v0, v6}, Lcom/foobnix/android/utils/IO;->writeObjAsync(Ljava/io/File;Ljava/lang/Object;)V

    .line 196
    sget-object v0, Lorg/ebookdroid/common/settings/books/SharedBooks;->cache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public static unZipFolder(Ljava/io/File;Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/lingala/zip4j/exception/ZipException;
        }
    .end annotation

    .line 224
    new-instance v0, Lnet/lingala/zip4j/ZipFile;

    invoke-direct {v0, p0}, Lnet/lingala/zip4j/ZipFile;-><init>(Ljava/io/File;)V

    .line 225
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/lingala/zip4j/ZipFile;->extractAll(Ljava/lang/String;)V

    .line 226
    const-string v0, "UnZipFolder"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public static zipFolder(Ljava/io/File;Ljava/io/File;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/lingala/zip4j/exception/ZipException;
        }
    .end annotation

    .line 201
    const-string v0, "ZipFolder"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 202
    new-instance v0, Lnet/lingala/zip4j/ZipFile;

    invoke-direct {v0, p1}, Lnet/lingala/zip4j/ZipFile;-><init>(Ljava/io/File;)V

    .line 204
    new-instance p1, Lnet/lingala/zip4j/model/ZipParameters;

    invoke-direct {p1}, Lnet/lingala/zip4j/model/ZipParameters;-><init>()V

    .line 207
    sget-object v1, Lnet/lingala/zip4j/model/enums/CompressionMethod;->DEFLATE:Lnet/lingala/zip4j/model/enums/CompressionMethod;

    invoke-virtual {p1, v1}, Lnet/lingala/zip4j/model/ZipParameters;->setCompressionMethod(Lnet/lingala/zip4j/model/enums/CompressionMethod;)V

    .line 208
    sget-object v1, Lnet/lingala/zip4j/model/enums/CompressionLevel;->NORMAL:Lnet/lingala/zip4j/model/enums/CompressionLevel;

    invoke-virtual {p1, v1}, Lnet/lingala/zip4j/model/ZipParameters;->setCompressionLevel(Lnet/lingala/zip4j/model/enums/CompressionLevel;)V

    .line 210
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 212
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    .line 213
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "profile."

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 214
    invoke-virtual {v0, v3, p1}, Lnet/lingala/zip4j/ZipFile;->addFolder(Ljava/io/File;Lnet/lingala/zip4j/model/ZipParameters;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
