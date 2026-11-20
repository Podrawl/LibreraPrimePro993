.class public Lcom/foobnix/android/utils/IO;
.super Ljava/lang/Object;
.source "IO.java"


# static fields
.field public static cacheFile:Ljava/lang/String;

.field public static cacheString:Ljava/lang/String;

.field static locks:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/foobnix/android/utils/IO;->locks:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static copyFile(Ljava/io/File;Ljava/io/File;)Z
    .locals 3

    .line 180
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 182
    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 183
    new-instance v1, Ljava/io/BufferedOutputStream;

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 185
    invoke-static {v0, v1}, Lcom/foobnix/mobi/parser/IOUtils;->copyClose(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 187
    const-string v0, "Copy file form to"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    .line 189
    new-array v0, p1, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return p1
.end method

.method public static copyFile(Ljava/io/InputStream;Ljava/io/File;)Z
    .locals 3

    .line 197
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 199
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 200
    new-instance v1, Ljava/io/BufferedOutputStream;

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 202
    invoke-static {v0, v1}, Lcom/foobnix/mobi/parser/IOUtils;->copyClose(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 204
    const-string v0, "Copy file form to"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    .line 206
    new-array v0, p1, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return p1
.end method

.method public static getLock(Ljava/io/File;)Ljava/lang/Object;
    .locals 2

    .line 32
    sget-object v0, Lcom/foobnix/android/utils/IO;->locks:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/io/File;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    .line 34
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 35
    sget-object v1, Lcom/foobnix/android/utils/IO;->locks:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/io/File;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 37
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "mylock"

    invoke-static {v1, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object v0
.end method

.method static synthetic lambda$writeObj$0(Ljava/io/File;Ljava/lang/Object;)V
    .locals 0

    .line 45
    invoke-static {p0, p1}, Lcom/foobnix/android/utils/IO;->writeObjAsync(Ljava/io/File;Ljava/lang/Object;)V

    return-void
.end method

.method public static readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;
    .locals 1

    .line 81
    invoke-static {p0}, Lcom/foobnix/android/utils/IO;->readString(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    .line 82
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 83
    new-instance p0, Lorg/librera/LinkedJSONObject;

    invoke-direct {p0}, Lorg/librera/LinkedJSONObject;-><init>()V

    return-object p0

    .line 87
    :cond_0
    :try_start_0
    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-direct {v0, p0}, Lorg/librera/LinkedJSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/librera/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 89
    :catch_0
    new-instance p0, Lorg/librera/LinkedJSONObject;

    invoke-direct {p0}, Lorg/librera/LinkedJSONObject;-><init>()V

    return-object p0
.end method

.method public static readObj(Ljava/io/File;Ljava/lang/Object;)V
    .locals 1

    .line 65
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 66
    const-string p1, "readObj not exsits"

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 70
    :cond_0
    invoke-static {p0}, Lcom/foobnix/android/utils/IO;->readString(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/foobnix/android/utils/Objects;->loadFromJson(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    .line 73
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static readString(Ljava/io/File;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 98
    invoke-static {p0, v0}, Lcom/foobnix/android/utils/IO;->readString(Ljava/io/File;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static readString(Ljava/io/File;Z)Ljava/lang/String;
    .locals 5

    .line 114
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/foobnix/android/utils/IO;->cacheFile:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 115
    const-string p1, "lib-IO"

    const-string v0, "read cache"

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 116
    sget-object p0, Lcom/foobnix/android/utils/IO;->cacheString:Ljava/lang/String;

    return-object p0

    .line 118
    :cond_0
    invoke-static {p0}, Lcom/foobnix/android/utils/IO;->getLock(Ljava/io/File;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 121
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    .line 122
    const-string p1, ""

    sput-object p1, Lcom/foobnix/android/utils/IO;->cacheString:Ljava/lang/String;

    .line 123
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/foobnix/android/utils/IO;->cacheFile:Ljava/lang/String;

    .line 124
    const-string p0, ""
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    .line 126
    :cond_1
    :try_start_2
    const-string v1, "lib-IO"

    const-string v2, "read file"

    filled-new-array {v2, p0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 127
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 129
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 130
    const-string v3, "line.separator"

    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 132
    :cond_2
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 133
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_2

    .line 135
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 138
    :cond_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 139
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/foobnix/android/utils/IO;->cacheFile:Ljava/lang/String;

    .line 140
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/foobnix/android/utils/IO;->cacheString:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 141
    :try_start_3
    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p1

    const/4 v1, 0x0

    .line 143
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 145
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/foobnix/android/utils/IO;->cacheFile:Ljava/lang/String;

    .line 146
    const-string p0, ""

    sput-object p0, Lcom/foobnix/android/utils/IO;->cacheString:Ljava/lang/String;

    .line 147
    const-string p0, ""

    monitor-exit v0

    return-object p0

    .line 148
    :goto_1
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method public static readString(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 107
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 108
    invoke-static {p0, v0}, Lcom/foobnix/mobi/parser/IOUtils;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)J

    .line 109
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static readStringFromAsset(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 103
    invoke-static {p0}, Lcom/foobnix/android/utils/IO;->readString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static writeObj(Ljava/io/File;Ljava/lang/Object;)V
    .locals 2

    .line 45
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->executorServiceSingle:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/foobnix/android/utils/IO$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/foobnix/android/utils/IO$$ExternalSyntheticLambda0;-><init>(Ljava/io/File;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static writeObjAsync(Ljava/io/File;Ljava/lang/Object;)V
    .locals 2

    .line 49
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string/jumbo v1, "writeObjAsync"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 50
    instance-of v0, p1, Lorg/librera/LinkedJSONObject;

    if-nez v0, :cond_2

    instance-of v0, p1, Lorg/librera/JSONArray;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 53
    :cond_0
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 54
    const-string v0, "String"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 55
    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/IO;->writeString(Ljava/io/File;Ljava/lang/String;)Z

    return-void

    .line 58
    :cond_1
    invoke-static {p1}, Lcom/foobnix/android/utils/Objects;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/IO;->writeString(Ljava/io/File;Ljava/lang/String;)Z

    return-void

    .line 51
    :cond_2
    :goto_0
    const-string v0, "LinkedJSONObject"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 52
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/IO;->writeString(Ljava/io/File;Ljava/lang/String;)Z

    return-void
.end method

.method public static writeString(Ljava/io/File;Ljava/lang/String;)Z
    .locals 3

    .line 153
    invoke-static {p0}, Lcom/foobnix/android/utils/IO;->getLock(Ljava/io/File;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    if-nez p1, :cond_0

    .line 157
    :try_start_0
    const-string p1, ""

    .line 159
    :cond_0
    const-string v1, "lib-IO"

    const-string/jumbo v2, "write file"

    filled-new-array {v2, p0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 160
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 162
    new-instance v1, Ljava/io/BufferedOutputStream;

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 163
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write([B)V

    .line 164
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 165
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 167
    sput-object p1, Lcom/foobnix/android/utils/IO;->cacheString:Ljava/lang/String;

    .line 168
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/foobnix/android/utils/IO;->cacheFile:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    .line 174
    :try_start_1
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    .line 171
    new-array v1, p1, [Ljava/lang/Object;

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 172
    monitor-exit v0

    return p1

    .line 175
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
