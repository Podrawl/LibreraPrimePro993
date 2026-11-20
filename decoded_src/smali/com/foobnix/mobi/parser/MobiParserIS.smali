.class public Lcom/foobnix/mobi/parser/MobiParserIS;
.super Ljava/lang/Object;
.source "MobiParserIS.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;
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

.field private encoding:Ljava/lang/String;

.field public exth:Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;

.field private firstContentIndex:I

.field public firstImageIndex:I

.field public fullName:Ljava/lang/String;

.field public lastContentIndex:I

.field public locale:Ljava/lang/String;

.field public mobiType:I

.field public name:Ljava/lang/String;

.field public raw:Ljava/io/InputStream;

.field public raw1:Ljava/io/InputStream;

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

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->recordsOffset:Ljava/util/List;

    .line 31
    new-instance v0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;

    invoke-direct {v0, p0}, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;-><init>(Lcom/foobnix/mobi/parser/MobiParserIS;)V

    iput-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->exth:Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;

    .line 215
    const-string v0, "INDX"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->INDX:[B

    .line 163
    iput-object p1, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw1:Ljava/io/InputStream;

    .line 164
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    const/16 p1, 0x4000

    .line 165
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->mark(I)V

    .line 166
    iput-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    const/16 p1, 0x20

    const/4 v1, 0x0

    .line 168
    invoke-static {v0, v1, p1}, Lcom/foobnix/mobi/parser/MobiParserIS;->asString(Ljava/io/InputStream;II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->name:Ljava/lang/String;

    .line 170
    iget-object p1, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    const/16 v2, 0x4c

    const/4 v3, 0x2

    invoke-static {p1, v2, v3}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt(Ljava/io/InputStream;II)I

    move-result p1

    iput p1, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->recordsCount:I

    const/16 p1, 0x4e

    move v2, p1

    .line 172
    :goto_0
    iget v4, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->recordsCount:I

    mul-int/lit8 v4, v4, 0x8

    add-int/2addr v4, p1

    const/4 v5, 0x4

    if-ge v2, v4, :cond_0

    .line 173
    invoke-static {v0, v2, v5}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt(Ljava/io/InputStream;II)I

    move-result v4

    .line 174
    iget-object v5, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->recordsOffset:Ljava/util/List;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x8

    goto :goto_0

    .line 176
    :cond_0
    iget-object p1, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->recordsOffset:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 178
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    invoke-static {v0, p1, v3}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt(Ljava/io/InputStream;II)I

    move-result v0

    iput v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->commpression:I

    .line 179
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    add-int/lit8 v2, p1, 0x4

    invoke-static {v0, v2, v5}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt(Ljava/io/InputStream;II)I

    move-result v0

    iput v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->bookSize:I

    .line 181
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    add-int/lit8 v2, p1, 0xc

    invoke-static {v0, v2, v3}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt(Ljava/io/InputStream;II)I

    move-result v0

    .line 183
    iget-object v2, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    add-int/lit8 v4, p1, 0x18

    invoke-static {v2, v4, v5}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt(Ljava/io/InputStream;II)I

    move-result v2

    iput v2, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->mobiType:I

    .line 184
    iget-object v2, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    add-int/lit8 v4, p1, 0x1c

    invoke-static {v2, v4, v5}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt(Ljava/io/InputStream;II)I

    move-result v2

    const/16 v4, 0x4e4

    if-ne v2, v4, :cond_1

    const-string/jumbo v2, "windows-1252"

    goto :goto_1

    :cond_1
    const-string v2, "UTF-8"

    :goto_1
    iput-object v2, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->encoding:Ljava/lang/String;

    .line 189
    iget-object v2, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    add-int/lit8 v4, p1, 0x54

    invoke-static {v2, v4, v5}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt(Ljava/io/InputStream;II)I

    move-result v2

    .line 190
    iget-object v4, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    add-int/lit8 v6, p1, 0x58

    invoke-static {v4, v6, v5}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt(Ljava/io/InputStream;II)I

    move-result v4

    .line 191
    iget-object v6, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    add-int/2addr v2, p1

    invoke-static {v6, v2, v4}, Lcom/foobnix/mobi/parser/MobiParserIS;->asString(Ljava/io/InputStream;II)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->fullName:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 193
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "(DRM) "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->fullName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->fullName:Ljava/lang/String;

    .line 196
    :cond_2
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    add-int/lit8 v2, p1, 0x5c

    invoke-static {v0, v2, v5}, Lcom/foobnix/mobi/parser/MobiParserIS;->asString(Ljava/io/InputStream;II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->locale:Ljava/lang/String;

    .line 205
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    add-int/lit8 v2, p1, 0x6c

    invoke-static {v0, v2, v5}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt(Ljava/io/InputStream;II)I

    move-result v0

    iput v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->firstImageIndex:I

    .line 206
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    add-int/lit16 v2, p1, 0x80

    invoke-static {v0, v2, v5}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt(Ljava/io/InputStream;II)I

    move-result v0

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    .line 207
    :cond_3
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    add-int/lit16 v2, p1, 0xc0

    invoke-static {v0, v2, v3}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt(Ljava/io/InputStream;II)I

    move-result v0

    iput v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->firstContentIndex:I

    .line 208
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    add-int/lit16 p1, p1, 0xc2

    invoke-static {v0, p1, v3}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt(Ljava/io/InputStream;II)I

    move-result p1

    iput p1, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->lastContentIndex:I

    if-eqz v1, :cond_4

    .line 211
    new-instance p1, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;

    invoke-direct {p1, p0}, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;-><init>(Lcom/foobnix/mobi/parser/MobiParserIS;)V

    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    invoke-virtual {p1, v0}, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->parse(Ljava/io/InputStream;)Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->exth:Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;

    :cond_4
    return-void
.end method

.method public static asInt(Ljava/io/InputStream;II)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    .line 100
    new-array p2, p2, [B

    int-to-long v0, p1

    .line 101
    invoke-static {p0, v0, v1}, Lcom/foobnix/mobi/parser/IOUtils;->skip(Ljava/io/InputStream;J)J

    .line 102
    invoke-static {p0, p2}, Lcom/foobnix/mobi/parser/IOUtils;->readFully(Ljava/io/InputStream;[B)I

    .line 103
    invoke-static {p2}, Lcom/foobnix/mobi/parser/MobiParserIS;->byteArrayToInt([B)I

    move-result p0

    return p0
.end method

.method public static asInt_LITTLE_ENDIAN(Ljava/io/InputStream;II)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 107
    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    .line 108
    new-array p2, p2, [B

    int-to-long v0, p1

    .line 109
    invoke-static {p0, v0, v1}, Lcom/foobnix/mobi/parser/IOUtils;->skip(Ljava/io/InputStream;J)J

    .line 110
    invoke-static {p0, p2}, Lcom/foobnix/mobi/parser/IOUtils;->readFully(Ljava/io/InputStream;[B)I

    const/4 p0, 0x0

    .line 111
    sget-object p1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-static {p2, p0, p1}, Lcom/foobnix/mobi/parser/MobiParserIS;->peekInt([BILjava/nio/ByteOrder;)I

    move-result p0

    return p0
.end method

.method public static asString(Ljava/io/InputStream;II)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    .line 92
    new-array p2, p2, [B

    int-to-long v0, p1

    .line 93
    invoke-static {p0, v0, v1}, Lcom/foobnix/mobi/parser/IOUtils;->skip(Ljava/io/InputStream;J)J

    .line 94
    invoke-static {p0, p2}, Lcom/foobnix/mobi/parser/IOUtils;->readFully(Ljava/io/InputStream;[B)I

    .line 95
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, p2}, Ljava/lang/String;-><init>([B)V

    return-object p0
.end method

.method public static byteArrayToInt([B)I
    .locals 4

    .line 69
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_0

    shl-int/lit8 v2, v2, 0x8

    .line 71
    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v2
.end method

.method public static copyOfRange(Ljava/io/InputStream;JI)[B
    .locals 0

    .line 118
    :try_start_0
    new-array p3, p3, [B

    .line 119
    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    .line 120
    invoke-static {p0, p1, p2}, Lcom/foobnix/mobi/parser/IOUtils;->skip(Ljava/io/InputStream;J)J

    .line 121
    invoke-static {p0, p3}, Lcom/foobnix/mobi/parser/IOUtils;->readFully(Ljava/io/InputStream;[B)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p3

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    .line 124
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static peekInt([BILjava/nio/ByteOrder;)I
    .locals 2

    .line 77
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    if-ne p2, v0, :cond_0

    add-int/lit8 p2, p1, 0x1

    .line 78
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    add-int/lit8 v1, p1, 0x2

    aget-byte p2, p0, p2

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x10

    or-int/2addr p2, v0

    add-int/lit8 p1, p1, 0x3

    aget-byte v0, p0, v1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr p2, v0

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    :goto_0
    or-int/2addr p0, p2

    return p0

    :cond_0
    add-int/lit8 p2, p1, 0x1

    .line 83
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x2

    aget-byte p2, p0, p2

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p2, v0

    add-int/lit8 p1, p1, 0x3

    aget-byte v0, p0, v1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr p2, v0

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    goto :goto_0
.end method

.method public static toInt([BI)I
    .locals 2

    .line 130
    array-length v0, p0

    const/16 v1, 0xa

    if-ge v0, v1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 133
    :cond_0
    array-length v0, p0

    sub-int/2addr v0, p1

    aget-byte p0, p0, v0

    and-int/lit16 p0, p0, 0xff

    return p0
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 155
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw1:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 156
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 158
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public getAuthor()Ljava/lang/String;
    .locals 2

    .line 254
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->exth:Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0x64

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 258
    :cond_0
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method public getBookSize()I
    .locals 1

    .line 294
    iget v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->bookSize:I

    return v0
.end method

.method public getCoverOrThumb()[B
    .locals 4

    .line 318
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->exth:Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0xc9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_0

    .line 320
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->exth:Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0xca

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    :cond_0
    if-eqz v0, :cond_1

    .line 324
    invoke-static {v0}, Lcom/foobnix/mobi/parser/MobiParserIS;->byteArrayToInt([B)I

    move-result v0

    .line 325
    iget v1, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->firstImageIndex:I

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/foobnix/mobi/parser/MobiParserIS;->getRecordByIndex(I)[B

    move-result-object v0

    return-object v0

    .line 327
    :cond_1
    iget v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->firstImageIndex:I

    :goto_0
    iget v1, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->lastContentIndex:I

    const/4 v2, 0x0

    if-ge v0, v1, :cond_4

    .line 328
    invoke-virtual {p0, v0}, Lcom/foobnix/mobi/parser/MobiParserIS;->getRecordByIndex(I)[B

    move-result-object v1

    if-nez v1, :cond_2

    return-object v2

    :cond_2
    const/4 v2, 0x0

    .line 332
    aget-byte v2, v1, v2

    const/16 v3, 0xff

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_3

    const/4 v2, 0x1

    aget-byte v2, v1, v2

    and-int/2addr v2, v3

    const/16 v3, 0xd8

    if-ne v2, v3, :cond_3

    return-object v1

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    return-object v2
.end method

.method public getDescription()Ljava/lang/String;
    .locals 2

    .line 306
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->exth:Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0x67

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 310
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

    .line 314
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->exth:Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->headers:Ljava/util/Map;

    return-object v0
.end method

.method public getIsbn()Ljava/lang/String;
    .locals 2

    .line 278
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->exth:Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0x68

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 282
    :cond_0
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 2

    .line 298
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->exth:Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0x20c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 302
    :cond_0
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method public getLocale()Ljava/lang/String;
    .locals 1

    .line 250
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->locale:Ljava/lang/String;

    return-object v0
.end method

.method public getPublishDate()Ljava/lang/String;
    .locals 2

    .line 286
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->exth:Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0x6a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 290
    :cond_0
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method public getPublisher()Ljava/lang/String;
    .locals 2

    .line 270
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->exth:Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0x65

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 274
    :cond_0
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method public getRecordByIndex(I)[B
    .locals 4

    .line 341
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->recordsOffset:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 345
    :cond_0
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->recordsOffset:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    add-int/lit8 p1, p1, 0x1

    .line 347
    iget-object v1, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->recordsOffset:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_1

    .line 348
    iget-object v1, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->recordsOffset:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sub-int/2addr p1, v1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 351
    :goto_0
    iget-object v1, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->raw:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v2, v0

    invoke-static {v1, v2, v3, p1}, Lcom/foobnix/mobi/parser/MobiParserIS;->copyOfRange(Ljava/io/InputStream;JI)[B

    move-result-object p1

    return-object p1
.end method

.method public getSubject()Ljava/lang/String;
    .locals 2

    .line 262
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->exth:Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;

    iget-object v0, v0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->headers:Ljava/util/Map;

    const/16 v1, 0x69

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 266
    :cond_0
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 246
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS;->fullName:Ljava/lang/String;

    return-object v0
.end method

.method public indexOf(Ljava/io/InputStream;[B)I
    .locals 5

    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 138
    :try_start_0
    invoke-virtual {p1}, Ljava/io/InputStream;->reset()V

    .line 139
    array-length v2, p2

    new-array v2, v2, [B

    move v3, v1

    .line 141
    :goto_0
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-eq v4, v0, :cond_1

    .line 142
    invoke-static {v2, p2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_0

    return v3

    .line 145
    :cond_0
    array-length v4, p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/2addr v3, v4

    goto :goto_0

    :catch_0
    move-exception p1

    .line 148
    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_1
    return v0
.end method
