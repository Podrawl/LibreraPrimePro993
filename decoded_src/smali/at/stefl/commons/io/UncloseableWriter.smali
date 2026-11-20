.class public Lat/stefl/commons/io/UncloseableWriter;
.super Lat/stefl/commons/io/FilterWriter;
.source "UncloseableWriter.java"


# direct methods
.method public constructor <init>(Ljava/io/Writer;)V
    .locals 0

    .line 9
    invoke-direct {p0, p1}, Lat/stefl/commons/io/FilterWriter;-><init>(Ljava/io/Writer;)V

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
    sget-object v0, Lat/stefl/commons/io/ClosedWriter;->CLOSED_WRITER:Lat/stefl/commons/io/ClosedWriter;

    iput-object v0, p0, Lat/stefl/commons/io/UncloseableWriter;->out:Ljava/io/Writer;

    return-void
.end method
