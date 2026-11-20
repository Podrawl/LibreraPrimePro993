.class public Lat/stefl/commons/io/ApplyFilterInputStream;
.super Lat/stefl/commons/io/BytewiseFilterInputStream;
.source "ApplyFilterInputStream.java"


# instance fields
.field private final filter:Lat/stefl/commons/io/ByteFilter;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;Lat/stefl/commons/io/ByteFilter;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lat/stefl/commons/io/BytewiseFilterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 13
    iput-object p2, p0, Lat/stefl/commons/io/ApplyFilterInputStream;->filter:Lat/stefl/commons/io/ByteFilter;

    return-void
.end method


# virtual methods
.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/ApplyFilterInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    return v1

    .line 23
    :cond_1
    iget-object v1, p0, Lat/stefl/commons/io/ApplyFilterInputStream;->filter:Lat/stefl/commons/io/ByteFilter;

    int-to-byte v2, v0

    invoke-interface {v1, v2}, Lat/stefl/commons/io/ByteFilter;->accept(B)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0
.end method
