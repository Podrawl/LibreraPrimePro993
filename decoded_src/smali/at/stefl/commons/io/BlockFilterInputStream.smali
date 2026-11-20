.class public abstract Lat/stefl/commons/io/BlockFilterInputStream;
.super Lat/stefl/commons/io/DelegationInputStream;
.source "BlockFilterInputStream.java"


# instance fields
.field private final singleByte:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lat/stefl/commons/io/DelegationInputStream;-><init>(Ljava/io/InputStream;)V

    const/4 p1, 0x1

    .line 8
    new-array p1, p1, [B

    iput-object p1, p0, Lat/stefl/commons/io/BlockFilterInputStream;->singleByte:[B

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

    .line 16
    iget-object v0, p0, Lat/stefl/commons/io/BlockFilterInputStream;->in:Ljava/io/InputStream;

    iget-object v1, p0, Lat/stefl/commons/io/BlockFilterInputStream;->singleByte:[B

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v0, v1, v3, v2}, Lat/stefl/commons/io/ByteStreamUtil;->readTireless(Ljava/io/InputStream;[BII)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return v1

    .line 17
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/BlockFilterInputStream;->singleByte:[B

    aget-byte v0, v0, v3

    return v0
.end method

.method public read([B)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 22
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/io/BlockFilterInputStream;->read([BII)I

    move-result p1

    return p1
.end method

.method public abstract read([BII)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
