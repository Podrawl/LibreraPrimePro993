.class public Lorg/ebookdroid/droids/djvu/codec/DjvuContext;
.super Lorg/ebookdroid/core/codec/AbstractCodecContext;
.source "DjvuContext.java"


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 10
    invoke-static {}, Lorg/ebookdroid/droids/djvu/codec/DjvuContext;->createT()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lorg/ebookdroid/core/codec/AbstractCodecContext;-><init>(J)V

    return-void
.end method

.method private static native create()J
.end method

.method public static createT()J
    .locals 3

    .line 14
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 16
    :try_start_0
    invoke-static {}, Lorg/ebookdroid/droids/djvu/codec/DjvuContext;->create()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 18
    sget-object v2, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-wide v0

    :catchall_0
    move-exception v0

    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 19
    throw v0
.end method

.method private static native free(J)V
.end method


# virtual methods
.method protected freeContext()V
    .locals 2

    .line 35
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 37
    :try_start_0
    invoke-virtual {p0}, Lorg/ebookdroid/droids/djvu/codec/DjvuContext;->getContextHandle()J

    move-result-wide v0

    invoke-static {v0, v1}, Lorg/ebookdroid/droids/djvu/codec/DjvuContext;->free(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    :catchall_0
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void
.end method

.method public bridge synthetic openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 7
    invoke-virtual {p0, p1, p2}, Lorg/ebookdroid/droids/djvu/codec/DjvuContext;->openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;

    move-result-object p1

    return-object p1
.end method

.method public openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;
    .locals 0

    .line 30
    new-instance p2, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;

    invoke-direct {p2, p0, p1}, Lorg/ebookdroid/droids/djvu/codec/DjvuDocument;-><init>(Lorg/ebookdroid/droids/djvu/codec/DjvuContext;Ljava/lang/String;)V

    return-object p2
.end method
