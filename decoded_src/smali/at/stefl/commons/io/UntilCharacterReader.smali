.class public Lat/stefl/commons/io/UntilCharacterReader;
.super Lat/stefl/commons/io/CharwiseFilterReader;
.source "UntilCharacterReader.java"

# interfaces
.implements Lat/stefl/commons/util/StateMachine;


# instance fields
.field private characterSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Character;",
            ">;"
        }
    .end annotation
.end field

.field private found:Z


# direct methods
.method public constructor <init>(Ljava/io/Reader;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/Reader;",
            "Ljava/util/Set<",
            "Ljava/lang/Character;",
            ">;)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0, p1}, Lat/stefl/commons/io/CharwiseFilterReader;-><init>(Ljava/io/Reader;)V

    .line 28
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lat/stefl/commons/io/UntilCharacterReader;->characterSet:Ljava/util/Set;

    return-void
.end method

.method public varargs constructor <init>(Ljava/io/Reader;[C)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Lat/stefl/commons/io/CharwiseFilterReader;-><init>(Ljava/io/Reader;)V

    .line 22
    invoke-static {p2}, Lat/stefl/commons/util/array/ArrayUtil;->toHashSet([C)Ljava/util/HashSet;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/commons/io/UntilCharacterReader;->characterSet:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public read()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    iget-boolean v0, p0, Lat/stefl/commons/io/UntilCharacterReader;->found:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    .line 35
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/UntilCharacterReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    if-eq v0, v1, :cond_2

    .line 37
    iget-object v2, p0, Lat/stefl/commons/io/UntilCharacterReader;->characterSet:Ljava/util/Set;

    int-to-char v3, v0

    invoke-static {v3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 38
    iput-boolean v0, p0, Lat/stefl/commons/io/UntilCharacterReader;->found:Z

    return v1
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 47
    iput-boolean v0, p0, Lat/stefl/commons/io/UntilCharacterReader;->found:Z

    return-void
.end method
