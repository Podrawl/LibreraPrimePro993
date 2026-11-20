.class public Lcom/foobnix/mobi/parser/MobiParser;
.super Ljava/lang/Object;
.source "MobiParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/mobi/parser/MobiParser$EXTH;
    }
.end annotation


# static fields
.field public static COMPRESSION_HUFF:I = 0x4448

.field public static COMPRESSION_NONE:I = 0x0

.field public static COMPRESSION_PalmDOC:I = 0x2


# instance fields
.field INDX:[B

.field private bookSize:I

.field private commpression:I

.field public encoding:Ljava/lang/String;

.field public exth:Lcom/foobnix/mobi/parser/MobiParser$EXTH;

.field private firstContentIndex:I

.field public firstImageIndex:I

.field public fullName:Ljava/lang/String;

.field public lastContentIndex:I

.field public locale:Ljava/lang/String;

.field public mobiType:I

.field public name:Ljava/lang/String;

.field private raw:[B

.field public recordsCount:I

.field recordsOffset:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>([B)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->recordsOffset:Ljava/util/List;

    .line 30
    new-instance v0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;

    invoke-direct {v0, p0}, Lcom/foobnix/mobi/parser/MobiParser$EXTH;-><init>(Lcom/foobnix/mobi/parser/MobiParser;)V

    iput-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->exth:Lcom/foobnix/mobi/parser/MobiParser$EXTH;

    .line 189
    const-string v0, "INDX"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->INDX:[B

    .line 140
    iput-object p1, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    const/16 v0, 0x20

    const/4 v1, 0x0

    .line 142
    invoke-static {p1, v1, v0}, Lcom/foobnix/mobi/parser/MobiParser;->asString([BII)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/mobi/parser/MobiParser;->name:Ljava/lang/String;

    .line 144
    iget-object p1, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    const/16 v0, 0x4c

    const/4 v2, 0x2

    invoke-static {p1, v0, v2}, Lcom/foobnix/mobi/parser/MobiParser;->asInt([BII)I

    move-result p1

    iput p1, p0, Lcom/foobnix/mobi/parser/MobiParser;->recordsCount:I

    const/16 p1, 0x4e

    move v0, p1

    .line 146
    :goto_0
    iget v3, p0, Lcom/foobnix/mobi/parser/MobiParser;->recordsCount:I

    mul-int/lit8 v3, v3, 0x8

    add-int/2addr v3, p1

    if-ge v0, v3, :cond_0

    .line 147
    iget-object v3, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    add-int/lit8 v4, v0, 0x4

    invoke-static {v3, v0, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    invoke-static {v3}, Lcom/foobnix/mobi/parser/MobiParser;->byteArrayToInt([B)I

    move-result v3

    .line 150
    iget-object v4, p0, Lcom/foobnix/mobi/parser/MobiParser;->recordsOffset:Ljava/util/List;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x8

    goto :goto_0

    .line 152
    :cond_0
    iget-object p1, p0, Lcom/foobnix/mobi/parser/MobiParser;->recordsOffset:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 154
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    invoke-static {v0, p1, v2}, Lcom/foobnix/mobi/parser/MobiParser;->asInt([BII)I

    move-result v0

    iput v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->commpression:I

    .line 155
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    add-int/lit8 v3, p1, 0x4

    const/4 v4, 0x4

    invoke-static {v0, v3, v4}, Lcom/foobnix/mobi/parser/MobiParser;->asInt([BII)I

    move-result v0

    iput v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->bookSize:I

    .line 157
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    add-int/lit8 v3, p1, 0xc

    invoke-static {v0, v3, v2}, Lcom/foobnix/mobi/parser/MobiParser;->asInt([BII)I

    move-result v0

    .line 158
    const-string v3, "encryption"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "MobiParser"

    invoke-static {v5, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 160
    iget-object v3, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    add-int/lit8 v5, p1, 0x18

    invoke-static {v3, v5, v4}, Lcom/foobnix/mobi/parser/MobiParser;->asInt([BII)I

    move-result v3

    iput v3, p0, Lcom/foobnix/mobi/parser/MobiParser;->mobiType:I

    .line 161
    iget-object v3, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    add-int/lit8 v5, p1, 0x1c

    invoke-static {v3, v5, v4}, Lcom/foobnix/mobi/parser/MobiParser;->asInt([BII)I

    move-result v3

    const/16 v5, 0x4e4

    if-ne v3, v5, :cond_1

    const-string v3, "cp1251"

    goto :goto_1

    :cond_1
    const-string v3, "UTF-8"

    :goto_1
    iput-object v3, p0, Lcom/foobnix/mobi/parser/MobiParser;->encoding:Ljava/lang/String;

    .line 163
    iget-object v3, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    add-int/lit8 v5, p1, 0x54

    invoke-static {v3, v5, v4}, Lcom/foobnix/mobi/parser/MobiParser;->asInt([BII)I

    move-result v3

    .line 164
    iget-object v5, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    add-int/lit8 v6, p1, 0x58

    invoke-static {v5, v6, v4}, Lcom/foobnix/mobi/parser/MobiParser;->asInt([BII)I

    move-result v5

    .line 165
    iget-object v6, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    add-int/2addr v3, p1

    invoke-static {v6, v3, v5}, Lcom/foobnix/mobi/parser/MobiParser;->asString([BII)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/foobnix/mobi/parser/MobiParser;->fullName:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "(DRM) "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/foobnix/mobi/parser/MobiParser;->fullName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->fullName:Ljava/lang/String;

    .line 170
    :cond_2
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    add-int/lit8 v3, p1, 0x5c

    invoke-static {v0, v3, v4}, Lcom/foobnix/mobi/parser/MobiParser;->asString([BII)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->locale:Ljava/lang/String;

    .line 179
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    add-int/lit8 v3, p1, 0x6c

    invoke-static {v0, v3, v4}, Lcom/foobnix/mobi/parser/MobiParser;->asInt([BII)I

    move-result v0

    iput v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->firstImageIndex:I

    .line 180
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    add-int/lit16 v3, p1, 0x80

    invoke-static {v0, v3, v4}, Lcom/foobnix/mobi/parser/MobiParser;->asInt([BII)I

    move-result v0

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    .line 181
    :cond_3
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    add-int/lit16 v3, p1, 0xc0

    invoke-static {v0, v3, v2}, Lcom/foobnix/mobi/parser/MobiParser;->asInt([BII)I

    move-result v0

    iput v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->firstContentIndex:I

    .line 182
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    add-int/lit16 p1, p1, 0xc2

    invoke-static {v0, p1, v2}, Lcom/foobnix/mobi/parser/MobiParser;->asInt([BII)I

    move-result p1

    iput p1, p0, Lcom/foobnix/mobi/parser/MobiParser;->lastContentIndex:I

    if-eqz v1, :cond_4

    .line 185
    new-instance p1, Lcom/foobnix/mobi/parser/MobiParser$EXTH;

    invoke-direct {p1, p0}, Lcom/foobnix/mobi/parser/MobiParser$EXTH;-><init>(Lcom/foobnix/mobi/parser/MobiParser;)V

    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    invoke-virtual {p1, v0}, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->parse([B)Lcom/foobnix/mobi/parser/MobiParser$EXTH;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/mobi/parser/MobiParser;->exth:Lcom/foobnix/mobi/parser/MobiParser$EXTH;

    :cond_4
    return-void
.end method

.method public static asInt([BII)I
    .locals 0

    add-int/2addr p2, p1

    .line 78
    invoke-static {p0, p1, p2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    .line 79
    invoke-static {p0}, Lcom/foobnix/mobi/parser/MobiParser;->byteArrayToInt([B)I

    move-result p0

    return p0
.end method

.method public static asString([BII)Ljava/lang/String;
    .locals 1

    .line 74
    new-instance v0, Ljava/lang/String;

    add-int/2addr p2, p1

    invoke-static {p0, p1, p2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([B)V

    return-object v0
.end method

.method public static byteArrayToInt([B)I
    .locals 4

    .line 66
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_0

    shl-int/lit8 v2, v2, 0x8

    .line 68
    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v2
.end method

.method public static byteArrayToString([BLjava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 237
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, -0x1

    if-ge v2, v0, :cond_1

    .line 240
    aget-byte v4, p0, v2

    if-nez v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    move v2, v3

    :goto_1
    if-eqz p1, :cond_3

    if-ne v2, v3, :cond_2

    .line 250
    :try_start_0
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p0, p1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object v0

    .line 252
    :cond_2
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p0, v1, v2, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    :cond_3
    if-ne v2, v3, :cond_4

    .line 259
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p0}, Ljava/lang/String;-><init>([B)V

    return-object p1

    .line 261
    :cond_4
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p0, v1, v2}, Ljava/lang/String;-><init>([BII)V

    return-object p1
.end method

.method public static lz77([B)[B
    .locals 9

    .line 90
    new-instance v0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;

    array-length v1, p0

    invoke-direct {v0, v1}, Lcom/foobnix/mobi/parser/ByteArrayBuffer;-><init>(I)V

    const/4 v1, 0x0

    move v2, v1

    .line 92
    :goto_0
    array-length v3, p0

    add-int/lit8 v3, v3, -0x4

    if-ge v2, v3, :cond_6

    add-int/lit8 v3, v2, 0x1

    .line 93
    aget-byte v4, p0, v2

    and-int/lit16 v4, v4, 0xff

    if-nez v4, :cond_0

    .line 96
    :try_start_0
    invoke-virtual {v0, v4}, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->write(I)V

    goto :goto_4

    :catch_0
    move-exception v2

    goto :goto_3

    :cond_0
    const/16 v5, 0x8

    if-gt v4, v5, :cond_2

    move v2, v1

    :goto_1
    if-ge v2, v4, :cond_1

    add-int v5, v3, v2

    .line 99
    aget-byte v5, p0, v5

    invoke-virtual {v0, v5}, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->write(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    add-int/2addr v3, v4

    goto :goto_4

    :cond_2
    const/16 v5, 0x7f

    if-gt v4, v5, :cond_3

    .line 104
    invoke-virtual {v0, v4}, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->write(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :cond_3
    const/16 v5, 0xbf

    if-gt v4, v5, :cond_5

    shl-int/lit8 v4, v4, 0x8

    add-int/lit8 v2, v2, 0x2

    .line 106
    :try_start_1
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v3, v4

    and-int/lit8 v4, v3, 0x7

    add-int/lit8 v4, v4, 0x3

    shr-int/lit8 v3, v3, 0x3

    and-int/lit16 v3, v3, 0x7ff

    move v5, v1

    :goto_2
    if-ge v5, v4, :cond_4

    .line 111
    invoke-virtual {v0}, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->getRawData()[B

    move-result-object v6

    invoke-virtual {v0}, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->size()I

    move-result v7

    sub-int/2addr v7, v3

    aget-byte v6, v6, v7

    invoke-virtual {v0, v6}, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->write(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_4
    move v3, v2

    goto :goto_4

    :catch_1
    move-exception v3

    move-object v8, v3

    move v3, v2

    move-object v2, v8

    goto :goto_3

    :cond_5
    const/16 v2, 0x20

    .line 113
    :try_start_2
    invoke-virtual {v0, v2}, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->write(I)V

    xor-int/lit16 v2, v4, 0x80

    .line 114
    invoke-virtual {v0, v2}, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->write(I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_4

    .line 117
    :goto_3
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    :goto_4
    move v2, v3

    goto :goto_0

    .line 120
    :cond_6
    invoke-virtual {v0}, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->getRawData()[B

    move-result-object p0

    return-object p0
.end method

.method public static toInt([BI)I
    .locals 2

    .line 83
    array-length v0, p0

    const/16 v1, 0xa

    if-ge v0, v1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 86
    :cond_0
    array-length v0, p0

    sub-int/2addr v0, p1

    aget-byte p0, p0, v0

    and-int/lit16 p0, p0, 0xff

    return p0
.end method


# virtual methods
.method public getAuthor()Ljava/lang/String;
    .locals 2

    .line 274
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->exth:Lcom/foobnix/mobi/parser/MobiParser$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0x64

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 278
    :cond_0
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method public getBookSize()I
    .locals 1

    .line 315
    iget v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->bookSize:I

    return v0
.end method

.method public getCoverOrThumb()[B
    .locals 4

    .line 339
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->exth:Lcom/foobnix/mobi/parser/MobiParser$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0xc9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_0

    .line 341
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->exth:Lcom/foobnix/mobi/parser/MobiParser$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0xca

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    :cond_0
    if-eqz v0, :cond_1

    .line 345
    invoke-static {v0}, Lcom/foobnix/mobi/parser/MobiParser;->byteArrayToInt([B)I

    move-result v0

    .line 346
    iget v1, p0, Lcom/foobnix/mobi/parser/MobiParser;->firstImageIndex:I

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/foobnix/mobi/parser/MobiParser;->getRecordByIndex(I)[B

    move-result-object v0

    return-object v0

    .line 348
    :cond_1
    iget v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->firstImageIndex:I

    :goto_0
    iget v1, p0, Lcom/foobnix/mobi/parser/MobiParser;->lastContentIndex:I

    if-ge v0, v1, :cond_3

    .line 349
    invoke-virtual {p0, v0}, Lcom/foobnix/mobi/parser/MobiParser;->getRecordByIndex(I)[B

    move-result-object v1

    const/4 v2, 0x0

    .line 350
    aget-byte v2, v1, v2

    const/16 v3, 0xff

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_2

    const/4 v2, 0x1

    aget-byte v2, v1, v2

    and-int/2addr v2, v3

    const/16 v3, 0xd8

    if-ne v2, v3, :cond_2

    return-object v1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 2

    .line 327
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->exth:Lcom/foobnix/mobi/parser/MobiParser$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0x67

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 331
    :cond_0
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method public getHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation

    .line 335
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->exth:Lcom/foobnix/mobi/parser/MobiParser$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->headers:Ljava/util/Map;

    return-object v0
.end method

.method public getIsbn()Ljava/lang/String;
    .locals 2

    .line 299
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->exth:Lcom/foobnix/mobi/parser/MobiParser$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0x68

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 303
    :cond_0
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 2

    .line 319
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->exth:Lcom/foobnix/mobi/parser/MobiParser$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0x20c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 323
    :cond_0
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method public getLocale()Ljava/lang/String;
    .locals 1

    .line 269
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->locale:Ljava/lang/String;

    return-object v0
.end method

.method public getPublishDate()Ljava/lang/String;
    .locals 2

    .line 307
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->exth:Lcom/foobnix/mobi/parser/MobiParser$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0x6a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 311
    :cond_0
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method public getPublisher()Ljava/lang/String;
    .locals 2

    .line 291
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->exth:Lcom/foobnix/mobi/parser/MobiParser$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0x65

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 295
    :cond_0
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method public getRecordByIndex(I)[B
    .locals 3

    .line 359
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->recordsOffset:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 363
    :cond_0
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->recordsOffset:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 364
    iget-object v1, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    array-length v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    add-int/lit8 p1, p1, 0x1

    .line 365
    iget-object v2, p0, Lcom/foobnix/mobi/parser/MobiParser;->recordsOffset:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge p1, v2, :cond_1

    .line 366
    iget-object v1, p0, Lcom/foobnix/mobi/parser/MobiParser;->recordsOffset:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/lang/Integer;

    .line 369
    :cond_1
    iget-object p1, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    return-object p1
.end method

.method public getSubject()Ljava/lang/String;
    .locals 2

    .line 282
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->exth:Lcom/foobnix/mobi/parser/MobiParser$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0x69

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 286
    :cond_0
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method public getTextContent()Ljava/lang/String;
    .locals 7

    .line 192
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 193
    iget v1, p0, Lcom/foobnix/mobi/parser/MobiParser;->firstContentIndex:I

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 194
    iput v2, p0, Lcom/foobnix/mobi/parser/MobiParser;->firstContentIndex:I

    .line 196
    :cond_0
    iget v1, p0, Lcom/foobnix/mobi/parser/MobiParser;->firstContentIndex:I

    :cond_1
    :goto_0
    iget v3, p0, Lcom/foobnix/mobi/parser/MobiParser;->lastContentIndex:I

    sub-int/2addr v3, v2

    if-ge v1, v3, :cond_7

    iget v3, p0, Lcom/foobnix/mobi/parser/MobiParser;->firstImageIndex:I

    if-ge v1, v3, :cond_7

    .line 197
    iget-object v3, p0, Lcom/foobnix/mobi/parser/MobiParser;->recordsOffset:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 198
    iget-object v4, p0, Lcom/foobnix/mobi/parser/MobiParser;->recordsOffset:Ljava/util/List;

    add-int/lit8 v1, v1, 0x1

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 199
    iget-object v5, p0, Lcom/foobnix/mobi/parser/MobiParser;->raw:[B

    invoke-static {v5, v3, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    .line 202
    iget v4, p0, Lcom/foobnix/mobi/parser/MobiParser;->commpression:I

    sget v5, Lcom/foobnix/mobi/parser/MobiParser;->COMPRESSION_PalmDOC:I

    if-ne v4, v5, :cond_2

    .line 203
    invoke-static {v3}, Lcom/foobnix/mobi/parser/MobiParser;->lz77([B)[B

    move-result-object v3

    goto :goto_1

    .line 204
    :cond_2
    sget v5, Lcom/foobnix/mobi/parser/MobiParser;->COMPRESSION_NONE:I

    if-ne v4, v5, :cond_3

    goto :goto_1

    .line 206
    :cond_3
    sget v5, Lcom/foobnix/mobi/parser/MobiParser;->COMPRESSION_HUFF:I

    if-ne v4, v5, :cond_4

    goto :goto_1

    .line 214
    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Compression not supported "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/foobnix/mobi/parser/MobiParser;->commpression:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    :goto_1
    const/4 v4, 0x4

    const/4 v5, 0x0

    .line 217
    invoke-static {v3, v5, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    .line 218
    iget-object v6, p0, Lcom/foobnix/mobi/parser/MobiParser;->INDX:[B

    invoke-static {v6, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_0

    .line 222
    :cond_5
    :goto_2
    array-length v4, v3

    if-ge v5, v4, :cond_1

    .line 223
    aget-byte v4, v3, v5

    if-eqz v4, :cond_6

    .line 224
    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 230
    :cond_7
    :try_start_0
    iget-object v1, p0, Lcom/foobnix/mobi/parser/MobiParser;->encoding:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 232
    :catch_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 265
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser;->fullName:Ljava/lang/String;

    return-object v0
.end method

.method public indexOf([B[B)I
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    .line 124
    :goto_0
    array-length v2, p1

    array-length v3, p2

    sub-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x1

    if-ge v1, v2, :cond_2

    move v2, v0

    .line 126
    :goto_1
    array-length v3, p2

    if-ge v2, v3, :cond_1

    add-int v3, v1, v2

    .line 127
    aget-byte v3, p1, v3

    aget-byte v4, p2, v2

    if-eq v3, v4, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return v1

    :cond_2
    const/4 p1, -0x1

    return p1
.end method
