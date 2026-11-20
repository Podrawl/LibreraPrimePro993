.class public Lat/stefl/commons/io/LimitedOutputStream;
.super Lat/stefl/commons/io/DelegationOutputStream;
.source "LimitedOutputStream.java"


# instance fields
.field private left:J


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;J)V
    .locals 2

    .line 13
    invoke-direct {p0, p1}, Lat/stefl/commons/io/DelegationOutputStream;-><init>(Ljava/io/OutputStream;)V

    const-wide/16 v0, 0x0

    cmp-long p1, p2, v0

    if-ltz p1, :cond_0

    .line 17
    iput-wide p2, p0, Lat/stefl/commons/io/LimitedOutputStream;->left:J

    return-void

    .line 16
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "limit < 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private checkWrite(I)V
    .locals 4

    .line 25
    iget-wide v0, p0, Lat/stefl/commons/io/LimitedOutputStream;->left:J

    int-to-long v2, p1

    cmp-long p1, v0, v2

    if-ltz p1, :cond_0

    return-void

    .line 26
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "limit exceeded"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public left()J
    .locals 2

    .line 21
    iget-wide v0, p0, Lat/stefl/commons/io/LimitedOutputStream;->left:J

    return-wide v0
.end method

.method public write(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 31
    invoke-direct {p0, v0}, Lat/stefl/commons/io/LimitedOutputStream;->checkWrite(I)V

    .line 32
    iget-object v0, p0, Lat/stefl/commons/io/LimitedOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 33
    iget-wide v0, p0, Lat/stefl/commons/io/LimitedOutputStream;->left:J

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lat/stefl/commons/io/LimitedOutputStream;->left:J

    return-void
.end method

.method public write([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 38
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/io/LimitedOutputStream;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    array-length v0, p1

    invoke-static {v0, p2, p3}, Lat/stefl/commons/util/array/ArrayUtil;->validateArguments(III)Z

    .line 43
    invoke-direct {p0, p3}, Lat/stefl/commons/io/LimitedOutputStream;->checkWrite(I)V

    .line 44
    iget-object v0, p0, Lat/stefl/commons/io/LimitedOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 45
    iget-wide p1, p0, Lat/stefl/commons/io/LimitedOutputStream;->left:J

    int-to-long v0, p3

    sub-long/2addr p1, v0

    iput-wide p1, p0, Lat/stefl/commons/io/LimitedOutputStream;->left:J

    return-void
.end method
