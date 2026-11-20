.class public Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;
.super Ljava/lang/Object;
.source "MuPdfOutline.java"


# static fields
.field public static final EPUB_3_PAGES:Ljava/lang/String; = "Epub3 pages"

.field private static final temp:[F


# instance fields
.field private docHandle:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    .line 19
    new-array v0, v0, [F

    sput-object v0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->temp:[F

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native fillLinkTargetPoint(J[F)I
.end method

.method private static native free(J)V
.end method

.method private static native getChild(J)J
.end method

.method private static native getLink(JJ)Ljava/lang/String;
.end method

.method private static native getLinkUri(JJ)Ljava/lang/String;
.end method

.method private static native getNext(J)J
.end method

.method private static native getTitle(JJ)Ljava/lang/String;
.end method

.method private static native getTitleArray(JJ)[B
.end method

.method private static native open(J)J
.end method

.method private ttOutline(Ljava/util/List;JI)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/OutlineLink;",
            ">;JI)V"
        }
    .end annotation

    :goto_0
    const-wide/16 v0, -0x1

    cmp-long v0, p2, v0

    if-eqz v0, :cond_6

    .line 106
    invoke-virtual {p0, p2, p3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->getTitleMod(J)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 111
    :cond_0
    iget-wide v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->docHandle:J

    invoke-static {p2, p3, v1, v2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->getLinkUri(JJ)Ljava/lang/String;

    move-result-object v9

    .line 113
    iget-wide v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->docHandle:J

    invoke-static {p2, p3, v1, v2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->getLink(JJ)Ljava/lang/String;

    move-result-object v5

    .line 115
    const-string v1, "linkUri"

    filled-new-array {v9, v0, v5}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 117
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isShowTestBooks:Z

    if-eqz v1, :cond_1

    if-eqz v9, :cond_1

    .line 118
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    move-object v4, v0

    if-eqz v4, :cond_4

    .line 123
    new-instance v3, Lorg/ebookdroid/core/codec/OutlineLink;

    iget-wide v7, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->docHandle:J

    move v6, p4

    invoke-direct/range {v3 .. v9}, Lorg/ebookdroid/core/codec/OutlineLink;-><init>(Ljava/lang/String;Ljava/lang/String;IJLjava/lang/String;)V

    .line 126
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p4

    iget p4, p4, Lcom/foobnix/model/AppState;->outlineMode:I

    const-string v0, "[subtitle]"

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p4, v2, :cond_2

    .line 127
    invoke-virtual {v3}, Lorg/ebookdroid/core/codec/OutlineLink;->getTitle()Ljava/lang/String;

    move-result-object p4

    .line 128
    invoke-virtual {p4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p4

    if-eqz p4, :cond_2

    move p4, v1

    goto :goto_1

    :cond_2
    move p4, v2

    .line 132
    :goto_1
    invoke-virtual {v3}, Lorg/ebookdroid/core/codec/OutlineLink;->getTitle()Ljava/lang/String;

    move-result-object v4

    const-string v5, "[title]"

    .line 133
    const-string v7, ""

    invoke-virtual {v4, v5, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 134
    invoke-virtual {v4, v0, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 132
    invoke-virtual {v3, v0}, Lorg/ebookdroid/core/codec/OutlineLink;->setTitle(Ljava/lang/String;)V

    .line 136
    invoke-virtual {v3}, Lorg/ebookdroid/core/codec/OutlineLink;->getTitle()Ljava/lang/String;

    move-result-object v0

    .line 137
    const-string/jumbo v4, "~@~"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 139
    :try_start_0
    invoke-virtual {v3}, Lorg/ebookdroid/core/codec/OutlineLink;->getTitle()Ljava/lang/String;

    move-result-object v0

    .line 140
    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 141
    aget-object v4, v0, v1

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 142
    invoke-virtual {v3, v4}, Lorg/ebookdroid/core/codec/OutlineLink;->setLevel(I)V

    .line 143
    aget-object v0, v0, v2

    invoke-virtual {v3, v0}, Lorg/ebookdroid/core/codec/OutlineLink;->setTitle(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 145
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_3
    :goto_2
    if-eqz p4, :cond_5

    .line 150
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_4
    move v6, p4

    .line 154
    :cond_5
    :goto_3
    invoke-static {p2, p3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->getChild(J)J

    move-result-wide v0

    add-int/lit8 p4, v6, 0x1

    .line 155
    invoke-direct {p0, p1, v0, v1, p4}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->ttOutline(Ljava/util/List;JI)V

    .line 157
    invoke-static {p2, p3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->getNext(J)J

    move-result-wide p2

    move p4, v6

    goto/16 :goto_0

    :cond_6
    :goto_4
    return-void
.end method


# virtual methods
.method public getOutline(Lorg/ebookdroid/core/codec/AbstractCodecDocument;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ebookdroid/core/codec/AbstractCodecDocument;",
            ")",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/OutlineLink;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 44
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 46
    :cond_0
    invoke-virtual {p1}, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->getDocumentHandle()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "getOutline"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 48
    invoke-virtual {p1}, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->getDocumentHandle()J

    move-result-wide v1

    iput-wide v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->docHandle:J

    .line 56
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 58
    :try_start_0
    invoke-virtual {p1}, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->isRecycled()Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 59
    const-string p1, "getOutline isRecycled"

    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 60
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object p1

    .line 63
    :cond_1
    :try_start_1
    iget-wide v2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->docHandle:J

    invoke-static {v2, v3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->open(J)J

    move-result-wide v2

    .line 65
    invoke-direct {p0, v0, v2, v3, v1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->ttOutline(Ljava/util/List;JI)V

    .line 67
    iget-wide v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->docHandle:J

    invoke-static {v1, v2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->free(J)V

    .line 69
    new-instance v3, Lorg/ebookdroid/core/codec/OutlineLink;

    const-string v4, ""

    const-string v5, ""

    iget-wide v7, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->docHandle:J

    const-string v9, ""

    const/4 v6, -0x1

    invoke-direct/range {v3 .. v9}, Lorg/ebookdroid/core/codec/OutlineLink;-><init>(Ljava/lang/String;Ljava/lang/String;IJLjava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 71
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 79
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isShowPageNumbers:Z

    if-eqz p1, :cond_2

    sget-object p1, Lcom/foobnix/ext/Fb2Extractor;->epub3Pages:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 80
    new-instance v1, Lorg/ebookdroid/core/codec/OutlineLink;

    iget-wide v5, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->docHandle:J

    const-string v7, ""

    const-string v2, "Epub3 pages"

    const-string v3, ""

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v7}, Lorg/ebookdroid/core/codec/OutlineLink;-><init>(Ljava/lang/String;Ljava/lang/String;IJLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    sget-object p1, Lcom/foobnix/ext/Fb2Extractor;->epub3Pages:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 82
    new-instance v2, Lorg/ebookdroid/core/codec/OutlineLink;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Page "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/foobnix/ext/Fb2Extractor;->epub3Pages:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iget-wide v6, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->docHandle:J

    sget-object v5, Lcom/foobnix/ext/Fb2Extractor;->epub3Pages:Ljava/util/Map;

    .line 83
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Ljava/lang/String;

    const/4 v5, 0x1

    invoke-direct/range {v2 .. v8}, Lorg/ebookdroid/core/codec/OutlineLink;-><init>(Ljava/lang/String;Ljava/lang/String;IJLjava/lang/String;)V

    .line 82
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 71
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 72
    throw p1
.end method

.method public getTitleMod(J)Ljava/lang/String;
    .locals 3

    .line 94
    const-string v0, ""

    :try_start_0
    iget-wide v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->docHandle:J

    invoke-static {v1, v2, p1, p2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfOutline;->getTitleArray(JJ)[B

    move-result-object p1

    if-nez p1, :cond_0

    return-object v0

    .line 98
    :cond_0
    new-instance p2, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p2, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    :catch_0
    return-object v0
.end method
