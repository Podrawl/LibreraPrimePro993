.class Lat/stefl/commons/util/collection/SingleLinkedNode$EntryIterator;
.super Ljava/lang/Object;
.source "SingleLinkedNode.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/commons/util/collection/SingleLinkedNode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EntryIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/collection/SingleLinkedNode<",
            "TE;>;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lat/stefl/commons/util/collection/SingleLinkedNode;


# direct methods
.method private constructor <init>(Lat/stefl/commons/util/collection/SingleLinkedNode;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 22
    iput-object p1, p0, Lat/stefl/commons/util/collection/SingleLinkedNode$EntryIterator;->this$0:Lat/stefl/commons/util/collection/SingleLinkedNode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lat/stefl/commons/util/collection/SingleLinkedNode$EntryIterator;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    return-void
.end method

.method synthetic constructor <init>(Lat/stefl/commons/util/collection/SingleLinkedNode;Lat/stefl/commons/util/collection/SingleLinkedNode-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lat/stefl/commons/util/collection/SingleLinkedNode$EntryIterator;-><init>(Lat/stefl/commons/util/collection/SingleLinkedNode;)V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 28
    iget-object v0, p0, Lat/stefl/commons/util/collection/SingleLinkedNode$EntryIterator;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lat/stefl/commons/util/collection/SingleLinkedNode$EntryIterator;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 35
    :cond_0
    invoke-static {v0}, Lat/stefl/commons/util/collection/SingleLinkedNode;->-$$Nest$fgetentry(Lat/stefl/commons/util/collection/SingleLinkedNode;)Ljava/lang/Object;

    move-result-object v0

    .line 36
    iget-object v1, p0, Lat/stefl/commons/util/collection/SingleLinkedNode$EntryIterator;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    invoke-static {v1}, Lat/stefl/commons/util/collection/SingleLinkedNode;->-$$Nest$fgetnext(Lat/stefl/commons/util/collection/SingleLinkedNode;)Lat/stefl/commons/util/collection/SingleLinkedNode;

    move-result-object v1

    iput-object v1, p0, Lat/stefl/commons/util/collection/SingleLinkedNode$EntryIterator;->currentNode:Lat/stefl/commons/util/collection/SingleLinkedNode;

    return-object v0
.end method

.method public remove()V
    .locals 1

    .line 43
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
