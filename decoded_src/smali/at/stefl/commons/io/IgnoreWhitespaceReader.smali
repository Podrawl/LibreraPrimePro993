.class public Lat/stefl/commons/io/IgnoreWhitespaceReader;
.super Lat/stefl/commons/io/CharwiseFilterReader;
.source "IgnoreWhitespaceReader.java"


# direct methods
.method public constructor <init>(Ljava/io/Reader;)V
    .locals 0

    .line 10
    invoke-direct {p0, p1}, Lat/stefl/commons/io/CharwiseFilterReader;-><init>(Ljava/io/Reader;)V

    return-void
.end method


# virtual methods
.method public read()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/IgnoreWhitespaceReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    return v1

    :cond_1
    int-to-char v1, v0

    .line 20
    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v1

    if-nez v1, :cond_0

    return v0
.end method
