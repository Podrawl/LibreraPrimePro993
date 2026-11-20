.class public abstract Lat/stefl/commons/lwxml/visitor/AbstractLWXMLVisitor;
.super Ljava/lang/Object;
.source "AbstractLWXMLVisitor.java"

# interfaces
.implements Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;


# instance fields
.field private currentHost:Lat/stefl/commons/lwxml/visitor/LWXMLHost;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized getCurrentHost()Lat/stefl/commons/lwxml/visitor/LWXMLHost;
    .locals 1

    monitor-enter p0

    .line 8
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/visitor/AbstractLWXMLVisitor;->currentHost:Lat/stefl/commons/lwxml/visitor/LWXMLHost;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized stopVisiting()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 47
    :try_start_0
    iput-object v0, p0, Lat/stefl/commons/lwxml/visitor/AbstractLWXMLVisitor;->currentHost:Lat/stefl/commons/lwxml/visitor/LWXMLHost;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 48
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public visitAttribute(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public visitCDATA(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public visitCharacters(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public visitComment(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public visitEnd()V
    .locals 0

    .line 19
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/visitor/AbstractLWXMLVisitor;->stopVisiting()V

    return-void
.end method

.method public visitEndAttributeList()V
    .locals 0

    return-void
.end method

.method public visitEndElement(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public declared-synchronized visitHost(Lat/stefl/commons/lwxml/visitor/LWXMLHost;)V
    .locals 1

    monitor-enter p0

    .line 13
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/visitor/AbstractLWXMLVisitor;->currentHost:Lat/stefl/commons/lwxml/visitor/LWXMLHost;

    if-ne p1, v0, :cond_0

    .line 14
    iput-object p1, p0, Lat/stefl/commons/lwxml/visitor/AbstractLWXMLVisitor;->currentHost:Lat/stefl/commons/lwxml/visitor/LWXMLHost;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 15
    monitor-exit p0

    return-void

    .line 13
    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public visitProcessingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public visitStartElement(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
