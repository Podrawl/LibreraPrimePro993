.class public Lat/stefl/opendocument/java/translator/style/DocumentStyle;
.super Ljava/lang/Object;
.source "DocumentStyle.java"


# instance fields
.field private styleInheritance:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private final styleOut:Lat/stefl/opendocument/java/css/StyleSheetWriter;


# direct methods
.method public constructor <init>(Lat/stefl/opendocument/java/css/StyleSheetWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->styleInheritance:Ljava/util/Map;

    .line 39
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    iput-object p1, p0, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->styleOut:Lat/stefl/opendocument/java/css/StyleSheetWriter;

    return-void
.end method

.method private static escapeStyleName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 32
    const-string v0, "\\."

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected static loadStyleSheet(Ljava/lang/String;Ljava/lang/Class;)Lat/stefl/opendocument/java/css/StyleSheet;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;)",
            "Lat/stefl/opendocument/java/css/StyleSheet;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    invoke-virtual {p1, p0}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 24
    :try_start_0
    new-instance p1, Lat/stefl/opendocument/java/css/StyleSheetParser;

    invoke-direct {p1}, Lat/stefl/opendocument/java/css/StyleSheetParser;-><init>()V

    .line 25
    invoke-virtual {p1, p0}, Lat/stefl/opendocument/java/css/StyleSheetParser;->parse(Ljava/io/InputStream;)Lat/stefl/opendocument/java/css/StyleSheet;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-object p1

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 28
    throw p1
.end method


# virtual methods
.method public addStyleInheritance(Ljava/lang/String;Ljava/util/Set;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 65
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 67
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 68
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 70
    iget-object v2, p0, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->styleInheritance:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    if-eqz v1, :cond_0

    .line 72
    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 75
    :cond_1
    iget-object p2, p0, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->styleInheritance:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->styleOut:Lat/stefl/opendocument/java/css/StyleSheetWriter;

    invoke-virtual {v0}, Lat/stefl/opendocument/java/css/StyleSheetWriter;->isDefinitionStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->styleOut:Lat/stefl/opendocument/java/css/StyleSheetWriter;

    invoke-virtual {v0}, Lat/stefl/opendocument/java/css/StyleSheetWriter;->writeEndDefinition()V

    :cond_0
    return-void
.end method

.method public getStyleParents(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->styleInheritance:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 46
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getStyleReference(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 50
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->styleInheritance:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 53
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 55
    invoke-static {p1}, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->escapeStyleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/16 v2, 0x20

    .line 57
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 58
    invoke-static {v0}, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->escapeStyleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 61
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public writeClass(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->styleOut:Lat/stefl/opendocument/java/css/StyleSheetWriter;

    invoke-virtual {v0}, Lat/stefl/opendocument/java/css/StyleSheetWriter;->isDefinitionStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->styleOut:Lat/stefl/opendocument/java/css/StyleSheetWriter;

    invoke-virtual {v0}, Lat/stefl/opendocument/java/css/StyleSheetWriter;->writeEndDefinition()V

    .line 80
    :cond_0
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->styleOut:Lat/stefl/opendocument/java/css/StyleSheetWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->escapeStyleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lat/stefl/opendocument/java/css/StyleSheetWriter;->writeStartDefinition(Ljava/lang/String;)V

    return-void
.end method

.method public writeProperty(Lat/stefl/opendocument/java/css/StyleProperty;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->styleOut:Lat/stefl/opendocument/java/css/StyleSheetWriter;

    invoke-virtual {v0, p1}, Lat/stefl/opendocument/java/css/StyleSheetWriter;->writeProperty(Lat/stefl/opendocument/java/css/StyleProperty;)V

    return-void
.end method

.method public writeProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->styleOut:Lat/stefl/opendocument/java/css/StyleSheetWriter;

    invoke-virtual {v0, p1, p2}, Lat/stefl/opendocument/java/css/StyleSheetWriter;->writeProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
