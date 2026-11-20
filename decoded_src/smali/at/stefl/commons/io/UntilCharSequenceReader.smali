.class public Lat/stefl/commons/io/UntilCharSequenceReader;
.super Lat/stefl/commons/io/CharwiseFilterReader;
.source "UntilCharSequenceReader.java"

# interfaces
.implements Lat/stefl/commons/util/StateMachine;


# instance fields
.field private charSequence:Ljava/lang/CharSequence;

.field private found:Z

.field private queue:Lat/stefl/commons/util/collection/CharArrayQueue;


# direct methods
.method public constructor <init>(Ljava/io/Reader;Ljava/lang/CharSequence;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lat/stefl/commons/io/CharwiseFilterReader;-><init>(Ljava/io/Reader;)V

    .line 20
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_0

    .line 23
    iput-object p2, p0, Lat/stefl/commons/io/UntilCharSequenceReader;->charSequence:Ljava/lang/CharSequence;

    .line 24
    new-instance p1, Lat/stefl/commons/util/collection/CharArrayQueue;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    invoke-direct {p1, p2}, Lat/stefl/commons/util/collection/CharArrayQueue;-><init>(I)V

    iput-object p1, p0, Lat/stefl/commons/io/UntilCharSequenceReader;->queue:Lat/stefl/commons/util/collection/CharArrayQueue;

    return-void

    :cond_0
    const/4 p1, 0x1

    .line 26
    iput-boolean p1, p0, Lat/stefl/commons/io/UntilCharSequenceReader;->found:Z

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

    .line 32
    iget-boolean v0, p0, Lat/stefl/commons/io/UntilCharSequenceReader;->found:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    .line 33
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/UntilCharSequenceReader;->queue:Lat/stefl/commons/util/collection/CharArrayQueue;

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/CharArrayQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lat/stefl/commons/io/UntilCharSequenceReader;->queue:Lat/stefl/commons/util/collection/CharArrayQueue;

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/CharArrayQueue;->poll()Ljava/lang/Character;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Character;->charValue()C

    move-result v0

    return v0

    .line 36
    :cond_1
    iget-object v0, p0, Lat/stefl/commons/io/UntilCharSequenceReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    if-ne v0, v1, :cond_2

    goto :goto_0

    .line 39
    :cond_2
    iget-object v2, p0, Lat/stefl/commons/io/UntilCharSequenceReader;->charSequence:Ljava/lang/CharSequence;

    iget-object v3, p0, Lat/stefl/commons/io/UntilCharSequenceReader;->queue:Lat/stefl/commons/util/collection/CharArrayQueue;

    invoke-virtual {v3}, Lat/stefl/commons/util/collection/CharArrayQueue;->size()I

    move-result v3

    invoke-interface {v2, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    if-eq v0, v2, :cond_3

    return v0

    .line 41
    :cond_3
    iget-object v2, p0, Lat/stefl/commons/io/UntilCharSequenceReader;->queue:Lat/stefl/commons/util/collection/CharArrayQueue;

    int-to-char v0, v0

    invoke-virtual {v2, v0}, Lat/stefl/commons/util/collection/CharArrayQueue;->add(C)Z

    .line 42
    iget-object v0, p0, Lat/stefl/commons/io/UntilCharSequenceReader;->queue:Lat/stefl/commons/util/collection/CharArrayQueue;

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/CharArrayQueue;->size()I

    move-result v0

    iget-object v2, p0, Lat/stefl/commons/io/UntilCharSequenceReader;->charSequence:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lt v0, v2, :cond_1

    :goto_0
    const/4 v0, 0x1

    .line 45
    iput-boolean v0, p0, Lat/stefl/commons/io/UntilCharSequenceReader;->found:Z

    return v1
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lat/stefl/commons/io/UntilCharSequenceReader;->found:Z

    .line 52
    iget-object v0, p0, Lat/stefl/commons/io/UntilCharSequenceReader;->queue:Lat/stefl/commons/util/collection/CharArrayQueue;

    invoke-virtual {v0}, Lat/stefl/commons/util/collection/CharArrayQueue;->clear()V

    return-void
.end method
