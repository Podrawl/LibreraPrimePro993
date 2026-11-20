.class public Lat/stefl/commons/io/LimitedWriter;
.super Lat/stefl/commons/io/DelegationWriter;
.source "LimitedWriter.java"


# instance fields
.field private left:J


# direct methods
.method public constructor <init>(Ljava/io/Writer;J)V
    .locals 2

    .line 13
    invoke-direct {p0, p1}, Lat/stefl/commons/io/DelegationWriter;-><init>(Ljava/io/Writer;)V

    const-wide/16 v0, 0x0

    cmp-long p1, p2, v0

    if-ltz p1, :cond_0

    .line 17
    iput-wide p2, p0, Lat/stefl/commons/io/LimitedWriter;->left:J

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
    iget-wide v0, p0, Lat/stefl/commons/io/LimitedWriter;->left:J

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
    iget-wide v0, p0, Lat/stefl/commons/io/LimitedWriter;->left:J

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
    invoke-direct {p0, v0}, Lat/stefl/commons/io/LimitedWriter;->checkWrite(I)V

    .line 32
    iget-object v0, p0, Lat/stefl/commons/io/LimitedWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(I)V

    .line 33
    iget-wide v0, p0, Lat/stefl/commons/io/LimitedWriter;->left:J

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lat/stefl/commons/io/LimitedWriter;->left:J

    return-void
.end method

.method public write(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 51
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/io/LimitedWriter;->write(Ljava/lang/String;II)V

    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {v0, p2, p3}, Lat/stefl/commons/util/array/ArrayUtil;->validateArguments(III)Z

    .line 57
    invoke-direct {p0, p3}, Lat/stefl/commons/io/LimitedWriter;->checkWrite(I)V

    .line 58
    iget-object v0, p0, Lat/stefl/commons/io/LimitedWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->write(Ljava/lang/String;II)V

    .line 59
    iget-wide p1, p0, Lat/stefl/commons/io/LimitedWriter;->left:J

    int-to-long v0, p3

    sub-long/2addr p1, v0

    iput-wide p1, p0, Lat/stefl/commons/io/LimitedWriter;->left:J

    return-void
.end method

.method public write([C)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 38
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/io/LimitedWriter;->write([CII)V

    return-void
.end method

.method public write([CII)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    array-length v0, p1

    invoke-static {v0, p2, p3}, Lat/stefl/commons/util/array/ArrayUtil;->validateArguments(III)Z

    .line 44
    invoke-direct {p0, p3}, Lat/stefl/commons/io/LimitedWriter;->checkWrite(I)V

    .line 45
    iget-object v0, p0, Lat/stefl/commons/io/LimitedWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->write([CII)V

    .line 46
    iget-wide p1, p0, Lat/stefl/commons/io/LimitedWriter;->left:J

    int-to-long v0, p3

    sub-long/2addr p1, v0

    iput-wide p1, p0, Lat/stefl/commons/io/LimitedWriter;->left:J

    return-void
.end method
