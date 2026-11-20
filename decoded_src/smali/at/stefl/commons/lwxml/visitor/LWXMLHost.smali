.class public abstract Lat/stefl/commons/lwxml/visitor/LWXMLHost;
.super Ljava/lang/Object;
.source "LWXMLHost.java"


# instance fields
.field private hosting:Z

.field private final visitors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->visitors:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public declared-synchronized addVisitor(Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;)V
    .locals 1

    monitor-enter p0

    .line 25
    :try_start_0
    invoke-interface {p1, p0}, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;->visitHost(Lat/stefl/commons/lwxml/visitor/LWXMLHost;)V

    .line 26
    iget-object v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->visitors:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected declared-synchronized fireEvent(Lat/stefl/commons/lwxml/LWXMLEvent;Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 57
    :try_start_0
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasValue()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 58
    :goto_0
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->hasFollowingValue()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p2}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readFollowingValue()Ljava/lang/String;

    move-result-object v1

    .line 60
    :cond_1
    sget-object p2, Lat/stefl/commons/lwxml/visitor/LWXMLHost$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result p1

    aget p1, p2, p1

    packed-switch p1, :pswitch_data_0

    .line 86
    new-instance p1, Ljava/lang/IllegalStateException;

    goto :goto_2

    .line 83
    :pswitch_0
    invoke-virtual {p0, v0}, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->fireVisitCDATA(Ljava/lang/String;)V

    goto :goto_1

    .line 80
    :pswitch_1
    invoke-virtual {p0, v0}, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->fireVisitCharacters(Ljava/lang/String;)V

    goto :goto_1

    .line 77
    :pswitch_2
    invoke-virtual {p0, v0, v1}, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->fireVisitAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 74
    :pswitch_3
    invoke-virtual {p0, v0}, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->fireVisitEndElement(Ljava/lang/String;)V

    goto :goto_1

    .line 71
    :pswitch_4
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->fireVisitEndAttributeList()V

    goto :goto_1

    .line 68
    :pswitch_5
    invoke-virtual {p0, v0}, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->fireVisitStartElement(Ljava/lang/String;)V

    goto :goto_1

    .line 65
    :pswitch_6
    invoke-virtual {p0, v0}, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->fireVisitComment(Ljava/lang/String;)V

    goto :goto_1

    .line 62
    :pswitch_7
    invoke-virtual {p0, v0, v1}, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->fireVisitProcessingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    :goto_1
    monitor-exit p0

    return-void

    .line 86
    :goto_2
    :try_start_1
    const-string p2, "unsupported event"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected declared-synchronized fireVisitAttribute(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 128
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->visitors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;

    .line 129
    invoke-interface {v1, p1, p2}, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;->visitAttribute(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 131
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected declared-synchronized fireVisitCDATA(Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 140
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->visitors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;

    .line 141
    invoke-interface {v1, p1}, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;->visitCDATA(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 143
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected declared-synchronized fireVisitCharacters(Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 134
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->visitors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;

    .line 135
    invoke-interface {v1, p1}, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;->visitCharacters(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 137
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected declared-synchronized fireVisitComment(Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 104
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->visitors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;

    .line 105
    invoke-interface {v1, p1}, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;->visitComment(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 107
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected declared-synchronized fireVisitEnd()V
    .locals 2

    monitor-enter p0

    .line 91
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->visitors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;

    .line 92
    invoke-interface {v1}, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;->visitEnd()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 94
    :cond_0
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

.method protected declared-synchronized fireVisitEndAttributeList()V
    .locals 2

    monitor-enter p0

    .line 116
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->visitors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;

    .line 117
    invoke-interface {v1}, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;->visitEndAttributeList()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 119
    :cond_0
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

.method protected declared-synchronized fireVisitEndElement(Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 122
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->visitors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;

    .line 123
    invoke-interface {v1, p1}, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;->visitEndElement(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 125
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected declared-synchronized fireVisitProcessingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 98
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->visitors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;

    .line 99
    invoke-interface {v1, p1, p2}, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;->visitProcessingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 101
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected declared-synchronized fireVisitStartElement(Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 110
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->visitors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;

    .line 111
    invoke-interface {v1, p1}, Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;->visitStartElement(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 113
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized hasVisitors()Z
    .locals 1

    monitor-enter p0

    .line 21
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->visitors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    xor-int/lit8 v0, v0, 0x1

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized host(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x1

    .line 34
    :try_start_0
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->hosting:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :goto_0
    const/4 v0, 0x0

    .line 37
    :try_start_1
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->hasVisitors()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 38
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v1

    if-nez v1, :cond_0

    .line 41
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->fireVisitEnd()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 48
    :try_start_2
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->hosting:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 42
    monitor-exit p0

    return-void

    .line 45
    :cond_0
    :try_start_3
    invoke-virtual {p0, v1, p1}, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->fireEvent(Lat/stefl/commons/lwxml/LWXMLEvent;Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 48
    :cond_1
    :try_start_4
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->hosting:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 50
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 48
    :try_start_5
    iput-boolean v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->hosting:Z

    .line 49
    throw p1

    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p1
.end method

.method public isHosting()Z
    .locals 1

    .line 17
    iget-boolean v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->hosting:Z

    return v0
.end method

.method public declared-synchronized removeVisitor(Lat/stefl/commons/lwxml/visitor/LWXMLVisitor;)V
    .locals 1

    monitor-enter p0

    .line 30
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/visitor/LWXMLHost;->visitors:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
