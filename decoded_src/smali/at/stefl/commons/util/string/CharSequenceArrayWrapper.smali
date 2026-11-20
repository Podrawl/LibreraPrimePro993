.class public Lat/stefl/commons/util/string/CharSequenceArrayWrapper;
.super Lat/stefl/commons/util/string/AbstractCharSequence;
.source "CharSequenceArrayWrapper.java"


# instance fields
.field private final array:[C

.field private final end:I

.field private final len:I

.field private final off:I


# direct methods
.method public constructor <init>([C)V
    .locals 2

    const/4 v0, 0x0

    .line 11
    array-length v1, p1

    invoke-direct {p0, p1, v0, v1}, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;-><init>([CII)V

    return-void
.end method

.method public constructor <init>([CII)V
    .locals 2

    .line 14
    invoke-direct {p0}, Lat/stefl/commons/util/string/AbstractCharSequence;-><init>()V

    if-ltz p2, :cond_2

    if-ltz p3, :cond_1

    add-int v0, p2, p3

    .line 17
    iput v0, p0, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;->end:I

    .line 18
    array-length v1, p1

    if-gt v0, v1, :cond_0

    .line 20
    iput-object p1, p0, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;->array:[C

    .line 21
    iput p2, p0, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;->off:I

    .line 22
    iput p3, p0, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;->len:I

    return-void

    .line 18
    :cond_0
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    const-string p2, "end > len"

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 16
    :cond_1
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    const-string p2, "len < 0"

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 15
    :cond_2
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    const-string p2, "off < 0"

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public charAt(I)C
    .locals 1

    if-ltz p1, :cond_1

    .line 38
    iget v0, p0, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;->off:I

    add-int/2addr p1, v0

    .line 39
    iget v0, p0, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;->end:I

    if-gt p1, v0, :cond_0

    .line 40
    iget-object v0, p0, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;->array:[C

    aget-char p1, v0, p1

    return p1

    .line 39
    :cond_0
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    const-string v0, "index > end"

    invoke-direct {p1, v0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 37
    :cond_1
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    const-string v0, "index < 0"

    invoke-direct {p1, v0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public length()I
    .locals 1

    .line 32
    iget v0, p0, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;->len:I

    return v0
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .locals 3

    .line 45
    new-instance v0, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;

    iget-object v1, p0, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;->array:[C

    iget v2, p0, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;->off:I

    add-int/2addr v2, p1

    sub-int/2addr p2, p1

    invoke-direct {v0, v1, v2, p2}, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;-><init>([CII)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 27
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;->array:[C

    iget v2, p0, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;->off:I

    iget v3, p0, Lat/stefl/commons/util/string/CharSequenceArrayWrapper;->len:I

    invoke-direct {v0, v1, v2, v3}, Ljava/lang/String;-><init>([CII)V

    return-object v0
.end method
