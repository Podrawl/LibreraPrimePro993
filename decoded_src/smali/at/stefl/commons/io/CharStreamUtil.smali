.class public Lat/stefl/commons/io/CharStreamUtil;
.super Ljava/lang/Object;
.source "CharStreamUtil.java"


# static fields
.field public static final DEFAULT_BUFFER_SIZE:I = 0x2000


# instance fields
.field private final bufferSize:I

.field private cbuf:[C


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x2000

    .line 669
    invoke-direct {p0, v0}, Lat/stefl/commons/io/CharStreamUtil;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    .line 677
    invoke-direct {p0, p1, v0}, Lat/stefl/commons/io/CharStreamUtil;-><init>(IZ)V

    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 0

    .line 680
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 681
    iput p1, p0, Lat/stefl/commons/io/CharStreamUtil;->bufferSize:I

    if-eqz p2, :cond_0

    .line 684
    invoke-direct {p0}, Lat/stefl/commons/io/CharStreamUtil;->initBuffer()V

    :cond_0
    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    const/16 p1, 0x2000

    const/4 v0, 0x0

    .line 673
    invoke-direct {p0, p1, v0}, Lat/stefl/commons/io/CharStreamUtil;-><init>(IZ)V

    return-void
.end method

.method public static appendCharwise(Ljava/io/Writer;Ljava/lang/CharSequence;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_0

    .line 296
    sget-object p1, Lat/stefl/commons/util/string/CharSequenceUtil;->NULL:Ljava/lang/CharSequence;

    .line 298
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 301
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-virtual {p0, v2}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static appendCharwise(Ljava/io/Writer;Ljava/lang/CharSequence;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_0

    .line 308
    sget-object p1, Lat/stefl/commons/util/string/CharSequenceUtil;->NULL:Ljava/lang/CharSequence;

    .line 310
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    :goto_0
    if-ge p2, v0, :cond_1

    .line 313
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    invoke-virtual {p0, v1}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static appendCharwise(Ljava/io/Writer;Ljava/lang/CharSequence;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_0

    .line 320
    sget-object p1, Lat/stefl/commons/util/string/CharSequenceUtil;->NULL:Ljava/lang/CharSequence;

    .line 322
    sget-object p2, Lat/stefl/commons/util/string/CharSequenceUtil;->NULL:Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p3

    const/4 p2, 0x0

    :cond_0
    :goto_0
    if-ge p2, p3, :cond_1

    .line 326
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-virtual {p0, v0}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static flushBuffered(Ljava/io/Reader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x2000

    .line 383
    invoke-static {p0, v0}, Lat/stefl/commons/io/CharStreamUtil;->flushBuffered(Ljava/io/Reader;I)V

    return-void
.end method

.method public static flushBuffered(Ljava/io/Reader;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 388
    new-array v0, p1, [C

    :goto_0
    const/4 v1, 0x0

    .line 389
    invoke-virtual {p0, v0, v1, p1}, Ljava/io/Reader;->read([CII)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static flushBufferedCount(Ljava/io/Reader;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x2000

    .line 401
    invoke-static {p0, v0}, Lat/stefl/commons/io/CharStreamUtil;->flushBufferedCount(Ljava/io/Reader;I)I

    move-result p0

    return p0
.end method

.method public static flushBufferedCount(Ljava/io/Reader;I)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 408
    new-array v0, p1, [C

    const/4 v1, 0x0

    move v2, v1

    .line 409
    :goto_0
    invoke-virtual {p0, v0, v1, p1}, Ljava/io/Reader;->read([CII)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    add-int/2addr v2, v3

    goto :goto_0

    :cond_0
    return v2
.end method

.method public static flushBytewiseCount(Ljava/io/Reader;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 395
    :goto_0
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public static flushChars(Ljava/io/Reader;C)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 452
    :cond_0
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v0

    if-eq v0, p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    :goto_0
    return v0
.end method

.method public static flushChars(Ljava/io/PushbackReader;C)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 463
    invoke-static {p0, p1}, Lat/stefl/commons/io/CharStreamUtil;->flushChars(Ljava/io/Reader;C)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 465
    invoke-virtual {p0, p1}, Ljava/io/PushbackReader;->unread(I)V

    :cond_0
    return-void
.end method

.method public static flushCharwise(Ljava/io/Reader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 378
    :goto_0
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static flushLine(Ljava/io/PushbackReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 416
    :goto_0
    invoke-virtual {p0}, Ljava/io/PushbackReader;->read()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    const/16 v1, 0xa

    if-eq v0, v1, :cond_1

    const/16 v2, 0xd

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 418
    :cond_0
    invoke-static {p0, v1}, Lat/stefl/commons/io/CharStreamUtil;->skipIfChar(Ljava/io/PushbackReader;C)Z

    :cond_1
    return-void
.end method

.method public static flushUntilChar(Ljava/io/Reader;C)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 495
    :cond_0
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    if-ne v0, p1, :cond_0

    return-void

    .line 497
    :cond_1
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static flushUntilFilter(Ljava/io/Reader;Lat/stefl/commons/io/CharFilter;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 473
    :cond_0
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v0

    int-to-char v1, v0

    .line 474
    invoke-interface {p1, v1}, Lat/stefl/commons/io/CharFilter;->accept(C)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    :goto_0
    return v0
.end method

.method public static flushUntilFilter(Ljava/io/PushbackReader;Lat/stefl/commons/io/CharFilter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 485
    invoke-static {p0, p1}, Lat/stefl/commons/io/CharStreamUtil;->flushUntilFilter(Ljava/io/Reader;Lat/stefl/commons/io/CharFilter;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 488
    invoke-virtual {p0, p1}, Ljava/io/PushbackReader;->unread(I)V

    return-void

    .line 487
    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static flushUntilFind(Ljava/io/Reader;Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 546
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 547
    invoke-virtual {p1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 551
    :cond_0
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    int-to-char v1, v1

    .line 555
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 557
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->reset()Ljava/util/regex/Matcher;

    .line 558
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object p1

    .line 562
    :cond_1
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static flushUntilMatch(Ljava/io/Reader;Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 524
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 525
    invoke-virtual {p1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 529
    :cond_0
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    int-to-char v1, v1

    .line 533
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 535
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->reset()Ljava/util/regex/Matcher;

    .line 536
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object p1

    .line 540
    :cond_1
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static flushUntilString(Ljava/io/Reader;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 506
    new-instance v0, Lat/stefl/commons/util/collection/CharArrayQueue;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Lat/stefl/commons/util/collection/CharArrayQueue;-><init>(I)V

    .line 510
    :goto_0
    invoke-static {v0, p1}, Lat/stefl/commons/util/string/CharSequenceUtil;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 512
    :cond_0
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    int-to-char v1, v1

    .line 515
    invoke-virtual {v0, v1}, Lat/stefl/commons/util/collection/CharArrayQueue;->put(C)V

    goto :goto_0

    .line 518
    :cond_1
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static flushWhitespace(Ljava/io/Reader;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 432
    :cond_0
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v0

    .line 433
    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(I)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    :goto_0
    return v0
.end method

.method public static flushWhitespace(Ljava/io/PushbackReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 443
    invoke-static {p0}, Lat/stefl/commons/io/CharStreamUtil;->flushWhitespace(Ljava/io/Reader;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 445
    invoke-virtual {p0, v0}, Ljava/io/PushbackReader;->unread(I)V

    :cond_0
    return-void
.end method

.method private initBuffer()V
    .locals 1

    .line 688
    iget-object v0, p0, Lat/stefl/commons/io/CharStreamUtil;->cbuf:[C

    if-nez v0, :cond_0

    .line 689
    iget v0, p0, Lat/stefl/commons/io/CharStreamUtil;->bufferSize:I

    new-array v0, v0, [C

    iput-object v0, p0, Lat/stefl/commons/io/CharStreamUtil;->cbuf:[C

    :cond_0
    return-void
.end method

.method public static matchChars(Ljava/io/Reader;Ljava/lang/CharSequence;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 635
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    .line 639
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v3

    .line 640
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    if-eq v3, v4, :cond_0

    return v1

    :cond_0
    const/4 v4, -0x1

    if-ne v3, v4, :cond_1

    return v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public static matchChars(Ljava/io/Reader;Ljava/lang/CharSequence;II)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    if-ge p2, p3, :cond_2

    .line 655
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v0

    .line 656
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    :cond_0
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    return v2

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public static matchChars(Ljava/io/Reader;[C)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 588
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_2

    .line 589
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v2

    .line 590
    aget-char v3, p1, v1

    if-eq v2, v3, :cond_0

    return v0

    :cond_0
    const/4 v3, -0x1

    if-ne v2, v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public static matchChars(Ljava/io/Reader;[CI)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 604
    :goto_0
    array-length v0, p1

    if-ge p2, v0, :cond_2

    .line 605
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v0

    .line 606
    aget-char v1, p1, p2

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    :cond_0
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    return v2

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public static matchChars(Ljava/io/Reader;[CII)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    add-int/2addr p3, p2

    :goto_0
    if-ge p2, p3, :cond_2

    .line 622
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v0

    .line 623
    aget-char v1, p1, p2

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    :cond_0
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    return v2

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public static readChars(Ljava/io/Reader;)[C
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 166
    new-instance v0, Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-direct {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;-><init>()V

    .line 167
    invoke-virtual {v0, p0}, Lat/stefl/commons/io/DividedCharArrayWriter;->write(Ljava/io/Reader;)I

    .line 168
    invoke-virtual {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;->close()V

    .line 169
    invoke-virtual {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;->toCharArray()[C

    move-result-object p0

    return-object p0
.end method

.method public static readCharwise(Ljava/io/Reader;Ljava/nio/CharBuffer;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 108
    invoke-virtual {p1}, Ljava/nio/CharBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    :goto_0
    const/4 v2, -0x1

    if-ge v1, v0, :cond_2

    .line 116
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v3

    if-ne v3, v2, :cond_1

    goto :goto_1

    :cond_1
    int-to-char v2, v3

    .line 120
    invoke-virtual {p1, v2}, Ljava/nio/CharBuffer;->put(C)Ljava/nio/CharBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-nez v1, :cond_3

    return v2

    :cond_3
    return v1
.end method

.method public static readCharwise(Ljava/io/Reader;[C)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    array-length v0, p1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 79
    :cond_0
    :goto_0
    array-length v0, p1

    const/4 v2, -0x1

    if-ge v1, v0, :cond_2

    .line 80
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v0

    if-ne v0, v2, :cond_1

    goto :goto_1

    :cond_1
    int-to-char v0, v0

    .line 84
    aput-char v0, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-nez v1, :cond_3

    return v2

    :cond_3
    return v1
.end method

.method public static readCharwise(Ljava/io/Reader;[CII)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p3, 0x0

    .line 95
    :goto_0
    array-length v0, p1

    const/4 v1, -0x1

    if-ge p3, v0, :cond_1

    .line 96
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v0

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    add-int v1, p2, p3

    int-to-char v0, v0

    .line 100
    aput-char v0, p1, v1

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-nez p3, :cond_2

    return v1

    :cond_2
    return p3
.end method

.method public static readFully(Ljava/io/Reader;)C
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result p0

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    int-to-char p0, p0

    return p0

    .line 129
    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static readFully(Ljava/io/Reader;Ljava/nio/CharBuffer;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 158
    invoke-virtual {p1}, Ljava/nio/CharBuffer;->remaining()I

    move-result v0

    .line 159
    invoke-static {p0, p1}, Lat/stefl/commons/io/CharStreamUtil;->readTireless(Ljava/io/Reader;Ljava/nio/CharBuffer;)I

    move-result p0

    if-lt p0, v0, :cond_0

    return p0

    .line 161
    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static readFully(Ljava/io/Reader;[C)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 142
    invoke-static {p0, p1}, Lat/stefl/commons/io/CharStreamUtil;->readTireless(Ljava/io/Reader;[C)I

    move-result p0

    .line 143
    array-length p1, p1

    if-lt p0, p1, :cond_0

    return p0

    .line 144
    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static readFully(Ljava/io/Reader;[CII)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/io/CharStreamUtil;->readTireless(Ljava/io/Reader;[CII)I

    move-result p0

    if-lt p0, p3, :cond_0

    return p0

    .line 152
    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static readFully(Ljava/io/Reader;I)[C
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    new-array v0, p1, [C

    .line 135
    invoke-static {p0, v0}, Lat/stefl/commons/io/CharStreamUtil;->readFully(Ljava/io/Reader;[C)I

    move-result p0

    if-lt p0, p1, :cond_0

    return-object v0

    .line 137
    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static readLine(Ljava/io/PushbackReader;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 181
    new-instance v0, Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-direct {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;-><init>()V

    .line 185
    :goto_0
    invoke-virtual {p0}, Ljava/io/PushbackReader;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    const/16 v2, 0xa

    if-eq v1, v2, :cond_1

    const/16 v3, 0xd

    if-eq v1, v3, :cond_0

    .line 194
    invoke-virtual {v0, v1}, Lat/stefl/commons/io/DividedCharArrayWriter;->write(I)V

    goto :goto_0

    .line 189
    :cond_0
    invoke-static {p0, v2}, Lat/stefl/commons/io/CharStreamUtil;->skipIfChar(Ljava/io/PushbackReader;C)Z

    .line 192
    :cond_1
    invoke-virtual {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x0

    return-object p0

    :cond_2
    invoke-virtual {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static readString(Ljava/io/Reader;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 173
    new-instance v0, Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-direct {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;-><init>()V

    .line 174
    invoke-virtual {v0, p0}, Lat/stefl/commons/io/DividedCharArrayWriter;->write(Ljava/io/Reader;)I

    .line 175
    invoke-virtual {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;->close()V

    .line 176
    invoke-virtual {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static readTireless(Ljava/io/Reader;Ljava/nio/CharBuffer;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    invoke-virtual {p1}, Ljava/nio/CharBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    :goto_0
    const/4 v2, -0x1

    if-ge v1, v0, :cond_2

    .line 64
    invoke-virtual {p0, p1}, Ljava/io/Reader;->read(Ljava/nio/CharBuffer;)I

    move-result v3

    if-ne v3, v2, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr v1, v3

    goto :goto_0

    :cond_2
    :goto_1
    if-nez v1, :cond_3

    return v2

    :cond_3
    return v1
.end method

.method public static readTireless(Ljava/io/Reader;[C)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    array-length v0, p1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 28
    :cond_0
    :goto_0
    array-length v0, p1

    const/4 v2, -0x1

    if-ge v1, v0, :cond_2

    .line 29
    array-length v0, p1

    sub-int/2addr v0, v1

    invoke-virtual {p0, p1, v1, v0}, Ljava/io/Reader;->read([CII)I

    move-result v0

    if-ne v0, v2, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr v1, v0

    goto :goto_0

    :cond_2
    :goto_1
    if-nez v1, :cond_3

    return v2

    :cond_3
    return v1
.end method

.method public static readTireless(Ljava/io/Reader;[CII)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    array-length v0, p1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    :goto_0
    const/4 v0, -0x1

    if-ge v1, p3, :cond_2

    add-int v2, p2, v1

    sub-int v3, p3, v1

    .line 46
    invoke-virtual {p0, p1, v2, v3}, Ljava/io/Reader;->read([CII)I

    move-result v2

    if-ne v2, v0, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr v1, v2

    goto :goto_0

    :cond_2
    :goto_1
    if-nez v1, :cond_3

    return v0

    :cond_3
    return v1
.end method

.method public static readUntilChar(Ljava/io/Reader;C)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 201
    new-instance v0, Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-direct {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;-><init>()V

    .line 205
    :goto_0
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v1

    if-ne v1, p1, :cond_0

    .line 207
    invoke-virtual {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    int-to-char v1, v1

    .line 211
    invoke-virtual {v0, v1}, Lat/stefl/commons/io/DividedCharArrayWriter;->write(I)V

    goto :goto_0

    .line 209
    :cond_1
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static readUntilChar(Ljava/io/Reader;Ljava/util/Set;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/Reader;",
            "Ljava/util/Set<",
            "Ljava/lang/Character;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 218
    new-instance v0, Lat/stefl/commons/io/DividedCharArrayWriter;

    invoke-direct {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;-><init>()V

    .line 222
    :goto_0
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v1

    int-to-char v2, v1

    .line 223
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 224
    invoke-virtual {v0}, Lat/stefl/commons/io/DividedCharArrayWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v3, -0x1

    if-eq v1, v3, :cond_1

    .line 228
    invoke-virtual {v0, v2}, Lat/stefl/commons/io/DividedCharArrayWriter;->write(I)V

    goto :goto_0

    .line 226
    :cond_1
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static readUntilString(Ljava/io/Reader;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 235
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 238
    :cond_0
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    int-to-char v1, v1

    .line 239
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 240
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v1, v2, :cond_0

    .line 241
    invoke-static {v0, p1}, Lat/stefl/commons/util/string/CharSequenceUtil;->endsWith(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 242
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p0, p1

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 245
    :cond_1
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static skipCharwise(Ljava/io/Reader;J)J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    :goto_0
    cmp-long v2, v0, p1

    if-gez v2, :cond_0

    .line 568
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method public static skipIfChar(Ljava/io/PushbackReader;C)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 576
    invoke-static {p0}, Lat/stefl/commons/io/CharStreamUtil;->readFully(Ljava/io/Reader;)C

    move-result v0

    const/4 v1, 0x1

    if-ne v0, p1, :cond_0

    return v1

    .line 579
    :cond_0
    invoke-virtual {p0, v0}, Ljava/io/PushbackReader;->unread(I)V

    return v1
.end method

.method public static writeCharwise(Ljava/io/Writer;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 272
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 273
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static writeCharwise(Ljava/io/Writer;Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 279
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_0

    .line 280
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static writeCharwise(Ljava/io/Writer;Ljava/lang/String;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    add-int/2addr p3, p2

    :goto_0
    if-ge p2, p3, :cond_0

    .line 289
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static writeCharwise(Ljava/io/Writer;[C)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 250
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 251
    aget-char v1, p1, v0

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static writeCharwise(Ljava/io/Writer;[CI)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 257
    :goto_0
    array-length v0, p1

    if-ge p2, v0, :cond_0

    .line 258
    aget-char v0, p1, p2

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static writeCharwise(Ljava/io/Writer;[CII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    add-int/2addr p3, p2

    :goto_0
    if-ge p2, p3, :cond_0

    .line 267
    aget-char v0, p1, p2

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static writeStreamBuffered(Ljava/io/Reader;Ljava/io/Writer;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x2000

    .line 353
    invoke-static {p0, p1, v0}, Lat/stefl/commons/io/CharStreamUtil;->writeStreamBuffered(Ljava/io/Reader;Ljava/io/Writer;I)I

    move-result p0

    return p0
.end method

.method public static writeStreamBuffered(Ljava/io/Reader;Ljava/io/Writer;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 358
    new-array p2, p2, [C

    .line 359
    invoke-static {p0, p1, p2}, Lat/stefl/commons/io/CharStreamUtil;->writeStreamBuffered(Ljava/io/Reader;Ljava/io/Writer;[C)I

    move-result p0

    return p0
.end method

.method public static writeStreamBuffered(Ljava/io/Reader;Ljava/io/Writer;[C)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 368
    :goto_0
    invoke-virtual {p0, p2}, Ljava/io/Reader;->read([C)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    return v1

    .line 372
    :cond_0
    invoke-virtual {p1, p2, v0, v2}, Ljava/io/Writer;->write([CII)V

    add-int/2addr v1, v2

    goto :goto_0
.end method

.method public static writeStreamCharwise(Ljava/io/Reader;Ljava/io/Writer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 332
    :goto_0
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 333
    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static writeStreamCharwiseLimited(Ljava/io/Reader;Ljava/io/Writer;I)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p2, 0x0

    .line 342
    :goto_0
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return p2

    .line 346
    :cond_0
    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0
.end method


# virtual methods
.method public flush(Ljava/io/Reader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 732
    invoke-direct {p0}, Lat/stefl/commons/io/CharStreamUtil;->initBuffer()V

    .line 734
    :goto_0
    iget-object v0, p0, Lat/stefl/commons/io/CharStreamUtil;->cbuf:[C

    const/4 v1, 0x0

    iget v2, p0, Lat/stefl/commons/io/CharStreamUtil;->bufferSize:I

    invoke-virtual {p1, v0, v1, v2}, Ljava/io/Reader;->read([CII)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getBufferSize()I
    .locals 1

    .line 693
    iget v0, p0, Lat/stefl/commons/io/CharStreamUtil;->bufferSize:I

    return v0
.end method

.method public writeStream(Ljava/io/Reader;Ljava/io/Writer;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 697
    invoke-direct {p0}, Lat/stefl/commons/io/CharStreamUtil;->initBuffer()V

    const/4 v0, 0x0

    move v1, v0

    .line 703
    :goto_0
    iget-object v2, p0, Lat/stefl/commons/io/CharStreamUtil;->cbuf:[C

    invoke-virtual {p1, v2}, Ljava/io/Reader;->read([C)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    return v1

    .line 707
    :cond_0
    iget-object v3, p0, Lat/stefl/commons/io/CharStreamUtil;->cbuf:[C

    invoke-virtual {p2, v3, v0, v2}, Ljava/io/Writer;->write([CII)V

    add-int/2addr v1, v2

    goto :goto_0
.end method

.method public writeStreamLimited(Ljava/io/Reader;Ljava/io/Writer;I)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 714
    invoke-direct {p0}, Lat/stefl/commons/io/CharStreamUtil;->initBuffer()V

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p3, :cond_1

    .line 720
    iget-object v2, p0, Lat/stefl/commons/io/CharStreamUtil;->cbuf:[C

    iget v3, p0, Lat/stefl/commons/io/CharStreamUtil;->bufferSize:I

    sub-int v4, p3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {p1, v2, v0, v3}, Ljava/io/Reader;->read([CII)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    goto :goto_1

    .line 724
    :cond_0
    iget-object v3, p0, Lat/stefl/commons/io/CharStreamUtil;->cbuf:[C

    invoke-virtual {p2, v3, v0, v2}, Ljava/io/Writer;->write([CII)V

    add-int/2addr v1, v2

    goto :goto_0

    :cond_1
    :goto_1
    return v1
.end method
