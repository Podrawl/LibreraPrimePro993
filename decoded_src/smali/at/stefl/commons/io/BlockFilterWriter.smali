.class public abstract Lat/stefl/commons/io/BlockFilterWriter;
.super Lat/stefl/commons/io/DelegationWriter;
.source "BlockFilterWriter.java"


# instance fields
.field private final singleByte:[C


# direct methods
.method public constructor <init>(Ljava/io/Writer;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lat/stefl/commons/io/DelegationWriter;-><init>(Ljava/io/Writer;)V

    const/4 p1, 0x1

    .line 8
    new-array p1, p1, [C

    iput-object p1, p0, Lat/stefl/commons/io/BlockFilterWriter;->singleByte:[C

    return-void
.end method


# virtual methods
.method public write(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    iget-object v0, p0, Lat/stefl/commons/io/BlockFilterWriter;->singleByte:[C

    int-to-char p1, p1

    const/4 v1, 0x0

    aput-char p1, v0, v1

    const/4 p1, 0x1

    .line 17
    invoke-virtual {p0, v0, v1, p1}, Lat/stefl/commons/io/BlockFilterWriter;->write([CII)V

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

    .line 22
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/io/BlockFilterWriter;->write([CII)V

    return-void
.end method

.method public abstract write([CII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
