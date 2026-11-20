.class public Lat/stefl/commons/util/collection/SingleLinkedNode;
.super Ljava/lang/Object;
.source "SingleLinkedNode.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lat/stefl/commons/util/collection/SingleLinkedNode$EntryIterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private entry:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TE;"
        }
    .end annotation
.end field

.field private next:Lat/stefl/commons/util/collection/SingleLinkedNode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/collection/SingleLinkedNode<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetentry(Lat/stefl/commons/util/collection/SingleLinkedNode;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lat/stefl/commons/util/collection/SingleLinkedNode;->entry:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetnext(Lat/stefl/commons/util/collection/SingleLinkedNode;)Lat/stefl/commons/util/collection/SingleLinkedNode;
    .locals 0

    iget-object p0, p0, Lat/stefl/commons/util/collection/SingleLinkedNode;->next:Lat/stefl/commons/util/collection/SingleLinkedNode;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lat/stefl/commons/util/collection/SingleLinkedNode;->entry:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Lat/stefl/commons/util/collection/SingleLinkedNode;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;",
            "Lat/stefl/commons/util/collection/SingleLinkedNode<",
            "TE;>;)V"
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p1, p0, Lat/stefl/commons/util/collection/SingleLinkedNode;->entry:Ljava/lang/Object;

    .line 58
    iput-object p2, p0, Lat/stefl/commons/util/collection/SingleLinkedNode;->next:Lat/stefl/commons/util/collection/SingleLinkedNode;

    return-void
.end method

.method public static hasCycle(Lat/stefl/commons/util/collection/SingleLinkedNode;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Lat/stefl/commons/util/collection/SingleLinkedNode<",
            "TE;>;)Z"
        }
    .end annotation

    .line 10
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 13
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/SingleLinkedNode;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 14
    iget-object p0, p0, Lat/stefl/commons/util/collection/SingleLinkedNode;->next:Lat/stefl/commons/util/collection/SingleLinkedNode;

    .line 15
    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 16
    :cond_0
    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public append(Lat/stefl/commons/util/collection/SingleLinkedNode;)Lat/stefl/commons/util/collection/SingleLinkedNode;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/util/collection/SingleLinkedNode<",
            "TE;>;)",
            "Lat/stefl/commons/util/collection/SingleLinkedNode<",
            "TE;>;"
        }
    .end annotation

    .line 82
    invoke-virtual {p0, p1}, Lat/stefl/commons/util/collection/SingleLinkedNode;->setNext(Lat/stefl/commons/util/collection/SingleLinkedNode;)V

    return-object p1
.end method

.method public getEntry()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lat/stefl/commons/util/collection/SingleLinkedNode;->entry:Ljava/lang/Object;

    return-object v0
.end method

.method public getNext()Lat/stefl/commons/util/collection/SingleLinkedNode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lat/stefl/commons/util/collection/SingleLinkedNode<",
            "TE;>;"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lat/stefl/commons/util/collection/SingleLinkedNode;->next:Lat/stefl/commons/util/collection/SingleLinkedNode;

    return-object v0
.end method

.method public hasNext()Z
    .locals 1

    .line 62
    iget-object v0, p0, Lat/stefl/commons/util/collection/SingleLinkedNode;->next:Lat/stefl/commons/util/collection/SingleLinkedNode;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    .line 88
    new-instance v0, Lat/stefl/commons/util/collection/SingleLinkedNode$EntryIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lat/stefl/commons/util/collection/SingleLinkedNode$EntryIterator;-><init>(Lat/stefl/commons/util/collection/SingleLinkedNode;Lat/stefl/commons/util/collection/SingleLinkedNode-IA;)V

    return-object v0
.end method

.method public setEntry(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 74
    iput-object p1, p0, Lat/stefl/commons/util/collection/SingleLinkedNode;->entry:Ljava/lang/Object;

    return-void
.end method

.method public setNext(Lat/stefl/commons/util/collection/SingleLinkedNode;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/util/collection/SingleLinkedNode<",
            "TE;>;)V"
        }
    .end annotation

    .line 78
    iput-object p1, p0, Lat/stefl/commons/util/collection/SingleLinkedNode;->next:Lat/stefl/commons/util/collection/SingleLinkedNode;

    return-void
.end method
