.class public Lat/stefl/commons/io/FullyReader;
.super Lat/stefl/commons/io/DelegationReader;
.source "FullyReader.java"


# direct methods
.method public constructor <init>(Ljava/io/Reader;)V
    .locals 0

    .line 10
    invoke-direct {p0, p1}, Lat/stefl/commons/io/DelegationReader;-><init>(Ljava/io/Reader;)V

    return-void
.end method


# virtual methods
.method public read()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 15
    iget-object v0, p0, Lat/stefl/commons/io/FullyReader;->in:Ljava/io/Reader;

    invoke-static {v0}, Lat/stefl/commons/io/CharStreamUtil;->readFully(Ljava/io/Reader;)C

    move-result v0

    return v0
.end method

.method public read(Ljava/nio/CharBuffer;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    iget-object v0, p0, Lat/stefl/commons/io/FullyReader;->in:Ljava/io/Reader;

    invoke-static {v0, p1}, Lat/stefl/commons/io/CharStreamUtil;->readFully(Ljava/io/Reader;Ljava/nio/CharBuffer;)I

    move-result p1

    return p1
.end method

.method public read([C)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lat/stefl/commons/io/FullyReader;->in:Ljava/io/Reader;

    invoke-static {v0, p1}, Lat/stefl/commons/io/CharStreamUtil;->readFully(Ljava/io/Reader;[C)I

    move-result p1

    return p1
.end method

.method public read([CII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 25
    iget-object v0, p0, Lat/stefl/commons/io/FullyReader;->in:Ljava/io/Reader;

    invoke-static {v0, p1, p2, p3}, Lat/stefl/commons/io/CharStreamUtil;->readFully(Ljava/io/Reader;[CII)I

    move-result p1

    return p1
.end method
