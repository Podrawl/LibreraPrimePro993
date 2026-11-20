.class public Lorg/ebookdroid/droids/djvu/codec/DjvuOutline;
.super Ljava/lang/Object;
.source "DjvuOutline.java"


# instance fields
.field private docHandle:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native expConsp(J)Z
.end method

.method private static native getChild(J)J
.end method

.method private static native getLink(JJ)Ljava/lang/String;
.end method

.method private static native getNext(J)J
.end method

.method private static native getTitle(J)Ljava/lang/String;
.end method

.method private static native open(J)J
.end method

.method private ttOutline(Ljava/util/List;JI)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/OutlineLink;",
            ">;JI)V"
        }
    .end annotation

    .line 29
    :goto_0
    invoke-static {p2, p3}, Lorg/ebookdroid/droids/djvu/codec/DjvuOutline;->expConsp(J)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 30
    invoke-static {p2, p3}, Lorg/ebookdroid/droids/djvu/codec/DjvuOutline;->getTitle(J)Ljava/lang/String;

    move-result-object v2

    .line 31
    iget-wide v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuOutline;->docHandle:J

    invoke-static {p2, p3, v0, v1}, Lorg/ebookdroid/droids/djvu/codec/DjvuOutline;->getLink(JJ)Ljava/lang/String;

    move-result-object v3

    if-eqz v2, :cond_0

    .line 33
    new-instance v1, Lorg/ebookdroid/core/codec/OutlineLink;

    iget-wide v5, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuOutline;->docHandle:J

    const-string v7, ""

    move v4, p4

    invoke-direct/range {v1 .. v7}, Lorg/ebookdroid/core/codec/OutlineLink;-><init>(Ljava/lang/String;Ljava/lang/String;IJLjava/lang/String;)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    move v4, p4

    .line 35
    :goto_1
    invoke-static {p2, p3}, Lorg/ebookdroid/droids/djvu/codec/DjvuOutline;->getChild(J)J

    move-result-wide v0

    add-int/lit8 p4, v4, 0x1

    .line 36
    invoke-direct {p0, p1, v0, v1, p4}, Lorg/ebookdroid/droids/djvu/codec/DjvuOutline;->ttOutline(Ljava/util/List;JI)V

    .line 38
    invoke-static {p2, p3}, Lorg/ebookdroid/droids/djvu/codec/DjvuOutline;->getNext(J)J

    move-result-wide p2

    move p4, v4

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public getOutline(J)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/OutlineLink;",
            ">;"
        }
    .end annotation

    .line 15
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 17
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 18
    iput-wide p1, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuOutline;->docHandle:J

    .line 19
    invoke-static {p1, p2}, Lorg/ebookdroid/droids/djvu/codec/DjvuOutline;->open(J)J

    move-result-wide v1

    const/4 v3, 0x0

    .line 20
    invoke-direct {p0, v0, v1, v2, v3}, Lorg/ebookdroid/droids/djvu/codec/DjvuOutline;->ttOutline(Ljava/util/List;JI)V

    .line 21
    new-instance v4, Lorg/ebookdroid/core/codec/OutlineLink;

    const-string v5, ""

    const-string v6, ""

    const-string v10, ""

    const/4 v7, -0x1

    move-wide v8, p1

    invoke-direct/range {v4 .. v10}, Lorg/ebookdroid/core/codec/OutlineLink;-><init>(Ljava/lang/String;Ljava/lang/String;IJLjava/lang/String;)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 24
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v0

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object p2, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 25
    throw p1
.end method
