.class public Lat/stefl/commons/io/UncloseableOutputStream;
.super Lat/stefl/commons/io/FilterOutputStream;
.source "UncloseableOutputStream.java"


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 0

    .line 9
    invoke-direct {p0, p1}, Lat/stefl/commons/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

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
    sget-object v0, Lat/stefl/commons/io/ClosedOutputStream;->CLOSED_OUTPUT_STREAM:Lat/stefl/commons/io/ClosedOutputStream;

    iput-object v0, p0, Lat/stefl/commons/io/UncloseableOutputStream;->out:Ljava/io/OutputStream;

    return-void
.end method
