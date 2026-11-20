.class public Lat/stefl/commons/io/UncloseableReader;
.super Lat/stefl/commons/io/FilterReader;
.source "UncloseableReader.java"


# direct methods
.method public constructor <init>(Ljava/io/Reader;)V
    .locals 0

    .line 9
    invoke-direct {p0, p1}, Lat/stefl/commons/io/FilterReader;-><init>(Ljava/io/Reader;)V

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
    sget-object v0, Lat/stefl/commons/io/ClosedReader;->CLOSED_READER:Lat/stefl/commons/io/ClosedReader;

    iput-object v0, p0, Lat/stefl/commons/io/UncloseableReader;->in:Ljava/io/Reader;

    return-void
.end method
