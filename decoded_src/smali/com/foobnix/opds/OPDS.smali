.class public Lcom/foobnix/opds/OPDS;
.super Ljava/lang/Object;
.source "OPDS.java"


# static fields
.field public static final CODE_401:Ljava/lang/String; = "401"

.field public static final USER_AGENT:Ljava/lang/String;

.field static final authCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/burgstaller/okhttp/digest/CachingAuthenticator;",
            ">;"
        }
    .end annotation
.end field

.field public static builder:Lokhttp3/OkHttpClient$Builder;

.field static cache:Lokhttp3/Cache;

.field public static client:Lokhttp3/OkHttpClient;

.field public static random:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 43
    new-instance v0, Lokhttp3/Cache;

    sget-object v1, Lcom/foobnix/ext/CacheZipUtils;->CACHE_WEB:Ljava/io/File;

    const-wide/32 v2, 0x500000

    invoke-direct {v0, v1, v2, v3}, Lokhttp3/Cache;-><init>(Ljava/io/File;J)V

    sput-object v0, Lcom/foobnix/opds/OPDS;->cache:Lokhttp3/Cache;

    .line 45
    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    new-instance v1, Lcom/foobnix/opds/WebviewCookieHandler;

    invoke-direct {v1}, Lcom/foobnix/opds/WebviewCookieHandler;-><init>()V

    .line 46
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->cookieJar(Lokhttp3/CookieJar;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x14

    .line 47
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 48
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v1, 0x1e

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 49
    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Lcom/foobnix/opds/OPDS;->cache:Lokhttp3/Cache;

    .line 50
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->cache(Lokhttp3/Cache;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sput-object v0, Lcom/foobnix/opds/OPDS;->builder:Lokhttp3/OkHttpClient$Builder;

    .line 52
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    sput-object v0, Lcom/foobnix/opds/OPDS;->client:Lokhttp3/OkHttpClient;

    .line 54
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/foobnix/opds/OPDS;->authCache:Ljava/util/Map;

    .line 56
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v0

    sput v0, Lcom/foobnix/opds/OPDS;->random:I

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Mozilla/5.0 (X11; Linux x86_64; Librera) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/58.0.2997."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Lcom/foobnix/opds/OPDS;->random:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Safari/537.36"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/foobnix/opds/OPDS;->USER_AGENT:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static buildProxy()V
    .locals 3

    .line 60
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/foobnix/opds/OPDS$1;

    invoke-direct {v1}, Lcom/foobnix/opds/OPDS$1;-><init>()V

    const-string v2, "@T buildProxy"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 77
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static getFeed(Ljava/lang/String;Landroid/content/Context;)Lcom/foobnix/opds/Feed;
    .locals 6

    .line 247
    const-string v0, ""

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "?from=librera.mobi"

    invoke-virtual {p0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v1

    .line 250
    :cond_0
    const-string v3, "opds"

    invoke-virtual {p1, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 251
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    .line 252
    const-string v4, "uri-host"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 253
    invoke-interface {p1, v3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 255
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    .line 257
    :try_start_1
    const-string v3, "ttsPAUSE"

    invoke-virtual {p1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 258
    aget-object v3, p1, v2

    .line 259
    aget-object p1, p1, v4

    .line 260
    invoke-static {p0, v3, p1}, Lcom/foobnix/opds/OPDS;->getHttpResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 262
    :try_start_2
    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {p1, v3}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 263
    invoke-static {p0, v0, v0}, Lcom/foobnix/opds/OPDS;->getHttpResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 266
    :cond_1
    invoke-static {p0, v0, v0}, Lcom/foobnix/opds/OPDS;->getHttpResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 270
    :goto_0
    const-string v0, "401"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "400"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 276
    :cond_2
    invoke-static {p0, p1}, Lcom/foobnix/opds/OPDS;->getFeedByXml(Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/opds/Feed;

    move-result-object p0

    return-object p0

    .line 271
    :cond_3
    :goto_1
    sget-object p1, Lcom/foobnix/opds/OPDS;->authCache:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 272
    new-instance p1, Lcom/foobnix/opds/Feed;

    invoke-direct {p1, p0}, Lcom/foobnix/opds/Feed;-><init>(Ljava/lang/String;)V

    .line 273
    iput-boolean v4, p1, Lcom/foobnix/opds/Feed;->isNeedLoginPassword:Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    return-object p1

    :catch_1
    move-exception p0

    .line 278
    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v1
.end method

.method public static getFeedByXml(Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/opds/Feed;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 285
    const-string v0, "getFeedByXml"

    filled-new-array/range {p1 .. p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 287
    invoke-static {}, Lcom/foobnix/ext/XmlParser;->buildPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 288
    new-instance v1, Ljava/io/StringReader;

    move-object/from16 v2, p1

    invoke-direct {v1, v2}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 290
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    .line 292
    new-instance v2, Lcom/foobnix/opds/Feed;

    move-object/from16 v3, p0

    invoke-direct {v2, v3}, Lcom/foobnix/opds/Feed;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_0
    const/4 v10, 0x1

    if-eq v1, v10, :cond_1b

    const/4 v11, 0x2

    .line 300
    const-string v12, "content"

    const-string v13, "author"

    const-string v14, "entry"

    const-string v15, ", "

    const-string v4, "title"

    if-ne v1, v11, :cond_14

    .line 301
    const-string v11, "link"

    const-string v10, "updated"

    if-nez v5, :cond_4

    .line 302
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 303
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/foobnix/opds/Feed;->title:Ljava/lang/String;

    .line 305
    :cond_0
    const-string v3, "subtitle"

    move/from16 v17, v5

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 306
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/foobnix/opds/Feed;->subtitle:Ljava/lang/String;

    .line 308
    :cond_1
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 309
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/foobnix/opds/Feed;->updated:Ljava/lang/String;

    .line 311
    :cond_2
    const-string v3, "icon"

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 312
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/foobnix/opds/Feed;->icon:Ljava/lang/String;

    .line 314
    :cond_3
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 315
    iget-object v3, v2, Lcom/foobnix/opds/Feed;->links:Ljava/util/List;

    new-instance v5, Lcom/foobnix/opds/Link;

    invoke-direct {v5, v0}, Lcom/foobnix/opds/Link;-><init>(Lorg/xmlpull/v1/XmlPullParser;)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    move/from16 v17, v5

    .line 319
    :cond_5
    :goto_1
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 320
    new-instance v6, Lcom/foobnix/opds/Entry;

    invoke-direct {v6}, Lcom/foobnix/opds/Entry;-><init>()V

    const/4 v5, 0x1

    goto :goto_2

    :cond_6
    move/from16 v5, v17

    .line 323
    :goto_2
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    const/4 v7, 0x1

    :cond_7
    if-eqz v5, :cond_8

    .line 326
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    const/4 v8, 0x1

    :cond_8
    if-eqz v5, :cond_9

    .line 329
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    const/4 v9, 0x1

    :cond_9
    if-eqz v5, :cond_12

    .line 334
    const-string v3, "summary"

    move/from16 p1, v5

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 335
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v6, Lcom/foobnix/opds/Entry;->summary:Ljava/lang/String;

    .line 337
    :cond_a
    const-string v3, "dc:issued"

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 338
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v6, Lcom/foobnix/opds/Entry;->year:Ljava/lang/String;

    .line 340
    :cond_b
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 341
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v6, Lcom/foobnix/opds/Entry;->updated:Ljava/lang/String;

    .line 343
    :cond_c
    const-string v3, "id"

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 344
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v6, Lcom/foobnix/opds/Entry;->id:Ljava/lang/String;

    :cond_d
    if-eqz v7, :cond_e

    .line 346
    const-string v3, "name"

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 347
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v6, Lcom/foobnix/opds/Entry;->author:Ljava/lang/String;

    :cond_e
    if-eqz v7, :cond_f

    .line 349
    const-string v3, "uri"

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 350
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v6, Lcom/foobnix/opds/Entry;->authorUrl:Ljava/lang/String;

    .line 352
    :cond_f
    const-string v3, "category"

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11

    .line 353
    const-string v3, "label"

    const/4 v5, 0x0

    invoke-interface {v0, v5, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 354
    const-string v10, "term"

    invoke-interface {v0, v5, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 355
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_10

    .line 356
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v6, Lcom/foobnix/opds/Entry;->category:Ljava/lang/String;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v6, Lcom/foobnix/opds/Entry;->category:Ljava/lang/String;

    goto :goto_3

    .line 357
    :cond_10
    invoke-static {v10}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_11

    .line 358
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v6, Lcom/foobnix/opds/Entry;->category:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v6, Lcom/foobnix/opds/Entry;->category:Ljava/lang/String;

    .line 362
    :cond_11
    :goto_3
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13

    .line 363
    iget-object v3, v6, Lcom/foobnix/opds/Entry;->links:Ljava/util/List;

    new-instance v5, Lcom/foobnix/opds/Link;

    invoke-direct {v5, v0}, Lcom/foobnix/opds/Link;-><init>(Lorg/xmlpull/v1/XmlPullParser;)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_12
    move/from16 p1, v5

    :cond_13
    :goto_4
    move/from16 v5, p1

    goto :goto_5

    :cond_14
    move/from16 v17, v5

    :goto_5
    const/4 v3, 0x4

    if-ne v1, v3, :cond_16

    if-eqz v8, :cond_15

    .line 370
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v3

    .line 371
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_15

    const-string v10, "\n"

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_15

    const-string v10, "\r"

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_15

    .line 372
    const-string v10, ":\n"

    const-string v11, ":"

    invoke-virtual {v3, v10, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 373
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v6, Lcom/foobnix/opds/Entry;->content:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v10, "<br/>"

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v6, Lcom/foobnix/opds/Entry;->content:Ljava/lang/String;

    :cond_15
    if-eqz v9, :cond_16

    .line 377
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v6, Lcom/foobnix/opds/Entry;->title:Ljava/lang/String;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v10, " "

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v6, Lcom/foobnix/opds/Entry;->title:Ljava/lang/String;

    :cond_16
    const/4 v3, 0x3

    if-ne v1, v3, :cond_1a

    .line 381
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 383
    iget-object v1, v6, Lcom/foobnix/opds/Entry;->category:Ljava/lang/String;

    const-string v3, ""

    invoke-static {v1, v15, v3}, Lcom/foobnix/android/utils/TxtUtils;->replaceFirst(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Lcom/foobnix/opds/Entry;->category:Ljava/lang/String;

    .line 384
    iget-object v1, v2, Lcom/foobnix/opds/Feed;->entries:Ljava/util/List;

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v5, 0x0

    .line 386
    :cond_17
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    const/4 v7, 0x0

    .line 389
    :cond_18
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    const/4 v8, 0x0

    .line 392
    :cond_19
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    const/4 v9, 0x0

    .line 397
    :cond_1a
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    goto/16 :goto_0

    :cond_1b
    return-object v2
.end method

.method public static getHttpResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    const-string v0, "getHttpResponse"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 93
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    const-string v1, "User-Agent"

    sget-object v2, Lcom/foobnix/opds/OPDS;->USER_AGENT:Ljava/lang/String;

    .line 94
    invoke-virtual {v0, v1, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 95
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    invoke-virtual {v1}, Lcom/foobnix/model/AppState;->getAppLang()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Accept-Language"

    invoke-virtual {v0, v2, v1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    new-instance v1, Lokhttp3/CacheControl$Builder;

    invoke-direct {v1}, Lokhttp3/CacheControl$Builder;-><init>()V

    const/16 v2, 0xa

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    .line 98
    invoke-virtual {v1, v2, v3}, Lokhttp3/CacheControl$Builder;->maxAge(ILjava/util/concurrent/TimeUnit;)Lokhttp3/CacheControl$Builder;

    move-result-object v1

    .line 99
    invoke-virtual {v1}, Lokhttp3/CacheControl$Builder;->build()Lokhttp3/CacheControl;

    move-result-object v1

    .line 97
    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->cacheControl(Lokhttp3/CacheControl;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 100
    invoke-virtual {v0, p0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 101
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 103
    sget-object v1, Lcom/foobnix/opds/OPDS;->client:Lokhttp3/OkHttpClient;

    .line 104
    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v1

    .line 105
    invoke-interface {v1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v1

    .line 108
    const-string v2, "Header: >>"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 109
    invoke-virtual {v1}, Lokhttp3/Response;->code()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v2, "Header: Status code:"

    invoke-static {v2, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    move v2, p0

    .line 111
    :goto_0
    invoke-virtual {v1}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object v3

    invoke-virtual {v3}, Lokhttp3/Headers;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 112
    invoke-virtual {v1}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object v3

    invoke-virtual {v3, v2}, Lokhttp3/Headers;->name(I)Ljava/lang/String;

    move-result-object v3

    .line 113
    invoke-virtual {v1}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object v4

    invoke-virtual {v4, v2}, Lokhttp3/Headers;->value(I)Ljava/lang/String;

    move-result-object v4

    .line 114
    const-string v5, "Header: "

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v5, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 117
    :cond_0
    invoke-virtual {v1}, Lokhttp3/Response;->code()I

    move-result v2

    const-string v3, "401"

    const/16 v4, 0x191

    if-ne v2, v4, :cond_1

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 118
    invoke-virtual {v1}, Lokhttp3/Response;->close()V

    return-object v3

    .line 123
    :cond_1
    new-instance v2, Lcom/burgstaller/okhttp/digest/Credentials;

    invoke-direct {v2, p1, p2}, Lcom/burgstaller/okhttp/digest/Credentials;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    new-instance v5, Lcom/burgstaller/okhttp/basic/BasicAuthenticator;

    invoke-direct {v5, v2}, Lcom/burgstaller/okhttp/basic/BasicAuthenticator;-><init>(Lcom/burgstaller/okhttp/digest/Credentials;)V

    .line 125
    new-instance v6, Lcom/burgstaller/okhttp/digest/DigestAuthenticator;

    invoke-direct {v6, v2}, Lcom/burgstaller/okhttp/digest/DigestAuthenticator;-><init>(Lcom/burgstaller/okhttp/digest/Credentials;)V

    .line 127
    new-instance v2, Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;

    invoke-direct {v2}, Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;-><init>()V

    .line 128
    const-string v7, "digest"

    invoke-virtual {v2, v7, v6}, Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;->with(Ljava/lang/String;Lokhttp3/Authenticator;)Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;

    move-result-object v2

    .line 129
    const-string v6, "basic"

    invoke-virtual {v2, v6, v5}, Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;->with(Ljava/lang/String;Lokhttp3/Authenticator;)Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;

    move-result-object v2

    .line 130
    invoke-virtual {v2}, Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;->build()Lcom/burgstaller/okhttp/DispatchingAuthenticator;

    move-result-object v2

    .line 133
    sget-object v5, Lcom/foobnix/opds/OPDS;->builder:Lokhttp3/OkHttpClient$Builder;

    new-instance v8, Lcom/burgstaller/okhttp/CachingAuthenticatorDecorator;

    sget-object v9, Lcom/foobnix/opds/OPDS;->authCache:Ljava/util/Map;

    invoke-direct {v8, v2, v9}, Lcom/burgstaller/okhttp/CachingAuthenticatorDecorator;-><init>(Lokhttp3/Authenticator;Ljava/util/Map;)V

    .line 134
    invoke-virtual {v5, v8}, Lokhttp3/OkHttpClient$Builder;->authenticator(Lokhttp3/Authenticator;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v2

    new-instance v5, Lcom/burgstaller/okhttp/AuthenticationCacheInterceptor;

    invoke-direct {v5, v9}, Lcom/burgstaller/okhttp/AuthenticationCacheInterceptor;-><init>(Ljava/util/Map;)V

    .line 135
    invoke-virtual {v2, v5}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v2

    .line 136
    invoke-virtual {v2}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v2

    sput-object v2, Lcom/foobnix/opds/OPDS;->client:Lokhttp3/OkHttpClient;

    .line 138
    const-string v2, "getHttpResponse Credentials"

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 140
    invoke-virtual {v1}, Lokhttp3/Response;->close()V

    .line 141
    sget-object v1, Lcom/foobnix/opds/OPDS;->client:Lokhttp3/OkHttpClient;

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v1

    invoke-interface {v1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v1

    .line 143
    invoke-virtual {v1}, Lokhttp3/Response;->code()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v5, "getHttpResponse response.code 1"

    invoke-static {v5, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 147
    invoke-virtual {v1}, Lokhttp3/Response;->code()I

    move-result v2

    const/16 v5, 0x190

    if-eq v2, v4, :cond_2

    invoke-virtual {v1}, Lokhttp3/Response;->code()I

    move-result v2

    if-ne v2, v5, :cond_3

    :cond_2
    const-wide/16 v8, 0x3e8

    .line 149
    :try_start_0
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 151
    new-array p0, p0, [Ljava/lang/Object;

    invoke-static {v2, p0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 153
    :goto_1
    invoke-virtual {v1}, Lokhttp3/Response;->close()V

    .line 156
    new-instance p0, Lcom/burgstaller/okhttp/digest/Credentials;

    invoke-direct {p0, p1, p2}, Lcom/burgstaller/okhttp/digest/Credentials;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    new-instance p1, Lcom/burgstaller/okhttp/basic/BasicAuthenticator;

    invoke-direct {p1, p0}, Lcom/burgstaller/okhttp/basic/BasicAuthenticator;-><init>(Lcom/burgstaller/okhttp/digest/Credentials;)V

    .line 158
    new-instance p2, Lcom/burgstaller/okhttp/digest/DigestAuthenticator;

    invoke-direct {p2, p0}, Lcom/burgstaller/okhttp/digest/DigestAuthenticator;-><init>(Lcom/burgstaller/okhttp/digest/Credentials;)V

    .line 160
    new-instance p0, Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;

    invoke-direct {p0}, Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;-><init>()V

    .line 161
    invoke-virtual {p0, v7, p2}, Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;->with(Ljava/lang/String;Lokhttp3/Authenticator;)Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;

    move-result-object p0

    .line 162
    invoke-virtual {p0, v6, p1}, Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;->with(Ljava/lang/String;Lokhttp3/Authenticator;)Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;

    move-result-object p0

    .line 163
    invoke-virtual {p0}, Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;->build()Lcom/burgstaller/okhttp/DispatchingAuthenticator;

    move-result-object p0

    .line 166
    sget-object p1, Lcom/foobnix/opds/OPDS;->builder:Lokhttp3/OkHttpClient$Builder;

    new-instance p2, Lcom/burgstaller/okhttp/CachingAuthenticatorDecorator;

    sget-object v1, Lcom/foobnix/opds/OPDS;->authCache:Ljava/util/Map;

    invoke-direct {p2, p0, v1}, Lcom/burgstaller/okhttp/CachingAuthenticatorDecorator;-><init>(Lokhttp3/Authenticator;Ljava/util/Map;)V

    .line 167
    invoke-virtual {p1, p2}, Lokhttp3/OkHttpClient$Builder;->authenticator(Lokhttp3/Authenticator;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p0

    new-instance p1, Lcom/burgstaller/okhttp/AuthenticationCacheInterceptor;

    invoke-direct {p1, v1}, Lcom/burgstaller/okhttp/AuthenticationCacheInterceptor;-><init>(Ljava/util/Map;)V

    .line 168
    invoke-virtual {p0, p1}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p0

    .line 169
    invoke-virtual {p0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p0

    sput-object p0, Lcom/foobnix/opds/OPDS;->client:Lokhttp3/OkHttpClient;

    .line 171
    invoke-virtual {p0, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p0

    invoke-interface {p0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v1

    .line 174
    invoke-virtual {v1}, Lokhttp3/Response;->code()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "getHttpResponse response.code 2"

    invoke-static {p1, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 176
    invoke-virtual {v1}, Lokhttp3/Response;->code()I

    move-result p0

    if-eq p0, v4, :cond_4

    invoke-virtual {v1}, Lokhttp3/Response;->code()I

    move-result p0

    if-ne p0, v5, :cond_3

    goto :goto_2

    .line 183
    :cond_3
    invoke-virtual {v1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p0

    invoke-virtual {p0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p0

    .line 184
    const-string p1, "\u0001M\u0001J"

    const-string p2, ""

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 185
    invoke-virtual {v1}, Lokhttp3/Response;->close()V

    return-object p0

    .line 177
    :cond_4
    :goto_2
    invoke-virtual {v1}, Lokhttp3/Response;->close()V

    return-object v3
.end method

.method public static getHttpResponseBody(Ljava/lang/String;)Lokhttp3/ResponseBody;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 191
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    const-string v1, "User-Agent"

    sget-object v2, Lcom/foobnix/opds/OPDS;->USER_AGENT:Ljava/lang/String;

    .line 192
    invoke-virtual {v0, v1, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 193
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    invoke-virtual {v1}, Lcom/foobnix/model/AppState;->getAppLang()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Accept-Language"

    invoke-virtual {v0, v2, v1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    new-instance v1, Lokhttp3/CacheControl$Builder;

    invoke-direct {v1}, Lokhttp3/CacheControl$Builder;-><init>()V

    const/16 v2, 0xa

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    .line 196
    invoke-virtual {v1, v2, v3}, Lokhttp3/CacheControl$Builder;->maxAge(ILjava/util/concurrent/TimeUnit;)Lokhttp3/CacheControl$Builder;

    move-result-object v1

    .line 197
    invoke-virtual {v1}, Lokhttp3/CacheControl$Builder;->build()Lokhttp3/CacheControl;

    move-result-object v1

    .line 195
    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->cacheControl(Lokhttp3/CacheControl;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 198
    invoke-virtual {v0, p0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 199
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 201
    sget-object v1, Lcom/foobnix/opds/OPDS;->client:Lokhttp3/OkHttpClient;

    .line 202
    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v1

    .line 203
    invoke-interface {v1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v1

    .line 206
    const-string v2, "Header: >>"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 207
    invoke-virtual {v1}, Lokhttp3/Response;->code()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v2, "Header: Status code:"

    invoke-static {v2, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 209
    :goto_0
    invoke-virtual {v1}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Headers;->size()I

    move-result v2

    if-ge p0, v2, :cond_0

    .line 210
    invoke-virtual {v1}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object v2

    invoke-virtual {v2, p0}, Lokhttp3/Headers;->name(I)Ljava/lang/String;

    move-result-object v2

    .line 211
    invoke-virtual {v1}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object v3

    invoke-virtual {v3, p0}, Lokhttp3/Headers;->value(I)Ljava/lang/String;

    move-result-object v3

    .line 212
    const-string v4, "Header: "

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 215
    :cond_0
    invoke-virtual {v1}, Lokhttp3/Response;->code()I

    move-result p0

    const/16 v2, 0x191

    if-ne p0, v2, :cond_1

    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object p0

    iget-object p0, p0, Lcom/foobnix/sys/TempHolder;->login:Ljava/lang/String;

    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 216
    invoke-virtual {v1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p0

    return-object p0

    .line 219
    :cond_1
    new-instance p0, Lcom/burgstaller/okhttp/digest/Credentials;

    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/sys/TempHolder;->login:Ljava/lang/String;

    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/sys/TempHolder;->password:Ljava/lang/String;

    invoke-direct {p0, v3, v4}, Lcom/burgstaller/okhttp/digest/Credentials;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    new-instance v3, Lcom/burgstaller/okhttp/basic/BasicAuthenticator;

    invoke-direct {v3, p0}, Lcom/burgstaller/okhttp/basic/BasicAuthenticator;-><init>(Lcom/burgstaller/okhttp/digest/Credentials;)V

    .line 221
    new-instance v4, Lcom/burgstaller/okhttp/digest/DigestAuthenticator;

    invoke-direct {v4, p0}, Lcom/burgstaller/okhttp/digest/DigestAuthenticator;-><init>(Lcom/burgstaller/okhttp/digest/Credentials;)V

    .line 223
    new-instance p0, Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;

    invoke-direct {p0}, Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;-><init>()V

    const-string v5, "digest"

    .line 224
    invoke-virtual {p0, v5, v4}, Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;->with(Ljava/lang/String;Lokhttp3/Authenticator;)Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;

    move-result-object p0

    const-string v4, "basic"

    .line 225
    invoke-virtual {p0, v4, v3}, Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;->with(Ljava/lang/String;Lokhttp3/Authenticator;)Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;

    move-result-object p0

    .line 226
    invoke-virtual {p0}, Lcom/burgstaller/okhttp/DispatchingAuthenticator$Builder;->build()Lcom/burgstaller/okhttp/DispatchingAuthenticator;

    move-result-object p0

    .line 229
    sget-object v3, Lcom/foobnix/opds/OPDS;->builder:Lokhttp3/OkHttpClient$Builder;

    new-instance v4, Lcom/burgstaller/okhttp/CachingAuthenticatorDecorator;

    sget-object v5, Lcom/foobnix/opds/OPDS;->authCache:Ljava/util/Map;

    invoke-direct {v4, p0, v5}, Lcom/burgstaller/okhttp/CachingAuthenticatorDecorator;-><init>(Lokhttp3/Authenticator;Ljava/util/Map;)V

    .line 230
    invoke-virtual {v3, v4}, Lokhttp3/OkHttpClient$Builder;->authenticator(Lokhttp3/Authenticator;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p0

    new-instance v3, Lcom/burgstaller/okhttp/AuthenticationCacheInterceptor;

    invoke-direct {v3, v5}, Lcom/burgstaller/okhttp/AuthenticationCacheInterceptor;-><init>(Ljava/util/Map;)V

    .line 231
    invoke-virtual {p0, v3}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p0

    .line 232
    invoke-virtual {p0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p0

    sput-object p0, Lcom/foobnix/opds/OPDS;->client:Lokhttp3/OkHttpClient;

    .line 234
    invoke-virtual {v1}, Lokhttp3/Response;->close()V

    .line 235
    sget-object p0, Lcom/foobnix/opds/OPDS;->client:Lokhttp3/OkHttpClient;

    invoke-virtual {p0, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p0

    invoke-interface {p0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p0

    .line 237
    invoke-virtual {p0}, Lokhttp3/Response;->code()I

    move-result v0

    if-ne v0, v2, :cond_2

    .line 238
    invoke-virtual {p0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p0

    return-object p0

    .line 242
    :cond_2
    invoke-virtual {p0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p0

    return-object p0
.end method

.method public static getHttpResponseNoException(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 83
    const-string v0, ""

    :try_start_0
    invoke-static {p0, v0, v0}, Lcom/foobnix/opds/OPDS;->getHttpResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v0
.end method
