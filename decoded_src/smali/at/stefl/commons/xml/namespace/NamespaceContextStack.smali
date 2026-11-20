.class public Lat/stefl/commons/xml/namespace/NamespaceContextStack;
.super Ljava/lang/Object;
.source "NamespaceContextStack.java"

# interfaces
.implements Lat/stefl/commons/xml/namespace/NamespaceContext;


# instance fields
.field private contextStack:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lat/stefl/commons/xml/namespace/NamespaceContextMap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/xml/namespace/NamespaceContextStack;->contextStack:Ljava/util/LinkedList;

    .line 15
    invoke-virtual {p0}, Lat/stefl/commons/xml/namespace/NamespaceContextStack;->push()V

    return-void
.end method

.method private peek()Lat/stefl/commons/xml/namespace/NamespaceContextMap;
    .locals 1

    .line 19
    iget-object v0, p0, Lat/stefl/commons/xml/namespace/NamespaceContextStack;->contextStack:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/xml/namespace/NamespaceContextMap;

    return-object v0
.end method


# virtual methods
.method public getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 24
    invoke-direct {p0}, Lat/stefl/commons/xml/namespace/NamespaceContextStack;->peek()Lat/stefl/commons/xml/namespace/NamespaceContextMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Lat/stefl/commons/xml/namespace/NamespaceContextMap;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getPrefix(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 29
    invoke-direct {p0}, Lat/stefl/commons/xml/namespace/NamespaceContextStack;->peek()Lat/stefl/commons/xml/namespace/NamespaceContextMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Lat/stefl/commons/xml/namespace/NamespaceContextMap;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getPrefixes(Ljava/lang/String;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Lat/stefl/commons/xml/namespace/NamespaceContextStack;->peek()Lat/stefl/commons/xml/namespace/NamespaceContextMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Lat/stefl/commons/xml/namespace/NamespaceContextMap;->getPrefixes(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p1

    return-object p1
.end method

.method public pop()V
    .locals 2

    .line 54
    iget-object v0, p0, Lat/stefl/commons/xml/namespace/NamespaceContextStack;->contextStack:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 57
    iget-object v0, p0, Lat/stefl/commons/xml/namespace/NamespaceContextStack;->contextStack:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    return-void

    .line 54
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "removing root is illegal"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public push()V
    .locals 3

    .line 50
    iget-object v0, p0, Lat/stefl/commons/xml/namespace/NamespaceContextStack;->contextStack:Ljava/util/LinkedList;

    new-instance v1, Lat/stefl/commons/xml/namespace/NamespaceContextMap;

    invoke-direct {p0}, Lat/stefl/commons/xml/namespace/NamespaceContextStack;->peek()Lat/stefl/commons/xml/namespace/NamespaceContextMap;

    move-result-object v2

    invoke-direct {v1, v2}, Lat/stefl/commons/xml/namespace/NamespaceContextMap;-><init>(Lat/stefl/commons/xml/namespace/NamespaceContextMap;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    return-void
.end method

.method public putNamespace(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 38
    invoke-direct {p0}, Lat/stefl/commons/xml/namespace/NamespaceContextStack;->peek()Lat/stefl/commons/xml/namespace/NamespaceContextMap;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lat/stefl/commons/xml/namespace/NamespaceContextMap;->putNamespace(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public removeNamespaceURI(Ljava/lang/String;)V
    .locals 1

    .line 42
    invoke-direct {p0}, Lat/stefl/commons/xml/namespace/NamespaceContextStack;->peek()Lat/stefl/commons/xml/namespace/NamespaceContextMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Lat/stefl/commons/xml/namespace/NamespaceContextMap;->removeNamespaceURI(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefix(Ljava/lang/String;)V
    .locals 1

    .line 46
    invoke-direct {p0}, Lat/stefl/commons/xml/namespace/NamespaceContextStack;->peek()Lat/stefl/commons/xml/namespace/NamespaceContextMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Lat/stefl/commons/xml/namespace/NamespaceContextMap;->removePrefix(Ljava/lang/String;)V

    return-void
.end method
