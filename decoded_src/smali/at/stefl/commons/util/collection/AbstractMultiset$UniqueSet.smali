.class Lat/stefl/commons/util/collection/AbstractMultiset$UniqueSet;
.super Ljava/util/AbstractSet;
.source "AbstractMultiset.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/commons/util/collection/AbstractMultiset;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UniqueSet"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSet<",
        "TE;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lat/stefl/commons/util/collection/AbstractMultiset;


# direct methods
.method private constructor <init>(Lat/stefl/commons/util/collection/AbstractMultiset;)V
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
    iput-object p1, p0, Lat/stefl/commons/util/collection/AbstractMultiset$UniqueSet;->this$0:Lat/stefl/commons/util/collection/AbstractMultiset;

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lat/stefl/commons/util/collection/AbstractMultiset;Lat/stefl/commons/util/collection/AbstractMultiset-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lat/stefl/commons/util/collection/AbstractMultiset$UniqueSet;-><init>(Lat/stefl/commons/util/collection/AbstractMultiset;)V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 35
    iget-object v0, p0, Lat/stefl/commons/util/collection/AbstractMultiset$UniqueSet;->this$0:Lat/stefl/commons/util/collection/AbstractMultiset;

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/AbstractMultiset;->clear()V

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 1

    .line 25
    iget-object v0, p0, Lat/stefl/commons/util/collection/AbstractMultiset$UniqueSet;->this$0:Lat/stefl/commons/util/collection/AbstractMultiset;

    invoke-virtual {v0, p1}, Lat/stefl/commons/util/collection/AbstractMultiset;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    .line 15
    iget-object v0, p0, Lat/stefl/commons/util/collection/AbstractMultiset$UniqueSet;->this$0:Lat/stefl/commons/util/collection/AbstractMultiset;

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/AbstractMultiset;->uniqueIterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 1

    .line 30
    iget-object v0, p0, Lat/stefl/commons/util/collection/AbstractMultiset$UniqueSet;->this$0:Lat/stefl/commons/util/collection/AbstractMultiset;

    invoke-virtual {v0, p1}, Lat/stefl/commons/util/collection/AbstractMultiset;->remove(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public size()I
    .locals 1

    .line 20
    iget-object v0, p0, Lat/stefl/commons/util/collection/AbstractMultiset$UniqueSet;->this$0:Lat/stefl/commons/util/collection/AbstractMultiset;

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/AbstractMultiset;->uniqueCount()I

    move-result v0

    return v0
.end method
