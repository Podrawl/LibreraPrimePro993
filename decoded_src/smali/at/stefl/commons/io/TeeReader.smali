.class public Lat/stefl/commons/io/TeeReader;
.super Lat/stefl/commons/io/FilterReader;
.source "TeeReader.java"


# instance fields
.field private final tee:Ljava/io/Writer;


# direct methods
.method public constructor <init>(Ljava/io/Reader;Ljava/io/Writer;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Lat/stefl/commons/io/FilterReader;-><init>(Ljava/io/Reader;)V

    .line 14
    iput-object p2, p0, Lat/stefl/commons/io/TeeReader;->tee:Ljava/io/Writer;

    return-void
.end method


# virtual methods
.method public read()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    iget-object v0, p0, Lat/stefl/commons/io/TeeReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 22
    iget-object v1, p0, Lat/stefl/commons/io/TeeReader;->tee:Ljava/io/Writer;

    invoke-virtual {v1, v0}, Ljava/io/Writer;->write(I)V

    .line 23
    iget-object v1, p0, Lat/stefl/commons/io/TeeReader;->tee:Ljava/io/Writer;

    invoke-virtual {v1}, Ljava/io/Writer;->flush()V

    :cond_0
    return v0
.end method

.method public read([C)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lat/stefl/commons/io/TeeReader;->in:Ljava/io/Reader;

    invoke-virtual {v0, p1}, Ljava/io/Reader;->read([C)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 34
    iget-object v1, p0, Lat/stefl/commons/io/TeeReader;->tee:Ljava/io/Writer;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2, v0}, Ljava/io/Writer;->write([CII)V

    .line 35
    iget-object p1, p0, Lat/stefl/commons/io/TeeReader;->tee:Ljava/io/Writer;

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    :cond_0
    return v0
.end method

.method public read([CII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lat/stefl/commons/io/TeeReader;->in:Ljava/io/Reader;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Reader;->read([CII)I

    move-result p3

    const/4 v0, -0x1

    if-eq p3, v0, :cond_0

    .line 46
    iget-object v0, p0, Lat/stefl/commons/io/TeeReader;->tee:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->write([CII)V

    .line 47
    iget-object p1, p0, Lat/stefl/commons/io/TeeReader;->tee:Ljava/io/Writer;

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    :cond_0
    return p3
.end method
