.class public Lat/stefl/commons/io/XOROutputStream;
.super Lat/stefl/commons/io/BytewiseFilterOutputStream;
.source "XOROutputStream.java"


# instance fields
.field private index:I

.field private key:[B


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;[B)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lat/stefl/commons/io/BytewiseFilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 15
    iput-object p2, p0, Lat/stefl/commons/io/XOROutputStream;->key:[B

    return-void
.end method


# virtual methods
.method public getKey()[B
    .locals 1

    .line 19
    iget-object v0, p0, Lat/stefl/commons/io/XOROutputStream;->key:[B

    return-object v0
.end method

.method public setKey([B)V
    .locals 0

    .line 23
    iput-object p1, p0, Lat/stefl/commons/io/XOROutputStream;->key:[B

    return-void
.end method

.method public write(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lat/stefl/commons/io/XOROutputStream;->out:Ljava/io/OutputStream;

    iget-object v1, p0, Lat/stefl/commons/io/XOROutputStream;->key:[B

    iget v2, p0, Lat/stefl/commons/io/XOROutputStream;->index:I

    aget-byte v1, v1, v2

    xor-int/2addr p1, v1

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 30
    iget p1, p0, Lat/stefl/commons/io/XOROutputStream;->index:I

    add-int/lit8 p1, p1, 0x1

    iget-object v0, p0, Lat/stefl/commons/io/XOROutputStream;->key:[B

    array-length v0, v0

    rem-int/2addr p1, v0

    iput p1, p0, Lat/stefl/commons/io/XOROutputStream;->index:I

    return-void
.end method
