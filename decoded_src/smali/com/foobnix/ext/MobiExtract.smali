.class public Lcom/foobnix/ext/MobiExtract;
.super Ljava/lang/Object;
.source "MobiExtract.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static extract(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/ext/FooterNote;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    const-string v0, ""

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/foobnix/libmobi/LibMobi;->convertToEpub(Ljava/lang/String;Ljava/lang/String;)I

    .line 17
    new-instance p0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ".epub"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    new-instance p1, Lcom/foobnix/ext/FooterNote;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0, v1}, Lcom/foobnix/ext/FooterNote;-><init>(Ljava/lang/String;Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    .line 20
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 22
    new-instance p0, Lcom/foobnix/ext/FooterNote;

    invoke-direct {p0, v0, v1}, Lcom/foobnix/ext/FooterNote;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    return-object p0
.end method

.method public static getBookCover(Ljava/lang/String;)[B
    .locals 3

    .line 88
    const-string v0, "getBookCover"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 90
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 91
    new-instance v1, Lcom/foobnix/mobi/parser/MobiParserIS;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Lcom/foobnix/mobi/parser/MobiParserIS;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 93
    :try_start_1
    invoke-virtual {v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->getCoverOrThumb()[B

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 96
    :try_start_2
    invoke-virtual {v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->close()V

    return-object v0

    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->close()V

    .line 97
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    .line 99
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 100
    new-array p0, p0, [Ljava/lang/Object;

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getBookMetaInformation(Ljava/lang/String;Z)Lcom/foobnix/ext/EbookMeta;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 29
    :try_start_0
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 30
    new-instance v1, Lcom/foobnix/mobi/parser/MobiParserIS;

    invoke-direct {v1, p0}, Lcom/foobnix/mobi/parser/MobiParserIS;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 32
    :try_start_1
    invoke-virtual {v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->getTitle()Ljava/lang/String;

    move-result-object v2

    .line 33
    invoke-virtual {v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->getAuthor()Ljava/lang/String;

    move-result-object v3

    .line 34
    invoke-virtual {v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->getSubject()Ljava/lang/String;

    move-result-object v4

    .line 35
    invoke-virtual {v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->getLanguage()Ljava/lang/String;

    move-result-object v5

    .line 36
    invoke-virtual {v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->getPublishDate()Ljava/lang/String;

    move-result-object v6

    .line 37
    invoke-virtual {v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->getPublisher()Ljava/lang/String;

    move-result-object v7

    .line 38
    invoke-virtual {v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->getIsbn()Ljava/lang/String;

    move-result-object v8

    .line 42
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 43
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    :cond_0
    if-nez p1, :cond_1

    .line 47
    invoke-virtual {v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->getCoverOrThumb()[B

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 50
    :goto_0
    new-instance v0, Lcom/foobnix/ext/EbookMeta;

    invoke-direct {v0, v2, v3, p1}, Lcom/foobnix/ext/EbookMeta;-><init>(Ljava/lang/String;Ljava/lang/String;[B)V

    .line 51
    invoke-virtual {v0, v4}, Lcom/foobnix/ext/EbookMeta;->setGenre(Ljava/lang/String;)V

    .line 52
    invoke-virtual {v0, v5}, Lcom/foobnix/ext/EbookMeta;->setLang(Ljava/lang/String;)V

    .line 53
    invoke-virtual {v0, v6}, Lcom/foobnix/ext/EbookMeta;->setYear(Ljava/lang/String;)V

    .line 54
    invoke-virtual {v0, v7}, Lcom/foobnix/ext/EbookMeta;->setPublisher(Ljava/lang/String;)V

    .line 55
    invoke-virtual {v0, v8}, Lcom/foobnix/ext/EbookMeta;->setIsbn(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 61
    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V

    .line 62
    invoke-virtual {v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->close()V

    return-object v0

    :catchall_0
    move-exception p1

    .line 61
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V

    .line 62
    invoke-virtual {v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->close()V

    .line 63
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p0

    const/4 p1, 0x0

    .line 66
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 67
    invoke-static {}, Lcom/foobnix/ext/EbookMeta;->Empty()Lcom/foobnix/ext/EbookMeta;

    move-result-object p0

    return-object p0
.end method

.method public static getBookOverview(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 72
    const-string v0, ""

    .line 74
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 75
    new-instance p0, Lcom/foobnix/mobi/parser/MobiParserIS;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v2}, Lcom/foobnix/mobi/parser/MobiParserIS;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 77
    :try_start_1
    invoke-virtual {p0}, Lcom/foobnix/mobi/parser/MobiParserIS;->getDescription()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 79
    :try_start_2
    invoke-virtual {p0}, Lcom/foobnix/mobi/parser/MobiParserIS;->close()V

    return-object v0

    :catchall_0
    move-exception v1

    invoke-virtual {p0}, Lcom/foobnix/mobi/parser/MobiParserIS;->close()V

    .line 80
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p0

    const/4 v1, 0x0

    .line 82
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0
.end method
