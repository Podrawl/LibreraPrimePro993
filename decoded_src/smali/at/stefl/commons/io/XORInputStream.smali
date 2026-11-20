.class public Lat/stefl/commons/io/XORInputStream;
.super Lat/stefl/commons/io/BytewiseFilterInputStream;
.source "XORInputStream.java"


# instance fields
.field private index:I

.field private key:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;[B)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lat/stefl/commons/io/BytewiseFilterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 15
    iput-object p2, p0, Lat/stefl/commons/io/XORInputStream;->key:[B

    return-void
.end method


# virtual methods
.method public getKey()[B
    .locals 1

    .line 19
    iget-object v0, p0, Lat/stefl/commons/io/XORInputStream;->key:[B

    return-object v0
.end method

.method public read()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lat/stefl/commons/io/XORInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return v1

    .line 31
    :cond_0
    iget-object v1, p0, Lat/stefl/commons/io/XORInputStream;->key:[B

    iget v2, p0, Lat/stefl/commons/io/XORInputStream;->index:I

    aget-byte v3, v1, v2

    xor-int/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    .line 32
    array-length v1, v1

    rem-int/2addr v2, v1

    iput v2, p0, Lat/stefl/commons/io/XORInputStream;->index:I

    return v0
.end method

.method public setKey([B)V
    .locals 0

    .line 23
    iput-object p1, p0, Lat/stefl/commons/io/XORInputStream;->key:[B

    return-void
.end method
