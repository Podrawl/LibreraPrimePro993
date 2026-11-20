.class public Lorg/ebookdroid/common/settings/SettingsManager;
.super Ljava/lang/Object;
.source "SettingsManager.java"


# static fields
.field private static volatile current:Lcom/foobnix/model/AppBook;

.field static listeners:Lorg/emdev/utils/listeners/ListenerProxy;

.field static final lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 14
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    sput-object v0, Lorg/ebookdroid/common/settings/SettingsManager;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 16
    new-instance v0, Lorg/emdev/utils/listeners/ListenerProxy;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    const-class v3, Lorg/ebookdroid/common/settings/listeners/IBookSettingsChangeListener;

    aput-object v3, v1, v2

    invoke-direct {v0, v1}, Lorg/emdev/utils/listeners/ListenerProxy;-><init>([Ljava/lang/Class;)V

    sput-object v0, Lorg/ebookdroid/common/settings/SettingsManager;->listeners:Lorg/emdev/utils/listeners/ListenerProxy;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addListener(Ljava/lang/Object;)V
    .locals 1

    .line 74
    sget-object v0, Lorg/ebookdroid/common/settings/SettingsManager;->listeners:Lorg/emdev/utils/listeners/ListenerProxy;

    invoke-virtual {v0, p0}, Lorg/emdev/utils/listeners/ListenerProxy;->addListener(Ljava/lang/Object;)V

    return-void
.end method

.method public static getBookSettings()Lcom/foobnix/model/AppBook;
    .locals 2

    .line 35
    sget-object v0, Lorg/ebookdroid/common/settings/SettingsManager;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 38
    :try_start_0
    sget-object v1, Lorg/ebookdroid/common/settings/SettingsManager;->current:Lcom/foobnix/model/AppBook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    return-object v1

    :catchall_0
    move-exception v0

    sget-object v1, Lorg/ebookdroid/common/settings/SettingsManager;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 41
    throw v0
.end method

.method public static getBookSettings(Ljava/lang/String;)Lcom/foobnix/model/AppBook;
    .locals 3

    .line 20
    sget-object v0, Lorg/ebookdroid/common/settings/SettingsManager;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 23
    :try_start_0
    invoke-static {p0}, Lorg/ebookdroid/common/settings/books/SharedBooks;->load(Ljava/lang/String;)Lcom/foobnix/model/AppBook;

    move-result-object v1

    sput-object v1, Lorg/ebookdroid/common/settings/SettingsManager;->current:Lcom/foobnix/model/AppBook;

    .line 24
    const-string v1, "load-getBookSettings"

    sget-object v2, Lorg/ebookdroid/common/settings/SettingsManager;->current:Lcom/foobnix/model/AppBook;

    iget v2, v2, Lcom/foobnix/model/AppBook;->p:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 25
    sget-object p0, Lorg/ebookdroid/common/settings/SettingsManager;->current:Lcom/foobnix/model/AppBook;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 29
    :goto_0
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    return-object p0

    .line 27
    :catch_0
    :try_start_1
    sget-object p0, Lorg/ebookdroid/common/settings/SettingsManager;->current:Lcom/foobnix/model/AppBook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 29
    sget-object v0, Lorg/ebookdroid/common/settings/SettingsManager;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-object v0, Lorg/ebookdroid/common/settings/SettingsManager;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 30
    throw p0
.end method

.method public static positionChanged(FF)V
    .locals 2

    .line 61
    sget-object v0, Lorg/ebookdroid/common/settings/SettingsManager;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 63
    :try_start_0
    sget-object v1, Lorg/ebookdroid/common/settings/SettingsManager;->current:Lcom/foobnix/model/AppBook;

    if-eqz v1, :cond_0

    .line 64
    sget-object v1, Lorg/ebookdroid/common/settings/SettingsManager;->current:Lcom/foobnix/model/AppBook;

    iput p0, v1, Lcom/foobnix/model/AppBook;->x:F

    .line 65
    sget-object p0, Lorg/ebookdroid/common/settings/SettingsManager;->current:Lcom/foobnix/model/AppBook;

    iput p1, p0, Lcom/foobnix/model/AppBook;->y:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    return-void

    :catchall_0
    move-exception p0

    sget-object p1, Lorg/ebookdroid/common/settings/SettingsManager;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 69
    throw p0
.end method

.method public static removeListener(Ljava/lang/Object;)V
    .locals 1

    .line 78
    sget-object v0, Lorg/ebookdroid/common/settings/SettingsManager;->listeners:Lorg/emdev/utils/listeners/ListenerProxy;

    invoke-virtual {v0, p0}, Lorg/emdev/utils/listeners/ListenerProxy;->removeListener(Ljava/lang/Object;)V

    return-void
.end method

.method public static zoomChanged(FZ)V
    .locals 2

    .line 48
    sget-object p1, Lorg/ebookdroid/common/settings/SettingsManager;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 50
    :try_start_0
    sget-object v0, Lorg/ebookdroid/common/settings/SettingsManager;->current:Lcom/foobnix/model/AppBook;

    if-eqz v0, :cond_0

    .line 51
    const-string/jumbo v0, "zoom-chaged"

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 52
    sget-object v0, Lorg/ebookdroid/common/settings/SettingsManager;->current:Lcom/foobnix/model/AppBook;

    invoke-virtual {v0, p0}, Lcom/foobnix/model/AppBook;->setZoom(F)V

    .line 53
    sget-object p0, Lorg/ebookdroid/common/settings/SettingsManager;->current:Lcom/foobnix/model/AppBook;

    invoke-static {p0}, Lorg/ebookdroid/common/settings/books/SharedBooks;->save(Lcom/foobnix/model/AppBook;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 56
    :cond_0
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    return-void

    :catchall_0
    move-exception p0

    sget-object p1, Lorg/ebookdroid/common/settings/SettingsManager;->lock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 57
    throw p0
.end method
