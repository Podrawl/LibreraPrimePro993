.class public Lat/stefl/commons/io/UntilFilterInputStream;
.super Lat/stefl/commons/io/BytewiseFilterInputStream;
.source "UntilFilterInputStream.java"

# interfaces
.implements Lat/stefl/commons/util/StateMachine;


# instance fields
.field private final filter:Lat/stefl/commons/io/ByteFilter;

.field private found:Z


# direct methods
.method public constructor <init>(Ljava/io/InputStream;Lat/stefl/commons/io/ByteFilter;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lat/stefl/commons/io/BytewiseFilterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 18
    iput-object p2, p0, Lat/stefl/commons/io/UntilFilterInputStream;->filter:Lat/stefl/commons/io/ByteFilter;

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

    .line 23
    iget-boolean v0, p0, Lat/stefl/commons/io/UntilFilterInputStream;->found:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    .line 25
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/UntilFilterInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-eq v0, v1, :cond_2

    .line 27
    iget-object v2, p0, Lat/stefl/commons/io/UntilFilterInputStream;->filter:Lat/stefl/commons/io/ByteFilter;

    int-to-byte v3, v0

    invoke-interface {v2, v3}, Lat/stefl/commons/io/ByteFilter;->accept(B)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 28
    iput-boolean v0, p0, Lat/stefl/commons/io/UntilFilterInputStream;->found:Z

    return v1
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lat/stefl/commons/io/UntilFilterInputStream;->found:Z

    return-void
.end method
