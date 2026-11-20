.class public abstract Lat/stefl/commons/io/BlockFilterReader;
.super Lat/stefl/commons/io/DelegationReader;
.source "BlockFilterReader.java"


# instance fields
.field private final singleByte:[C


# direct methods
.method public constructor <init>(Ljava/io/Reader;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lat/stefl/commons/io/DelegationReader;-><init>(Ljava/io/Reader;)V

    const/4 p1, 0x1

    .line 8
    new-array p1, p1, [C

    iput-object p1, p0, Lat/stefl/commons/io/BlockFilterReader;->singleByte:[C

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

    .line 16
    iget-object v0, p0, Lat/stefl/commons/io/BlockFilterReader;->singleByte:[C

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lat/stefl/commons/io/BlockFilterReader;->read([CII)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/BlockFilterReader;->singleByte:[C

    aget-char v0, v0, v2

    return v0
.end method

.method public read([C)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 21
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/io/BlockFilterReader;->read([CII)I

    move-result p1

    return p1
.end method

.method public abstract read([CII)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
