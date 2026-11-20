.class public abstract Lat/stefl/commons/cli/FilterCommandLineInterface;
.super Ljava/lang/Object;
.source "FilterCommandLineInterface.java"

# interfaces
.implements Lat/stefl/commons/cli/CommandLineInterface;


# instance fields
.field protected final in:Ljava/io/InputStream;

.field protected final out:Ljava/io/OutputStream;

.field protected final src:Lat/stefl/commons/cli/CommandLineInterface;


# direct methods
.method public constructor <init>(Lat/stefl/commons/cli/CommandLineInterface;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lat/stefl/commons/cli/FilterCommandLineInterface;->src:Lat/stefl/commons/cli/CommandLineInterface;

    .line 17
    invoke-interface {p1}, Lat/stefl/commons/cli/CommandLineInterface;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {p0, v0}, Lat/stefl/commons/cli/FilterCommandLineInterface;->getFilterInputStream(Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/cli/FilterCommandLineInterface;->in:Ljava/io/InputStream;

    .line 18
    invoke-interface {p1}, Lat/stefl/commons/cli/CommandLineInterface;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    invoke-virtual {p0, p1}, Lat/stefl/commons/cli/FilterCommandLineInterface;->getFilterOutputStream(Ljava/io/OutputStream;)Ljava/io/OutputStream;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/commons/cli/FilterCommandLineInterface;->out:Ljava/io/OutputStream;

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

    .line 41
    iget-object v0, p0, Lat/stefl/commons/cli/FilterCommandLineInterface;->src:Lat/stefl/commons/cli/CommandLineInterface;

    invoke-interface {v0}, Lat/stefl/commons/cli/CommandLineInterface;->close()V

    return-void
.end method

.method protected getFilterInputStream(Ljava/io/InputStream;)Ljava/io/InputStream;
    .locals 0

    return-object p1
.end method

.method protected getFilterOutputStream(Ljava/io/OutputStream;)Ljava/io/OutputStream;
    .locals 0

    return-object p1
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lat/stefl/commons/cli/FilterCommandLineInterface;->in:Ljava/io/InputStream;

    return-object v0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lat/stefl/commons/cli/FilterCommandLineInterface;->out:Ljava/io/OutputStream;

    return-object v0
.end method
