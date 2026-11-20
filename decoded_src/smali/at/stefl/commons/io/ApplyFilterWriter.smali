.class public Lat/stefl/commons/io/ApplyFilterWriter;
.super Lat/stefl/commons/io/CharwiseFilterWriter;
.source "ApplyFilterWriter.java"


# instance fields
.field private final filter:Lat/stefl/commons/io/CharFilter;


# direct methods
.method public constructor <init>(Ljava/io/Writer;Lat/stefl/commons/io/CharFilter;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lat/stefl/commons/io/CharwiseFilterWriter;-><init>(Ljava/io/Writer;)V

    .line 13
    iput-object p2, p0, Lat/stefl/commons/io/ApplyFilterWriter;->filter:Lat/stefl/commons/io/CharFilter;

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
    iget-object v0, p0, Lat/stefl/commons/io/ApplyFilterWriter;->filter:Lat/stefl/commons/io/CharFilter;

    int-to-char v1, p1

    invoke-interface {v0, v1}, Lat/stefl/commons/io/CharFilter;->accept(C)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lat/stefl/commons/io/ApplyFilterWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(I)V

    :cond_0
    return-void
.end method
