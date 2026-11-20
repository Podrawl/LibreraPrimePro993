.class public Lat/stefl/commons/io/JoinReader;
.super Ljava/io/Reader;
.source "JoinReader.java"


# instance fields
.field private index:I

.field private ins:[Ljava/io/Reader;


# direct methods
.method public varargs constructor <init>([Ljava/io/Reader;)V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    .line 15
    array-length v0, p1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/io/Reader;

    iput-object p1, p0, Lat/stefl/commons/io/JoinReader;->ins:[Ljava/io/Reader;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 123
    :goto_0
    iget v1, p0, Lat/stefl/commons/io/JoinReader;->index:I

    iget-object v2, p0, Lat/stefl/commons/io/JoinReader;->ins:[Ljava/io/Reader;

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 125
    :try_start_0
    aget-object v1, v2, v1

    invoke-virtual {v1}, Ljava/io/Reader;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 123
    :goto_1
    iget v1, p0, Lat/stefl/commons/io/JoinReader;->index:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lat/stefl/commons/io/JoinReader;->index:I

    goto :goto_0

    :cond_0
    if-nez v0, :cond_1

    return-void

    .line 132
    :cond_1
    throw v0
.end method

.method public getStreamCount()I
    .locals 1

    .line 23
    iget-object v0, p0, Lat/stefl/commons/io/JoinReader;->ins:[Ljava/io/Reader;

    array-length v0, v0

    return v0
.end method

.method public getStreamIndex()I
    .locals 1

    .line 19
    iget v0, p0, Lat/stefl/commons/io/JoinReader;->index:I

    return v0
.end method

.method public isStreamAvailable()Z
    .locals 2

    .line 27
    iget v0, p0, Lat/stefl/commons/io/JoinReader;->index:I

    iget-object v1, p0, Lat/stefl/commons/io/JoinReader;->ins:[Ljava/io/Reader;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public mark(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public markSupported()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/io/JoinReader;->isStreamAvailable()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 37
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/JoinReader;->ins:[Ljava/io/Reader;

    iget v2, p0, Lat/stefl/commons/io/JoinReader;->index:I

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    if-eq v0, v1, :cond_1

    return v0

    .line 40
    :cond_1
    iget v0, p0, Lat/stefl/commons/io/JoinReader;->index:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lat/stefl/commons/io/JoinReader;->index:I

    goto :goto_0
.end method

.method public read(Ljava/nio/CharBuffer;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/io/JoinReader;->isStreamAvailable()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 79
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/JoinReader;->ins:[Ljava/io/Reader;

    iget v2, p0, Lat/stefl/commons/io/JoinReader;->index:I

    aget-object v0, v0, v2

    invoke-virtual {v0, p1}, Ljava/io/Reader;->read(Ljava/nio/CharBuffer;)I

    move-result v0

    if-eq v0, v1, :cond_1

    return v0

    .line 82
    :cond_1
    iget v0, p0, Lat/stefl/commons/io/JoinReader;->index:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lat/stefl/commons/io/JoinReader;->index:I

    goto :goto_0
.end method

.method public read([C)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/io/JoinReader;->isStreamAvailable()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 51
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/JoinReader;->ins:[Ljava/io/Reader;

    iget v2, p0, Lat/stefl/commons/io/JoinReader;->index:I

    aget-object v0, v0, v2

    invoke-virtual {v0, p1}, Ljava/io/Reader;->read([C)I

    move-result v0

    if-eq v0, v1, :cond_1

    return v0

    .line 54
    :cond_1
    iget v0, p0, Lat/stefl/commons/io/JoinReader;->index:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lat/stefl/commons/io/JoinReader;->index:I

    goto :goto_0
.end method

.method public read([CII)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/io/JoinReader;->isStreamAvailable()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 65
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/JoinReader;->ins:[Ljava/io/Reader;

    iget v2, p0, Lat/stefl/commons/io/JoinReader;->index:I

    aget-object v0, v0, v2

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Reader;->read([CII)I

    move-result v0

    if-eq v0, v1, :cond_1

    return v0

    .line 68
    :cond_1
    iget v0, p0, Lat/stefl/commons/io/JoinReader;->index:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lat/stefl/commons/io/JoinReader;->index:I

    goto :goto_0
.end method

.method public ready()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    invoke-virtual {p0}, Lat/stefl/commons/io/JoinReader;->isStreamAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 100
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/JoinReader;->ins:[Ljava/io/Reader;

    iget v1, p0, Lat/stefl/commons/io/JoinReader;->index:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/io/Reader;->ready()Z

    move-result v0

    return v0
.end method

.method public reset()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public skip(J)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 89
    invoke-virtual {p0}, Lat/stefl/commons/io/JoinReader;->isStreamAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 p1, 0x0

    return-wide p1

    .line 92
    :cond_0
    invoke-static {p0, p1, p2}, Lat/stefl/commons/io/CharStreamUtil;->skipCharwise(Ljava/io/Reader;J)J

    move-result-wide p1

    return-wide p1
.end method
