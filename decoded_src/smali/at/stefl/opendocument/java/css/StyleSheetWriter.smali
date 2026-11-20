.class public Lat/stefl/opendocument/java/css/StyleSheetWriter;
.super Ljava/lang/Object;
.source "StyleSheetWriter.java"


# instance fields
.field private isDefinitionStarted:Z

.field private final out:Ljava/io/Writer;


# direct methods
.method public constructor <init>(Ljava/io/Writer;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lat/stefl/opendocument/java/css/StyleSheetWriter;->out:Ljava/io/Writer;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleSheetWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    return-void
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleSheetWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method public isDefinitionStarted()Z
    .locals 1

    .line 18
    iget-boolean v0, p0, Lat/stefl/opendocument/java/css/StyleSheetWriter;->isDefinitionStarted:Z

    return v0
.end method

.method public writeDefinition(Lat/stefl/opendocument/java/css/StyleDefinition;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    invoke-virtual {p1}, Lat/stefl/opendocument/java/css/StyleDefinition;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/opendocument/java/css/StyleProperty;

    .line 54
    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/css/StyleSheetWriter;->writeProperty(Lat/stefl/opendocument/java/css/StyleProperty;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeEndDefinition()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    iget-boolean v0, p0, Lat/stefl/opendocument/java/css/StyleSheetWriter;->isDefinitionStarted:Z

    if-eqz v0, :cond_0

    .line 33
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleSheetWriter;->out:Ljava/io/Writer;

    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 35
    iput-boolean v0, p0, Lat/stefl/opendocument/java/css/StyleSheetWriter;->isDefinitionStarted:Z

    return-void

    .line 31
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public writeProperty(Lat/stefl/opendocument/java/css/StyleProperty;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    iget-boolean v0, p0, Lat/stefl/opendocument/java/css/StyleSheetWriter;->isDefinitionStarted:Z

    if-eqz v0, :cond_0

    .line 40
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 42
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleSheetWriter;->out:Ljava/io/Writer;

    invoke-virtual {p1}, Lat/stefl/opendocument/java/css/StyleProperty;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 43
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleSheetWriter;->out:Ljava/io/Writer;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 44
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleSheetWriter;->out:Ljava/io/Writer;

    invoke-virtual {p1}, Lat/stefl/opendocument/java/css/StyleProperty;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 45
    iget-object p1, p0, Lat/stefl/opendocument/java/css/StyleSheetWriter;->out:Ljava/io/Writer;

    const-string v0, ";"

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 39
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method public writeProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    new-instance v0, Lat/stefl/opendocument/java/css/StyleProperty;

    invoke-direct {v0, p1, p2}, Lat/stefl/opendocument/java/css/StyleProperty;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/css/StyleSheetWriter;->writeProperty(Lat/stefl/opendocument/java/css/StyleProperty;)V

    return-void
.end method

.method public writeSheet(Lat/stefl/opendocument/java/css/StyleSheet;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    invoke-virtual {p1}, Lat/stefl/opendocument/java/css/StyleSheet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 60
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Lat/stefl/opendocument/java/css/StyleSheetWriter;->writeStartDefinition(Ljava/lang/String;)V

    .line 61
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/opendocument/java/css/StyleDefinition;

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/css/StyleSheetWriter;->writeDefinition(Lat/stefl/opendocument/java/css/StyleDefinition;)V

    .line 62
    invoke-virtual {p0}, Lat/stefl/opendocument/java/css/StyleSheetWriter;->writeEndDefinition()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeStartDefinition(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    iget-boolean v0, p0, Lat/stefl/opendocument/java/css/StyleSheetWriter;->isDefinitionStarted:Z

    if-nez v0, :cond_0

    .line 24
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleSheetWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 25
    iget-object p1, p0, Lat/stefl/opendocument/java/css/StyleSheetWriter;->out:Ljava/io/Writer;

    const-string/jumbo v0, "{"

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 27
    iput-boolean p1, p0, Lat/stefl/opendocument/java/css/StyleSheetWriter;->isDefinitionStarted:Z

    return-void

    .line 22
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method
