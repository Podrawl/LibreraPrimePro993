.class public Lcom/foobnix/ext/CbzCbrExtractor;
.super Ljava/lang/Object;
.source "CbzCbrExtractor.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBookCover(Ljava/lang/String;)[B
    .locals 9

    .line 347
    const-string v0, "\\"

    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v2, 0x0

    .line 349
    :try_start_0
    sget-object v3, Lorg/ebookdroid/BookType;->CBZ:Lorg/ebookdroid/BookType;

    invoke-virtual {v3, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6

    invoke-static {p0}, Lcom/foobnix/ext/CbzCbrExtractor;->isZip(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_1

    .line 395
    :cond_0
    sget-object v3, Lorg/ebookdroid/BookType;->CBR:Lorg/ebookdroid/BookType;

    invoke-virtual {v3, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 396
    new-instance v3, Lcom/github/junrar/Archive;

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4}, Lcom/github/junrar/Archive;-><init>(Ljava/io/File;)V

    .line 398
    invoke-virtual {v3}, Lcom/github/junrar/Archive;->getFileHeaders()Ljava/util/List;

    move-result-object p0

    .line 399
    new-instance v4, Lcom/foobnix/ext/CbzCbrExtractor$1;

    invoke-direct {v4}, Lcom/foobnix/ext/CbzCbrExtractor$1;-><init>()V

    invoke-static {p0, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 405
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/github/junrar/rarfile/FileHeader;

    .line 407
    invoke-virtual {v4}, Lcom/github/junrar/rarfile/FileHeader;->isDirectory()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_1

    .line 408
    invoke-interface {p0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/github/junrar/rarfile/FileHeader;

    .line 411
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/github/junrar/rarfile/FileHeader;

    .line 412
    invoke-virtual {v5}, Lcom/github/junrar/rarfile/FileHeader;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_0

    .line 415
    :cond_3
    invoke-virtual {v5}, Lcom/github/junrar/rarfile/FileHeader;->getFileNameString()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 416
    invoke-virtual {v7, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 417
    invoke-virtual {v7, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/2addr v8, v6

    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 420
    :cond_4
    const-string v8, "cover"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_2

    move-object v4, v5

    .line 426
    :cond_5
    const-string p0, "fileHeader"

    invoke-virtual {v4}, Lcom/github/junrar/rarfile/FileHeader;->getFileNameString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 428
    const-string p0, "EXtract CBR"

    invoke-virtual {v4}, Lcom/github/junrar/rarfile/FileHeader;->getFileNameString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 429
    invoke-virtual {v3, v4, v1}, Lcom/github/junrar/Archive;->extractFile(Lcom/github/junrar/rarfile/FileHeader;Ljava/io/OutputStream;)V

    .line 430
    invoke-virtual {v3}, Lcom/github/junrar/Archive;->close()V

    goto/16 :goto_4

    .line 351
    :cond_6
    :goto_1
    new-instance v0, Lcom/foobnix/sys/ZipArchiveInputStream;

    invoke-direct {v0, p0}, Lcom/foobnix/sys/ZipArchiveInputStream;-><init>(Ljava/lang/String;)V

    .line 354
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    .line 356
    :cond_7
    :goto_2
    invoke-virtual {v0}, Lcom/foobnix/sys/ZipArchiveInputStream;->getNextEntry()Lcom/foobnix/sys/ArchiveEntry;

    move-result-object v5

    if-eqz v5, :cond_a

    .line 358
    invoke-virtual {v5}, Lcom/foobnix/sys/ArchiveEntry;->getName()Ljava/lang/String;

    move-result-object v5

    .line 359
    invoke-static {v5}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v4, :cond_8

    move-object v4, v6

    .line 363
    :cond_8
    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_9

    goto :goto_2

    .line 367
    :cond_9
    invoke-static {v5}, Lcom/foobnix/pdf/info/ExtUtils;->isImagePath(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 368
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 371
    :cond_a
    invoke-virtual {v0}, Lcom/foobnix/sys/ZipArchiveInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 373
    :try_start_1
    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 375
    :try_start_2
    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v0, v5}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 378
    :goto_3
    new-instance v0, Lcom/foobnix/sys/ZipArchiveInputStream;

    invoke-direct {v0, p0}, Lcom/foobnix/sys/ZipArchiveInputStream;-><init>(Ljava/lang/String;)V

    .line 381
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_b

    if-eqz v4, :cond_b

    .line 382
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 385
    :cond_b
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 386
    const-string v3, "cbz-Name-first"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 387
    :cond_c
    invoke-virtual {v0}, Lcom/foobnix/sys/ZipArchiveInputStream;->getNextEntry()Lcom/foobnix/sys/ArchiveEntry;

    move-result-object v3

    if-eqz v3, :cond_d

    .line 388
    invoke-virtual {v3}, Lcom/foobnix/sys/ArchiveEntry;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 389
    const-string p0, "cbz-Name-first-eq"

    invoke-virtual {v3}, Lcom/foobnix/sys/ArchiveEntry;->getName()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 390
    invoke-static {v0, v1}, Lcom/foobnix/mobi/parser/IOUtils;->copyClose(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 394
    :cond_d
    invoke-virtual {v0}, Lcom/foobnix/sys/ZipArchiveInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_4

    :catch_1
    move-exception p0

    .line 433
    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 435
    :cond_e
    :goto_4
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public static getBookMetaInformation(Ljava/lang/String;)Lcom/foobnix/ext/EbookMeta;
    .locals 19

    move-object/from16 v1, p0

    .line 195
    :try_start_0
    sget-object v0, Lorg/ebookdroid/BookType;->CBZ:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, v1}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const-string v3, "comicinfo.xml"

    const/4 v4, 0x0

    if-nez v0, :cond_6

    :try_start_1
    invoke-static {v1}, Lcom/foobnix/ext/CbzCbrExtractor;->isZip(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 211
    :cond_0
    sget-object v0, Lorg/ebookdroid/BookType;->CBR:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, v1}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 212
    new-instance v0, Lcom/github/junrar/Archive;

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v5}, Lcom/github/junrar/Archive;-><init>(Ljava/io/File;)V

    .line 213
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 215
    invoke-virtual {v0}, Lcom/github/junrar/Archive;->getFileHeaders()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/github/junrar/rarfile/FileHeader;

    .line 216
    invoke-virtual {v7}, Lcom/github/junrar/rarfile/FileHeader;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_2

    goto :goto_0

    .line 220
    :cond_2
    invoke-virtual {v7}, Lcom/github/junrar/rarfile/FileHeader;->getFileNameString()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 221
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 222
    invoke-virtual {v0, v7, v5}, Lcom/github/junrar/Archive;->extractFile(Lcom/github/junrar/rarfile/FileHeader;Ljava/io/OutputStream;)V

    .line 226
    :cond_3
    invoke-virtual {v0}, Lcom/github/junrar/Archive;->close()V

    .line 228
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    if-nez v0, :cond_4

    .line 229
    invoke-static {}, Lcom/foobnix/ext/EbookMeta;->Empty()Lcom/foobnix/ext/EbookMeta;

    move-result-object v0

    return-object v0

    :cond_4
    move-object v0, v4

    goto :goto_2

    :cond_5
    move-object v0, v4

    move-object v5, v0

    goto :goto_2

    .line 196
    :cond_6
    :goto_1
    invoke-static {v1}, Lcom/foobnix/sys/Zips;->buildZipArchiveInputStream(Ljava/lang/String;)Lcom/foobnix/sys/ZipArchiveInputStream;

    move-result-object v0

    .line 199
    :cond_7
    invoke-virtual {v0}, Lcom/foobnix/sys/ZipArchiveInputStream;->getNextEntry()Lcom/foobnix/sys/ArchiveEntry;

    move-result-object v5

    if-eqz v5, :cond_8

    .line 200
    invoke-virtual {v5}, Lcom/foobnix/sys/ArchiveEntry;->getName()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    .line 202
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    :cond_8
    if-nez v5, :cond_9

    .line 208
    invoke-virtual {v0}, Lcom/foobnix/sys/ZipArchiveInputStream;->close()V

    .line 209
    invoke-static {}, Lcom/foobnix/ext/EbookMeta;->Empty()Lcom/foobnix/ext/EbookMeta;

    move-result-object v0

    return-object v0

    :cond_9
    move-object v5, v4

    .line 233
    :goto_2
    invoke-static {}, Lcom/foobnix/ext/XmlParser;->buildPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 234
    const-string v6, "utf-8"

    if-eqz v0, :cond_a

    .line 235
    :try_start_2
    invoke-interface {v3, v0, v6}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    goto :goto_3

    :cond_a
    if-eqz v5, :cond_b

    .line 237
    new-instance v7, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 238
    invoke-interface {v3, v7, v6}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    goto :goto_4

    :cond_b
    :goto_3
    move-object v7, v4

    .line 241
    :goto_4
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v6
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    const-string v8, ""

    move-object/from16 v16, v0

    move-object v9, v4

    move-object v10, v9

    move-object v11, v10

    move-object v12, v11

    move v13, v6

    move-object v0, v8

    move-object v2, v0

    move-object v14, v2

    move-object v15, v14

    move-object v6, v12

    :goto_5
    const/4 v1, 0x1

    move-object/from16 v17, v3

    .line 243
    const-string v3, ", "

    if-eq v13, v1, :cond_1b

    const/4 v1, 0x2

    if-ne v13, v1, :cond_19

    if-nez v4, :cond_c

    .line 245
    :try_start_3
    const-string v1, "Title"

    move-object/from16 v18, v4

    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 246
    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v4

    goto :goto_6

    :cond_c
    move-object/from16 v18, v4

    :cond_d
    move-object/from16 v4, v18

    :goto_6
    if-nez v6, :cond_e

    .line 249
    const-string v1, "Series"

    move-object/from16 v18, v4

    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 250
    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v6

    goto :goto_7

    :cond_e
    move-object/from16 v18, v4

    :cond_f
    :goto_7
    if-nez v9, :cond_10

    .line 253
    const-string v1, "Number"

    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 254
    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v9

    .line 257
    :cond_10
    invoke-virtual {v8, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    const-string v1, "Genre"

    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 258
    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v15

    .line 261
    :cond_11
    const-string v1, "Writer"

    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    const-string v1, "Penciller"

    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    const-string v1, "Inker"

    .line 262
    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    const-string v1, "Colorist"

    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    const-string v1, "Letterer"

    .line 263
    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    const-string v1, "CoverArtist"

    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    const-string v1, "Editor"

    .line 264
    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 265
    :cond_12
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    :cond_13
    if-nez v11, :cond_14

    .line 268
    const-string v1, "Year"

    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 269
    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v11

    .line 272
    :cond_14
    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v1, "Publisher"

    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 273
    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    :cond_15
    if-nez v12, :cond_16

    .line 276
    const-string v1, "PageCount"

    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 277
    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v12

    :cond_16
    if-nez v10, :cond_17

    .line 280
    const-string v1, "LanguageISO"

    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 281
    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v10

    .line 284
    :cond_17
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    const-string v1, "GTIN"

    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 285
    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v0

    :cond_18
    move-object/from16 v4, v18

    goto :goto_8

    :cond_19
    move-object/from16 v18, v4

    :goto_8
    const/4 v1, 0x3

    if-ne v13, v1, :cond_1a

    .line 289
    const-string v1, "ComicInfo"

    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_9

    .line 293
    :cond_1a
    invoke-interface/range {v17 .. v17}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v13

    move-object/from16 v3, v17

    goto/16 :goto_5

    :cond_1b
    move-object/from16 v18, v4

    :goto_9
    move-object v1, v0

    if-eqz v16, :cond_1c

    .line 297
    invoke-virtual/range {v16 .. v16}, Lcom/foobnix/sys/ZipArchiveInputStream;->close()V

    goto :goto_a

    :cond_1c
    if-eqz v5, :cond_1d

    .line 299
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 300
    invoke-virtual {v7}, Ljava/io/ByteArrayInputStream;->close()V

    .line 303
    :cond_1d
    :goto_a
    invoke-static {v14, v3, v8}, Lcom/foobnix/android/utils/TxtUtils;->replaceFirst(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 305
    new-instance v3, Lcom/foobnix/ext/EbookMeta;

    const-string v5, ",$"

    invoke-virtual {v15, v5, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v0, v6, v5}, Lcom/foobnix/ext/EbookMeta;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 307
    const-string v5, "."

    if-eqz v9, :cond_1f

    .line 308
    :try_start_4
    invoke-virtual {v9, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 309
    invoke-static {v9}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/foobnix/ext/EbookMeta;->setsIndex(Ljava/lang/Integer;)V

    goto :goto_b

    .line 311
    :cond_1e
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/foobnix/ext/EbookMeta;->setsIndex(Ljava/lang/Integer;)V

    .line 313
    :goto_b
    const-string v0, "cbz/cbr"

    invoke-virtual {v3}, Lcom/foobnix/ext/EbookMeta;->getsIndex()Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_c

    :catch_0
    move-exception v0

    .line 316
    :try_start_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " ["

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "]"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 317
    invoke-virtual {v3, v4}, Lcom/foobnix/ext/EbookMeta;->setTitle(Ljava/lang/String;)V

    const/4 v4, 0x0

    .line 318
    new-array v6, v4, [Ljava/lang/Object;

    invoke-static {v0, v6}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 320
    :cond_1f
    :goto_c
    invoke-virtual {v3, v10}, Lcom/foobnix/ext/EbookMeta;->setLang(Ljava/lang/String;)V

    .line 321
    invoke-virtual {v3, v11}, Lcom/foobnix/ext/EbookMeta;->setYear(Ljava/lang/String;)V

    .line 322
    invoke-virtual {v3, v2}, Lcom/foobnix/ext/EbookMeta;->setPublisher(Ljava/lang/String;)V

    .line 323
    invoke-virtual {v3, v1}, Lcom/foobnix/ext/EbookMeta;->setIsbn(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    if-eqz v12, :cond_21

    .line 326
    :try_start_6
    invoke-virtual {v12, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 327
    invoke-static {v12}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {v3, v0}, Lcom/foobnix/ext/EbookMeta;->setPagesCount(I)V

    goto :goto_d

    .line 329
    :cond_20
    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v3, v0}, Lcom/foobnix/ext/EbookMeta;->setPagesCount(I)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_d

    :catch_1
    move-exception v0

    .line 332
    :try_start_7
    invoke-static/range {p0 .. p0}, Lcom/foobnix/ext/CbzCbrExtractor;->getPageCount(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v3, v1}, Lcom/foobnix/ext/EbookMeta;->setPagesCount(I)V

    const/4 v4, 0x0

    .line 333
    new-array v1, v4, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_d

    .line 336
    :cond_21
    invoke-static/range {p0 .. p0}, Lcom/foobnix/ext/CbzCbrExtractor;->getPageCount(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v3, v0}, Lcom/foobnix/ext/EbookMeta;->setPagesCount(I)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    :goto_d
    return-object v3

    :catch_2
    move-exception v0

    const/4 v4, 0x0

    .line 340
    new-array v1, v4, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 341
    invoke-static {}, Lcom/foobnix/ext/EbookMeta;->Empty()Lcom/foobnix/ext/EbookMeta;

    move-result-object v0

    return-object v0
.end method

.method public static getBookOverview(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 103
    const-string v0, ""

    .line 109
    :try_start_0
    sget-object v1, Lorg/ebookdroid/BookType;->CBZ:Lorg/ebookdroid/BookType;

    invoke-virtual {v1, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "comicinfo.xml"

    const/4 v3, 0x0

    if-nez v1, :cond_6

    :try_start_1
    invoke-static {p0}, Lcom/foobnix/ext/CbzCbrExtractor;->isZip(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 124
    :cond_0
    sget-object v1, Lorg/ebookdroid/BookType;->CBR:Lorg/ebookdroid/BookType;

    invoke-virtual {v1, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 125
    new-instance v1, Lcom/github/junrar/Archive;

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v4}, Lcom/github/junrar/Archive;-><init>(Ljava/io/File;)V

    .line 126
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 128
    invoke-virtual {v1}, Lcom/github/junrar/Archive;->getFileHeaders()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/github/junrar/rarfile/FileHeader;

    .line 129
    invoke-virtual {v5}, Lcom/github/junrar/rarfile/FileHeader;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_0

    .line 133
    :cond_2
    invoke-virtual {v5}, Lcom/github/junrar/rarfile/FileHeader;->getFileNameString()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    .line 134
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 135
    invoke-virtual {v1, v5, p0}, Lcom/github/junrar/Archive;->extractFile(Lcom/github/junrar/rarfile/FileHeader;Ljava/io/OutputStream;)V

    .line 139
    :cond_3
    invoke-virtual {v1}, Lcom/github/junrar/Archive;->close()V

    .line 141
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v1

    if-nez v1, :cond_4

    return-object v0

    :cond_4
    move-object v1, p0

    move-object p0, v3

    goto :goto_2

    :cond_5
    move-object p0, v3

    move-object v1, p0

    goto :goto_2

    .line 110
    :cond_6
    :goto_1
    invoke-static {p0}, Lcom/foobnix/sys/Zips;->buildZipArchiveInputStream(Ljava/lang/String;)Lcom/foobnix/sys/ZipArchiveInputStream;

    move-result-object p0

    .line 113
    :cond_7
    invoke-virtual {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->getNextEntry()Lcom/foobnix/sys/ArchiveEntry;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 114
    invoke-virtual {v1}, Lcom/foobnix/sys/ArchiveEntry;->getName()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 115
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    :cond_8
    if-nez v1, :cond_9

    .line 121
    invoke-virtual {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->close()V

    return-object v0

    :cond_9
    move-object v1, v3

    .line 146
    :goto_2
    invoke-static {}, Lcom/foobnix/ext/XmlParser;->buildPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 147
    const-string v4, "utf-8"

    if-eqz p0, :cond_a

    .line 148
    :try_start_2
    invoke-interface {v2, p0, v4}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    goto :goto_3

    :cond_a
    if-eqz v1, :cond_b

    .line 150
    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 151
    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 154
    :cond_b
    :goto_3
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v4

    :goto_4
    const/4 v5, 0x1

    if-eq v4, v5, :cond_d

    const/4 v5, 0x2

    if-ne v4, v5, :cond_c

    .line 158
    const-string v4, "Summary"

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 159
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 163
    :cond_c
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v4

    goto :goto_4

    :cond_d
    :goto_5
    if-eqz p0, :cond_e

    .line 167
    invoke-virtual {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->close()V

    return-object v0

    :cond_e
    if-eqz v1, :cond_f

    .line 169
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 170
    invoke-virtual {v3}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_f
    return-object v0

    :catch_0
    move-exception p0

    const/4 v1, 0x0

    .line 173
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static getPageCount(Ljava/lang/String;)I
    .locals 6

    const/4 v0, 0x0

    .line 61
    :try_start_0
    sget-object v1, Lorg/ebookdroid/BookType;->CBZ:Lorg/ebookdroid/BookType;

    invoke-virtual {v1, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const-string v2, "comicinfo.xml"

    if-nez v1, :cond_5

    :try_start_1
    invoke-static {p0}, Lcom/foobnix/ext/CbzCbrExtractor;->isZip(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 78
    :cond_0
    sget-object v1, Lorg/ebookdroid/BookType;->CBR:Lorg/ebookdroid/BookType;

    invoke-virtual {v1, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 79
    new-instance v1, Lcom/github/junrar/Archive;

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v3}, Lcom/github/junrar/Archive;-><init>(Ljava/io/File;)V

    .line 81
    invoke-virtual {v1}, Lcom/github/junrar/Archive;->getFileHeaders()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move v3, v0

    :goto_0
    :try_start_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/github/junrar/rarfile/FileHeader;

    .line 82
    invoke-virtual {v4}, Lcom/github/junrar/rarfile/FileHeader;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    .line 86
    :cond_1
    invoke-virtual {v4}, Lcom/github/junrar/rarfile/FileHeader;->getFileNameString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 87
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 94
    :cond_3
    invoke-virtual {v1}, Lcom/github/junrar/Archive;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return v3

    :cond_4
    return v0

    .line 63
    :cond_5
    :goto_1
    :try_start_3
    invoke-static {p0}, Lcom/foobnix/sys/Zips;->buildZipArchiveInputStream(Ljava/lang/String;)Lcom/foobnix/sys/ZipArchiveInputStream;

    move-result-object p0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    move v3, v0

    .line 65
    :goto_2
    :try_start_4
    invoke-virtual {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->getNextEntry()Lcom/foobnix/sys/ArchiveEntry;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 66
    invoke-virtual {v1}, Lcom/foobnix/sys/ArchiveEntry;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_2

    .line 70
    :cond_6
    invoke-virtual {v1}, Lcom/foobnix/sys/ArchiveEntry;->getName()Ljava/lang/String;

    move-result-object v1

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 71
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_2

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 77
    :cond_8
    invoke-virtual {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    return v3

    :catch_0
    move-exception p0

    goto :goto_3

    :catch_1
    move-exception p0

    move v3, v0

    .line 97
    :goto_3
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return v3
.end method

.method public static isDoc(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 44
    :try_start_0
    new-array v0, v0, [B

    .line 45
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 46
    invoke-virtual {v2, v0}, Ljava/io/FileInputStream;->read([B)I

    .line 47
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 48
    const-string p0, "isDOC buffer"

    aget-byte v2, v0, v1

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    const/4 v3, 0x1

    aget-byte v4, v0, v3

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    filled-new-array {v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 49
    aget-byte p0, v0, v1

    const/16 v2, -0x30

    if-ne p0, v2, :cond_0

    aget-byte p0, v0, v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v0, -0x31

    if-ne p0, v0, :cond_0

    return v3

    :catch_0
    move-exception p0

    .line 53
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_0
    return v1
.end method

.method public static isZip(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 29
    :try_start_0
    new-array v0, v0, [B

    .line 30
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 31
    invoke-virtual {v2, v0}, Ljava/io/FileInputStream;->read([B)I

    .line 32
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 33
    aget-byte p0, v0, v1

    const/16 v2, 0x50

    if-ne p0, v2, :cond_0

    const/4 p0, 0x1

    aget-byte v0, v0, p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v2, 0x4b

    if-ne v0, v2, :cond_0

    return p0

    :catch_0
    move-exception p0

    .line 37
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_0
    return v1
.end method
