.class public Lat/stefl/commons/io/UncloseableInputStream;
.super Lat/stefl/commons/io/FilterInputStream;
.source "UncloseableInputStream.java"


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 0

    .line 9
    invoke-direct {p0, p1}, Lat/stefl/commons/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 14
    sget-object v0, Lat/stefl/commons/io/ClosedInputStream;->CLOSED_INPUT_STREAM:Lat/stefl/commons/io/ClosedInputStream;

    iput-object v0, p0, Lat/stefl/commons/io/UncloseableInputStream;->in:Ljava/io/InputStream;

    return-void
.end method
