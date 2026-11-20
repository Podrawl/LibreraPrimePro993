.class Lat/stefl/opendocument/java/css/StyleDefinition$DefinitionIterator;
.super Ljava/lang/Object;
.source "StyleDefinition.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/opendocument/java/css/StyleDefinition;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DefinitionIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lat/stefl/opendocument/java/css/StyleProperty;",
        ">;"
    }
.end annotation


# instance fields
.field private final mapIterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lat/stefl/opendocument/java/css/StyleDefinition;


# direct methods
.method private constructor <init>(Lat/stefl/opendocument/java/css/StyleDefinition;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 11
    iput-object p1, p0, Lat/stefl/opendocument/java/css/StyleDefinition$DefinitionIterator;->this$0:Lat/stefl/opendocument/java/css/StyleDefinition;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    invoke-static {p1}, Lat/stefl/opendocument/java/css/StyleDefinition;->-$$Nest$fgetpropertyMap(Lat/stefl/opendocument/java/css/StyleDefinition;)Ljava/util/Map;

    move-result-object p1

    .line 14
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/opendocument/java/css/StyleDefinition$DefinitionIterator;->mapIterator:Ljava/util/Iterator;

    return-void
.end method

.method synthetic constructor <init>(Lat/stefl/opendocument/java/css/StyleDefinition;Lat/stefl/opendocument/java/css/StyleDefinition-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lat/stefl/opendocument/java/css/StyleDefinition$DefinitionIterator;-><init>(Lat/stefl/opendocument/java/css/StyleDefinition;)V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 18
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleDefinition$DefinitionIterator;->mapIterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public next()Lat/stefl/opendocument/java/css/StyleProperty;
    .locals 3

    .line 23
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleDefinition$DefinitionIterator;->mapIterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 25
    :cond_0
    new-instance v1, Lat/stefl/opendocument/java/css/StyleProperty;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Lat/stefl/opendocument/java/css/StyleProperty;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 11
    invoke-virtual {p0}, Lat/stefl/opendocument/java/css/StyleDefinition$DefinitionIterator;->next()Lat/stefl/opendocument/java/css/StyleProperty;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 1

    .line 30
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleDefinition$DefinitionIterator;->mapIterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    return-void
.end method
