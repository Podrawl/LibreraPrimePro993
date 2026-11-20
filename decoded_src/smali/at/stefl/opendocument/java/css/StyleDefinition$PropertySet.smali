.class Lat/stefl/opendocument/java/css/StyleDefinition$PropertySet;
.super Ljava/util/AbstractSet;
.source "StyleDefinition.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/opendocument/java/css/StyleDefinition;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PropertySet"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSet<",
        "Lat/stefl/opendocument/java/css/StyleProperty;",
        ">;"
    }
.end annotation


# instance fields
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

    .line 34
    iput-object p1, p0, Lat/stefl/opendocument/java/css/StyleDefinition$PropertySet;->this$0:Lat/stefl/opendocument/java/css/StyleDefinition;

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lat/stefl/opendocument/java/css/StyleDefinition;Lat/stefl/opendocument/java/css/StyleDefinition-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lat/stefl/opendocument/java/css/StyleDefinition$PropertySet;-><init>(Lat/stefl/opendocument/java/css/StyleDefinition;)V

    return-void
.end method


# virtual methods
.method public add(Lat/stefl/opendocument/java/css/StyleProperty;)Z
    .locals 1

    .line 38
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleDefinition$PropertySet;->this$0:Lat/stefl/opendocument/java/css/StyleDefinition;

    invoke-virtual {v0, p1}, Lat/stefl/opendocument/java/css/StyleDefinition;->addProperty(Lat/stefl/opendocument/java/css/StyleProperty;)V

    const/4 p1, 0x1

    return p1
.end method

.method public bridge synthetic add(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 34
    check-cast p1, Lat/stefl/opendocument/java/css/StyleProperty;

    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/css/StyleDefinition$PropertySet;->add(Lat/stefl/opendocument/java/css/StyleProperty;)Z

    move-result p1

    return p1
.end method

.method public clear()V
    .locals 1

    .line 61
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleDefinition$PropertySet;->this$0:Lat/stefl/opendocument/java/css/StyleDefinition;

    invoke-virtual {v0}, Lat/stefl/opendocument/java/css/StyleDefinition;->clear()V

    return-void
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lat/stefl/opendocument/java/css/StyleProperty;",
            ">;"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleDefinition$PropertySet;->this$0:Lat/stefl/opendocument/java/css/StyleDefinition;

    invoke-virtual {v0}, Lat/stefl/opendocument/java/css/StyleDefinition;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 1

    .line 44
    instance-of v0, p1, Lat/stefl/opendocument/java/css/StyleProperty;

    if-eqz v0, :cond_1

    .line 45
    check-cast p1, Lat/stefl/opendocument/java/css/StyleProperty;

    .line 46
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleDefinition$PropertySet;->this$0:Lat/stefl/opendocument/java/css/StyleDefinition;

    invoke-static {v0}, Lat/stefl/opendocument/java/css/StyleDefinition;->-$$Nest$fgetpropertyMap(Lat/stefl/opendocument/java/css/StyleDefinition;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1}, Lat/stefl/opendocument/java/css/StyleProperty;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1

    .line 44
    :cond_1
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1
.end method

.method public size()I
    .locals 1

    .line 51
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleDefinition$PropertySet;->this$0:Lat/stefl/opendocument/java/css/StyleDefinition;

    invoke-virtual {v0}, Lat/stefl/opendocument/java/css/StyleDefinition;->size()I

    move-result v0

    return v0
.end method
