.class public Lat/stefl/commons/io/ApplyFilterOutputStream;
.super Lat/stefl/commons/io/BytewiseFilterOutputStream;
.source "ApplyFilterOutputStream.java"


# instance fields
.field private final filter:Lat/stefl/commons/io/ByteFilter;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;Lat/stefl/commons/io/ByteFilter;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lat/stefl/commons/io/BytewiseFilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 13
    iput-object p2, p0, Lat/stefl/commons/io/ApplyFilterOutputStream;->filter:Lat/stefl/commons/io/ByteFilter;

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

    .line 18
    iget-object v0, p0, Lat/stefl/commons/io/ApplyFilterOutputStream;->filter:Lat/stefl/commons/io/ByteFilter;

    int-to-byte v1, p1

    invoke-interface {v0, v1}, Lat/stefl/commons/io/ByteFilter;->accept(B)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lat/stefl/commons/io/ApplyFilterOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    :cond_0
    return-void
.end method
