.class public Lat/stefl/opendocument/java/css/StyleDefinition;
.super Ljava/lang/Object;
.source "StyleDefinition.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lat/stefl/opendocument/java/css/StyleDefinition$PropertySet;,
        Lat/stefl/opendocument/java/css/StyleDefinition$DefinitionIterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lat/stefl/opendocument/java/css/StyleProperty;",
        ">;"
    }
.end annotation


# instance fields
.field private final propertyMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private propertySet:Lat/stefl/opendocument/java/css/StyleDefinition$PropertySet;


# direct methods
.method static bridge synthetic -$$Nest$fgetpropertyMap(Lat/stefl/opendocument/java/css/StyleDefinition;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lat/stefl/opendocument/java/css/StyleDefinition;->propertyMap:Ljava/util/Map;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lat/stefl/opendocument/java/css/StyleDefinition;->propertyMap:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public addProperty(Lat/stefl/opendocument/java/css/StyleProperty;)V
    .locals 2

    .line 108
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleDefinition;->propertyMap:Ljava/util/Map;

    invoke-virtual {p1}, Lat/stefl/opendocument/java/css/StyleProperty;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lat/stefl/opendocument/java/css/StyleProperty;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public addProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 101
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 102
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 104
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleDefinition;->propertyMap:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public clear()V
    .locals 1

    .line 121
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleDefinition;->propertyMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public getPropertySet()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lat/stefl/opendocument/java/css/StyleProperty;",
            ">;"
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleDefinition;->propertySet:Lat/stefl/opendocument/java/css/StyleDefinition$PropertySet;

    if-nez v0, :cond_0

    new-instance v0, Lat/stefl/opendocument/java/css/StyleDefinition$PropertySet;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lat/stefl/opendocument/java/css/StyleDefinition$PropertySet;-><init>(Lat/stefl/opendocument/java/css/StyleDefinition;Lat/stefl/opendocument/java/css/StyleDefinition-IA;)V

    iput-object v0, p0, Lat/stefl/opendocument/java/css/StyleDefinition;->propertySet:Lat/stefl/opendocument/java/css/StyleDefinition$PropertySet;

    :cond_0
    return-object v0
.end method

.method public getValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleDefinition;->propertyMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lat/stefl/opendocument/java/css/StyleProperty;",
            ">;"
        }
    .end annotation

    .line 117
    new-instance v0, Lat/stefl/opendocument/java/css/StyleDefinition$DefinitionIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lat/stefl/opendocument/java/css/StyleDefinition$DefinitionIterator;-><init>(Lat/stefl/opendocument/java/css/StyleDefinition;Lat/stefl/opendocument/java/css/StyleDefinition-IA;)V

    return-object v0
.end method

.method public removeProperty(Ljava/lang/String;)V
    .locals 1

    .line 112
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleDefinition;->propertyMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public size()I
    .locals 1

    .line 88
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleDefinition;->propertyMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 72
    const-string/jumbo v1, "{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    iget-object v1, p0, Lat/stefl/opendocument/java/css/StyleDefinition;->propertyMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 75
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    const-string v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    const-string v2, ";"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 81
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 82
    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
