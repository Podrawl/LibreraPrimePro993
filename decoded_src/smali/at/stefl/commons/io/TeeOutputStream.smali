.class public Lat/stefl/commons/io/TeeOutputStream;
.super Lat/stefl/commons/io/FilterOutputStream;
.source "TeeOutputStream.java"


# instance fields
.field private final autoFlushTee:Z

.field private final tee:Ljava/io/OutputStream;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;Ljava/io/OutputStream;)V
    .locals 1

    const/4 v0, 0x0

    .line 12
    invoke-direct {p0, p1, p2, v0}, Lat/stefl/commons/io/TeeOutputStream;-><init>(Ljava/io/OutputStream;Ljava/io/OutputStream;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Ljava/io/OutputStream;Z)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lat/stefl/commons/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 19
    iput-object p2, p0, Lat/stefl/commons/io/TeeOutputStream;->tee:Ljava/io/OutputStream;

    .line 20
    iput-boolean p3, p0, Lat/stefl/commons/io/TeeOutputStream;->autoFlushTee:Z

    return-void
.end method


# virtual methods
.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lat/stefl/commons/io/TeeOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 47
    iget-object v0, p0, Lat/stefl/commons/io/TeeOutputStream;->tee:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public write(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 25
    iget-object v0, p0, Lat/stefl/commons/io/TeeOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 26
    iget-object v0, p0, Lat/stefl/commons/io/TeeOutputStream;->tee:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 27
    iget-boolean p1, p0, Lat/stefl/commons/io/TeeOutputStream;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/io/TeeOutputStream;->tee:Ljava/io/OutputStream;

    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    :cond_0
    return-void
.end method

.method public write([B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lat/stefl/commons/io/TeeOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 33
    iget-object v0, p0, Lat/stefl/commons/io/TeeOutputStream;->tee:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 34
    iget-boolean p1, p0, Lat/stefl/commons/io/TeeOutputStream;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/io/TeeOutputStream;->tee:Ljava/io/OutputStream;

    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    :cond_0
    return-void
.end method

.method public write([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lat/stefl/commons/io/TeeOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 40
    iget-object v0, p0, Lat/stefl/commons/io/TeeOutputStream;->tee:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 41
    iget-boolean p1, p0, Lat/stefl/commons/io/TeeOutputStream;->autoFlushTee:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lat/stefl/commons/io/TeeOutputStream;->tee:Ljava/io/OutputStream;

    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    :cond_0
    return-void
.end method
