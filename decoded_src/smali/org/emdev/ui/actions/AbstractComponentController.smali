.class public abstract Lorg/emdev/ui/actions/AbstractComponentController;
.super Ljava/lang/Object;
.source "AbstractComponentController.java"

# interfaces
.implements Lorg/emdev/ui/actions/IActionController;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ManagedComponent:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/emdev/ui/actions/IActionController<",
        "TManagedComponent;>;"
    }
.end annotation


# instance fields
.field protected final m_actions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/emdev/ui/actions/ActionEx;",
            ">;"
        }
    .end annotation
.end field

.field protected final m_actionsLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

.field protected m_managedComponent:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TManagedComponent;"
        }
    .end annotation
.end field

.field protected final m_parent:Lorg/emdev/ui/actions/IActionController;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/emdev/ui/actions/IActionController<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TManagedComponent;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 33
    invoke-direct {p0, v0, p1}, Lorg/emdev/ui/actions/AbstractComponentController;-><init>(Lorg/emdev/ui/actions/IActionController;Ljava/lang/Object;)V

    return-void
.end method

.method protected constructor <init>(Lorg/emdev/ui/actions/IActionController;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/emdev/ui/actions/IActionController<",
            "*>;TManagedComponent;)V"
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_actions:Ljava/util/Map;

    .line 19
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v0, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_actionsLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 45
    iput-object p1, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_parent:Lorg/emdev/ui/actions/IActionController;

    .line 46
    iput-object p2, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_managedComponent:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public varargs createAction(I[Lorg/emdev/ui/actions/IActionParameter;)Lorg/emdev/ui/actions/ActionEx;
    .locals 3

    .line 149
    new-instance v0, Lorg/emdev/ui/actions/ActionEx;

    invoke-direct {v0, p0, p1}, Lorg/emdev/ui/actions/ActionEx;-><init>(Lorg/emdev/ui/actions/IActionController;I)V

    .line 151
    const-string p1, "ManagedComponent"

    iget-object v1, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_managedComponent:Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;

    .line 152
    const-string p1, "ComponentController"

    invoke-virtual {v0, p1, p0}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;

    .line 154
    array-length p1, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    aget-object v2, p2, v1

    .line 155
    invoke-virtual {v0, v2}, Lorg/emdev/ui/actions/ActionEx;->addParameter(Lorg/emdev/ui/actions/IActionParameter;)Lorg/emdev/ui/actions/ActionEx;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 158
    :cond_0
    iget-object p1, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_actionsLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 160
    :try_start_0
    iget-object p1, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_actions:Ljava/util/Map;

    iget p2, v0, Lorg/emdev/ui/actions/ActionEx;->id:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 162
    iget-object p1, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_actionsLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    return-object v0

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_actionsLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 163
    throw p1
.end method

.method public getAction(I)Lorg/emdev/ui/actions/ActionEx;
    .locals 2

    .line 95
    iget-object v0, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_actionsLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 97
    :try_start_0
    iget-object v0, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_actions:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/emdev/ui/actions/ActionEx;

    if-nez v0, :cond_0

    .line 98
    iget-object v1, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_parent:Lorg/emdev/ui/actions/IActionController;

    if-eqz v1, :cond_0

    .line 99
    invoke-interface {v1, p1}, Lorg/emdev/ui/actions/IActionController;->getAction(I)Lorg/emdev/ui/actions/ActionEx;

    move-result-object v0

    :cond_0
    if-eqz v0, :cond_1

    .line 102
    const-string p1, "Dialog"

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;

    .line 103
    const-string p1, "DialogItem"

    invoke-virtual {v0, p1, v1}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;

    .line 104
    const-string p1, "DialogSelectedItems"

    invoke-virtual {v0, p1, v1}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;

    .line 105
    const-string p1, "View"

    invoke-virtual {v0, p1, v1}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 109
    :cond_1
    iget-object p1, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_actionsLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    return-object v0

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_actionsLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 110
    throw p1
.end method

.method public getManagedComponent()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TManagedComponent;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_managedComponent:Ljava/lang/Object;

    return-object v0
.end method

.method public getOrCreateAction(I)Lorg/emdev/ui/actions/ActionEx;
    .locals 1

    .line 124
    iget-object v0, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_actionsLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 126
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/emdev/ui/actions/AbstractComponentController;->getAction(I)Lorg/emdev/ui/actions/ActionEx;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 128
    new-array v0, v0, [Lorg/emdev/ui/actions/IActionParameter;

    invoke-virtual {p0, p1, v0}, Lorg/emdev/ui/actions/AbstractComponentController;->createAction(I[Lorg/emdev/ui/actions/IActionParameter;)Lorg/emdev/ui/actions/ActionEx;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 131
    :cond_0
    iget-object p1, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_actionsLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    return-object v0

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_actionsLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 132
    throw p1
.end method

.method public getParent()Lorg/emdev/ui/actions/IActionController;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/emdev/ui/actions/IActionController<",
            "*>;"
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_parent:Lorg/emdev/ui/actions/IActionController;

    return-object v0
.end method

.method public noAction(Lorg/emdev/ui/actions/ActionEx;)V
    .locals 0

    return-void
.end method

.method public final setActionForView(Landroid/view/View;)Lorg/emdev/ui/actions/ActionEx;
    .locals 1

    .line 172
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/emdev/ui/actions/AbstractComponentController;->getOrCreateAction(I)Lorg/emdev/ui/actions/ActionEx;

    move-result-object v0

    .line 173
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method public setManagedComponent(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TManagedComponent;)V"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_actionsLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 76
    :try_start_0
    iput-object p1, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_managedComponent:Ljava/lang/Object;

    .line 77
    iget-object v0, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_actions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/emdev/ui/actions/ActionEx;

    .line 78
    const-string v2, "ManagedComponent"

    invoke-virtual {v1, v2, p1}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 81
    :cond_0
    iget-object p1, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_actionsLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lorg/emdev/ui/actions/AbstractComponentController;->m_actionsLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 82
    throw p1
.end method
