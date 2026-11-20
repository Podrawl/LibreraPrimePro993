.class Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;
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
    name = "MultisetIterator"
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

.field private count:I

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

    .line 12
    iput-object p1, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->this$0:Lat/stefl/commons/util/collection/MultisetWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    invoke-static {p1}, Lat/stefl/commons/util/collection/MultisetWrapper;->-$$Nest$fgetmap(Lat/stefl/commons/util/collection/MultisetWrapper;)Ljava/util/Map;

    move-result-object p1

    .line 15
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->iterator:Ljava/util/Iterator;

    return-void
.end method

.method synthetic constructor <init>(Lat/stefl/commons/util/collection/MultisetWrapper;Lat/stefl/commons/util/collection/MultisetWrapper-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;-><init>(Lat/stefl/commons/util/collection/MultisetWrapper;)V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 22
    iget v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->count:I

    if-gtz v0, :cond_1

    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 27
    iget v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->count:I

    if-gtz v0, :cond_1

    .line 28
    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    iput-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->entry:Ljava/util/Map$Entry;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->canRemove:Z

    const/4 v0, 0x0

    return-object v0

    .line 34
    :cond_0
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/util/primitive/IntegerReference;

    iget v0, v0, Lat/stefl/commons/util/primitive/IntegerReference;->value:I

    iput v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->count:I

    .line 37
    :cond_1
    iget v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->count:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->count:I

    .line 38
    iput-boolean v1, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->canRemove:Z

    .line 39
    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->entry:Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 3

    .line 44
    iget-boolean v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->canRemove:Z

    if-eqz v0, :cond_1

    .line 46
    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->entry:Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/util/primitive/IntegerReference;

    .line 47
    iget v1, v0, Lat/stefl/commons/util/primitive/IntegerReference;->value:I

    const/4 v2, 0x1

    if-gt v1, v2, :cond_0

    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 48
    :cond_0
    iget v1, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->count:I

    sub-int/2addr v1, v2

    iput v1, v0, Lat/stefl/commons/util/primitive/IntegerReference;->value:I

    .line 49
    :goto_0
    iget-object v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->this$0:Lat/stefl/commons/util/collection/MultisetWrapper;

    invoke-static {v0}, Lat/stefl/commons/util/collection/MultisetWrapper;->-$$Nest$fgetsize(Lat/stefl/commons/util/collection/MultisetWrapper;)I

    move-result v1

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Lat/stefl/commons/util/collection/MultisetWrapper;->-$$Nest$fputsize(Lat/stefl/commons/util/collection/MultisetWrapper;I)V

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lat/stefl/commons/util/collection/MultisetWrapper$MultisetIterator;->canRemove:Z

    return-void

    .line 44
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method
