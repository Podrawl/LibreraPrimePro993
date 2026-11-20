.class public Lcom/foobnix/ext/DocxExtractor;
.super Ljava/lang/Object;
.source "DocxExtractor.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getLang(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 18
    const-string v0, ""

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "docx-path"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 19
    invoke-static {p0}, Lcom/foobnix/sys/Zips;->buildZipArchiveInputStream(Ljava/lang/String;)Lcom/foobnix/sys/ZipArchiveInputStream;

    move-result-object p0

    .line 57
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->getNextEntry()Lcom/foobnix/sys/ArchiveEntry;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 58
    invoke-virtual {v2}, Lcom/foobnix/sys/ArchiveEntry;->getName()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 60
    const-string v3, "styles.xml"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 62
    invoke-static {}, Lcom/foobnix/ext/XmlParser;->buildPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v2

    .line 63
    const-string v3, "utf-8"

    invoke-interface {v2, p0, v3}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 65
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v3

    move v4, v1

    :goto_0
    const/4 v5, 0x1

    if-eq v3, v5, :cond_0

    const/4 v6, 0x2

    if-ne v3, v6, :cond_3

    .line 72
    const-string v3, "w:style"

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 74
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v3

    move v4, v5

    goto :goto_0

    :cond_1
    if-eqz v4, :cond_3

    .line 79
    const-string v3, "w:lang"

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 83
    const-string v3, "w:val"

    const/4 v4, 0x0

    invoke-interface {v2, v4, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 84
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 85
    const-string v3, "w:eastAsia"

    invoke-interface {v2, v4, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 88
    :cond_2
    const-string v2, "docx-lang"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 89
    invoke-virtual {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->close()V

    return-object v3

    .line 93
    :cond_3
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v3

    goto :goto_0

    .line 98
    :cond_4
    invoke-virtual {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 101
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0
.end method
