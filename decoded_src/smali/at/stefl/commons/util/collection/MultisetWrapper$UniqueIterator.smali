.class Lat/stefl/commons/util/collection/MultisetWrapper$UniqueIterator;
.super Ljava/lang/Object;
.source "MultisetWrapper.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/commons/util/collection/MultisetWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UniqueIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private canRemove:Z

.field private entry:Ljava/util/Map$Entry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map$Entry<",
            "TE;",
            "Lat/stefl/commons/util/primitive/IntegerReference;",
            ">;"
        }
    .end annotation
.end field

.field private final iterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "TE;",
            "Lat/stefl/commons/util/primitive/IntegerReference;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lat/stefl/commons/util/collection/MultisetWrapper;


# direct methods
.method private constructor <init>(Lat/stefl/commons/util/collection/MultisetWrapper;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 55
    iput-object p1, p0, Lat/stefl/commons/util/collection/MultisetWrapper$UniqueIterator;->this$0:Lat/stefl/commons/util/collection/MultisetWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    invoke-static {p1}, Lat/stefl/commons/util/collection/MultisetWrapper;->-$$Nest$fgetmap(Lat/stefl/commons/util/collection/MultisetWrapper;)Ljava/util/Map;

    move-result-object p1

    .line 58
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/commons/util/collection/MultisetWrapper$UniqueIterator;->iterator:Ljava/util/Iterator;

    return-void
.end method

.method synthetic constructor <init>(Lat/stefl/commons/util/collection/MultisetWrapper;Lat/stefl/commons/util/collection/MultisetWrapper-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lat/stefl/commons/util/collection/MultisetWrapper$UniqueIterator;-><init>(Lat/stefl/commons/util/collection/MultisetWrapper;)V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 64
    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$UniqueIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$UniqueIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    iput-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$UniqueIterator;->entry:Ljava/util/Map$Entry;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 70
    :goto_0
    iput-boolean v1, p0, Lat/stefl/commons/util/collection/MultisetWrapper$UniqueIterator;->canRemove:Z

    if-nez v1, :cond_1

    const/4 v0, 0x0

    return-object v0

    .line 72
    :cond_1
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 3

    .line 77
    iget-boolean v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$UniqueIterator;->canRemove:Z

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$UniqueIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 80
    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$UniqueIterator;->this$0:Lat/stefl/commons/util/collection/MultisetWrapper;

    invoke-static {v0}, Lat/stefl/commons/util/collection/MultisetWrapper;->-$$Nest$fgetsize(Lat/stefl/commons/util/collection/MultisetWrapper;)I

    move-result v1

    iget-object v2, p0, Lat/stefl/commons/util/collection/MultisetWrapper$UniqueIterator;->entry:Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lat/stefl/commons/util/primitive/IntegerReference;

    iget v2, v2, Lat/stefl/commons/util/primitive/IntegerReference;->value:I

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Lat/stefl/commons/util/collection/MultisetWrapper;->-$$Nest$fputsize(Lat/stefl/commons/util/collection/MultisetWrapper;I)V

    const/4 v0, 0x0

    .line 82
    iput-boolean v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$UniqueIterator;->canRemove:Z

    return-void

    .line 77
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method
