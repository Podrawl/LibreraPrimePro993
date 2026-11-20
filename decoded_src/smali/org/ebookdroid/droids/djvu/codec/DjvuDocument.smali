.class public Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;
.super Lorg/ebookdroid/core/codec/AbstractCodecDocument;
.source "DjvuDocument.java"


# instance fields
.field private fileName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/ebookdroid/droids/djvu/codec/DjvuContext;Ljava/lang/String;)V
    .locals 2

    .line 26
    invoke-virtual {p1}, Lorg/ebookdroid/droids/djvu/codec/DjvuContext;->getContextHandle()J

    move-result-wide v0

    invoke-static {v0, v1, p2}, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->open(JLjava/lang/String;)J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Lorg/ebookdroid/core/codec/AbstractCodecDocument;-><init>(Lorg/ebookdroid/core/codec/CodecContext;J)V

    .line 27
    iput-object p2, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->fileName:Ljava/lang/String;

    .line 28
    iget-wide v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->documentHandle:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "MUPDF! open document djvu"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method private static native free(J)V
.end method

.method private static native getMeta(JLjava/lang/String;)Ljava/lang/String;
.end method

.method private static native getMetaKeys(J)Ljava/lang/String;
.end method

.method private static native getPage(JI)J
.end method

.method private static native getPageCount(J)I
.end method

.method private static native getPageInfo(JIJLorg/ebookdroid/core/codec/CodecPageInfo;)I
.end method

.method private static native open(JLjava/lang/String;)J
.end method


# virtual methods
.method public deleteAnnotation(JI)V
    .locals 0

    return-void
.end method

.method public documentToHtml()Ljava/lang/String;
    .locals 1

    .line 105
    const-string v0, ""

    return-object v0
.end method

.method protected freeDocument()V
    .locals 2

    .line 147
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 149
    :try_start_0
    iget-wide v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->documentHandle:J

    invoke-static {v0, v1}, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->free(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 151
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 153
    iget-wide v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->documentHandle:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v1, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->fileName:Ljava/lang/String;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "MUPDF! recycle document djvu"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :catchall_0
    move-exception v0

    .line 151
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 152
    throw v0
.end method

.method public getBookAuthor()Ljava/lang/String;
    .locals 2

    .line 175
    const-string v0, "author"

    invoke-virtual {p0, v0}, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "authors"

    invoke-virtual {p0, v1}, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, " "

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/TxtUtils;->joinTrim(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getBookTitle()Ljava/lang/String;
    .locals 3

    .line 180
    const-string v0, "title"

    invoke-virtual {p0, v0}, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "booktitle"

    invoke-virtual {p0, v1}, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "name"

    invoke-virtual {p0, v2}, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, " "

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/TxtUtils;->joinTrim(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getBookType()Lorg/ebookdroid/BookType;
    .locals 1

    .line 38
    sget-object v0, Lorg/ebookdroid/BookType;->DJVU:Lorg/ebookdroid/BookType;

    return-object v0
.end method

.method public getMediaAttachments()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getMeta(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 68
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 70
    :try_start_0
    iget-wide v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->documentHandle:J

    invoke-static {v0, v1, p1}, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->getMeta(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 71
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->nullNullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object p1

    :catchall_0
    move-exception p1

    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 74
    throw p1
.end method

.method public getMetaKeys()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 79
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 81
    :try_start_0
    iget-wide v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->documentHandle:J

    invoke-static {v0, v1}, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->getMetaKeys(J)Ljava/lang/String;

    move-result-object v0

    .line 82
    const-string v1, "getMetaKeys"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 83
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 84
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 87
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v0

    :cond_0
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 89
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :catchall_0
    move-exception v0

    .line 87
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 88
    throw v0
.end method

.method public getOutline()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/OutlineLink;",
            ">;"
        }
    .end annotation

    .line 57
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 59
    :try_start_0
    new-instance v0, Lorg/ebookdroid/droids/djvu/codec/DjvuOutline;

    invoke-direct {v0}, Lorg/ebookdroid/droids/djvu/codec/DjvuOutline;-><init>()V

    .line 60
    iget-wide v1, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->documentHandle:J

    invoke-virtual {v0, v1, v2}, Lorg/ebookdroid/droids/djvu/codec/DjvuOutline;->getOutline(J)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 62
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v0

    :catchall_0
    move-exception v0

    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 63
    throw v0
.end method

.method public getPageCount()I
    .locals 2

    .line 110
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 112
    :try_start_0
    iget-wide v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->documentHandle:J

    invoke-static {v0, v1}, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->getPageCount(J)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v0

    :catchall_0
    move-exception v0

    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 115
    throw v0
.end method

.method public getPageCount(III)I
    .locals 0

    .line 121
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 123
    :try_start_0
    invoke-virtual {p0}, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->getPageCount()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 125
    sget-object p2, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return p1

    :catchall_0
    move-exception p1

    sget-object p2, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 126
    throw p1
.end method

.method public getPageInfo(I)Lorg/ebookdroid/core/codec/CodecPageInfo;
    .locals 7

    .line 131
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 133
    :try_start_0
    new-instance v6, Lorg/ebookdroid/core/codec/CodecPageInfo;

    invoke-direct {v6}, Lorg/ebookdroid/core/codec/CodecPageInfo;-><init>()V

    .line 134
    iget-wide v1, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->documentHandle:J

    iget-object v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->context:Lorg/ebookdroid/core/codec/CodecContext;

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecContext;->getContextHandle()J

    move-result-wide v4

    move v3, p1

    invoke-static/range {v1 .. v6}, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->getPageInfo(JIJLorg/ebookdroid/core/codec/CodecPageInfo;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 141
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    const/4 p1, 0x0

    return-object p1

    :cond_0
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v6

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 142
    throw p1
.end method

.method public bridge synthetic getPageInner(I)Lorg/ebookdroid/core/codec/CodecPage;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 21
    invoke-virtual {p0, p1}, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->getPageInner(I)Lorg/ebookdroid/droids/djvu/codec/DjvuPage;

    move-result-object p1

    return-object p1
.end method

.method public getPageInner(I)Lorg/ebookdroid/droids/djvu/codec/DjvuPage;
    .locals 11

    .line 94
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 96
    :try_start_0
    const-string v0, "DjvuPage_getPage"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 97
    new-instance v2, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;

    iget-object v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->context:Lorg/ebookdroid/core/codec/CodecContext;

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecContext;->getContextHandle()J

    move-result-wide v3

    iget-wide v5, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->documentHandle:J

    iget-wide v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->documentHandle:J

    invoke-static {v0, v1, p1}, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->getPage(JI)J

    move-result-wide v7

    iget-object v10, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->fileName:Ljava/lang/String;

    move v9, p1

    invoke-direct/range {v2 .. v10}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;-><init>(JJJILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v2

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 100
    throw p1
.end method

.method public hasChanges()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public saveAnnotations(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public searchText(ILjava/lang/String;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ebookdroid/core/codec/CodecDocument$DocSearchNotSupported;
        }
    .end annotation

    .line 158
    iget-wide v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->documentHandle:J

    iget-object v2, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->context:Lorg/ebookdroid/core/codec/CodecContext;

    invoke-interface {v2}, Lorg/ebookdroid/core/codec/CodecContext;->getContextHandle()J

    move-result-wide v3

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    move v2, p1

    invoke-static/range {v0 .. v5}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->getPageTextSync(JIJLjava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 159
    invoke-static {p1}, Lorg/emdev/utils/LengthUtils;->isNotEmpty(Ljava/util/Collection;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 160
    invoke-virtual {p0, v2}, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;->getPageInfo(I)Lorg/ebookdroid/core/codec/CodecPageInfo;

    move-result-object p2

    .line 161
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/core/codec/PageTextBox;

    .line 162
    iget v2, p2, Lorg/ebookdroid/core/codec/CodecPageInfo;->width:I

    int-to-float v2, v2

    iget v3, p2, Lorg/ebookdroid/core/codec/CodecPageInfo;->height:I

    int-to-float v3, v3

    invoke-static {v1, v2, v3}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->normalizeTextBox(Lorg/ebookdroid/core/codec/PageTextBox;FF)V

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public setMeta(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method
