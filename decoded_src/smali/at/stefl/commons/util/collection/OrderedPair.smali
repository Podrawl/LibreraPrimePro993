.class public Lat/stefl/commons/util/collection/OrderedPair;
.super Ljava/lang/Object;
.source "OrderedPair.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E1:",
        "Ljava/lang/Object;",
        "E2:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final element1:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TE1;"
        }
    .end annotation
.end field

.field private final element2:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TE2;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE1;TE2;)V"
        }
    .end annotation

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lat/stefl/commons/util/collection/OrderedPair;->element1:Ljava/lang/Object;

    .line 10
    iput-object p2, p0, Lat/stefl/commons/util/collection/OrderedPair;->element2:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 23
    :cond_1
    instance-of v2, p1, Lat/stefl/commons/util/collection/OrderedPair;

    if-nez v2, :cond_2

    return v0

    .line 24
    :cond_2
    check-cast p1, Lat/stefl/commons/util/collection/OrderedPair;

    .line 26
    iget-object v2, p0, Lat/stefl/commons/util/collection/OrderedPair;->element1:Ljava/lang/Object;

    if-nez v2, :cond_3

    iget-object v2, p1, Lat/stefl/commons/util/collection/OrderedPair;->element1:Ljava/lang/Object;

    if-nez v2, :cond_5

    goto :goto_0

    :cond_3
    iget-object v3, p1, Lat/stefl/commons/util/collection/OrderedPair;->element1:Ljava/lang/Object;

    .line 27
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    :goto_0
    iget-object v2, p0, Lat/stefl/commons/util/collection/OrderedPair;->element2:Ljava/lang/Object;

    iget-object p1, p1, Lat/stefl/commons/util/collection/OrderedPair;->element2:Ljava/lang/Object;

    if-nez v2, :cond_4

    if-nez p1, :cond_5

    goto :goto_1

    .line 29
    :cond_4
    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    :goto_1
    return v1

    :cond_5
    return v0
.end method

.method public getElement1()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE1;"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lat/stefl/commons/util/collection/OrderedPair;->element1:Ljava/lang/Object;

    return-object v0
.end method

.method public getElement2()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE2;"
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lat/stefl/commons/util/collection/OrderedPair;->element2:Ljava/lang/Object;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    .line 36
    iget-object v0, p0, Lat/stefl/commons/util/collection/OrderedPair;->element1:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    const/16 v2, 0x1f

    add-int/2addr v0, v2

    mul-int/2addr v0, v2

    .line 37
    iget-object v2, p0, Lat/stefl/commons/util/collection/OrderedPair;->element2:Ljava/lang/Object;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    return v0
.end method

.method public setElement1(Ljava/lang/Object;)Lat/stefl/commons/util/collection/OrderedPair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE1;)",
            "Lat/stefl/commons/util/collection/OrderedPair<",
            "TE1;TE2;>;"
        }
    .end annotation

    .line 51
    new-instance v0, Lat/stefl/commons/util/collection/OrderedPair;

    iget-object v1, p0, Lat/stefl/commons/util/collection/OrderedPair;->element2:Ljava/lang/Object;

    invoke-direct {v0, p1, v1}, Lat/stefl/commons/util/collection/OrderedPair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public setElement2(Ljava/lang/Object;)Lat/stefl/commons/util/collection/OrderedPair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE2;)",
            "Lat/stefl/commons/util/collection/OrderedPair<",
            "TE1;TE2;>;"
        }
    .end annotation

    .line 55
    new-instance v0, Lat/stefl/commons/util/collection/OrderedPair;

    iget-object v1, p0, Lat/stefl/commons/util/collection/OrderedPair;->element1:Ljava/lang/Object;

    invoke-direct {v0, v1, p1}, Lat/stefl/commons/util/collection/OrderedPair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 15
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lat/stefl/commons/util/collection/OrderedPair;->element1:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lat/stefl/commons/util/collection/OrderedPair;->element2:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
