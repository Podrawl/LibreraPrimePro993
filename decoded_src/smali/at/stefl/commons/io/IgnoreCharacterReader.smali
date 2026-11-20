.class public Lat/stefl/commons/io/IgnoreCharacterReader;
.super Lat/stefl/commons/io/CharwiseFilterReader;
.source "IgnoreCharacterReader.java"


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


# direct methods
.method public constructor <init>(Ljava/io/Reader;C)V
    .locals 1

    .line 14
    invoke-direct {p0, p1}, Lat/stefl/commons/io/CharwiseFilterReader;-><init>(Ljava/io/Reader;)V

    .line 16
    new-instance p1, Ljava/util/HashSet;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/HashSet;-><init>(I)V

    iput-object p1, p0, Lat/stefl/commons/io/IgnoreCharacterReader;->characterSet:Ljava/util/Set;

    .line 17
    invoke-static {p2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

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

    .line 21
    invoke-direct {p0, p1}, Lat/stefl/commons/io/CharwiseFilterReader;-><init>(Ljava/io/Reader;)V

    .line 23
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lat/stefl/commons/io/IgnoreCharacterReader;->characterSet:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/IgnoreCharacterReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    return v1

    .line 33
    :cond_1
    iget-object v1, p0, Lat/stefl/commons/io/IgnoreCharacterReader;->characterSet:Ljava/util/Set;

    int-to-char v2, v0

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return v0
.end method
