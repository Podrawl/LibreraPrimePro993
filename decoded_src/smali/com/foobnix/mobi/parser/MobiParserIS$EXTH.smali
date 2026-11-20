.class public Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;
.super Ljava/lang/Object;
.source "MobiParserIS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/mobi/parser/MobiParserIS;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "EXTH"
.end annotation


# instance fields
.field public count:I

.field public headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field public identifier:Ljava/lang/String;

.field public len:I

.field final synthetic this$0:Lcom/foobnix/mobi/parser/MobiParserIS;


# direct methods
.method public constructor <init>(Lcom/foobnix/mobi/parser/MobiParserIS;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 39
    iput-object p1, p0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->this$0:Lcom/foobnix/mobi/parser/MobiParserIS;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->headers:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public parse(Ljava/io/InputStream;)Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->this$0:Lcom/foobnix/mobi/parser/MobiParserIS;

    const-string v1, "EXTH"

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->indexOf(Ljava/io/InputStream;[B)I

    move-result v0

    const/4 v1, 0x4

    .line 47
    invoke-static {p1, v0, v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->asString(Ljava/io/InputStream;II)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->identifier:Ljava/lang/String;

    add-int/lit8 v2, v0, 0x4

    .line 48
    invoke-static {p1, v2, v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt(Ljava/io/InputStream;II)I

    move-result v2

    iput v2, p0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->len:I

    add-int/lit8 v2, v0, 0x8

    .line 49
    invoke-static {p1, v2, v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt(Ljava/io/InputStream;II)I

    move-result v2

    iput v2, p0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->count:I

    add-int/lit8 v0, v0, 0xc

    const/4 v2, 0x0

    .line 53
    :goto_0
    iget v3, p0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->count:I

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_0

    .line 54
    invoke-static {p1, v0, v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt(Ljava/io/InputStream;II)I

    move-result v3

    add-int/lit8 v4, v0, 0x4

    .line 55
    invoke-static {p1, v4, v1}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt(Ljava/io/InputStream;II)I

    move-result v4

    add-int/lit8 v5, v0, 0x8

    int-to-long v5, v5

    add-int/lit8 v7, v4, -0x8

    .line 56
    invoke-static {p1, v5, v6, v7}, Lcom/foobnix/mobi/parser/MobiParserIS;->copyOfRange(Ljava/io/InputStream;JI)[B

    move-result-object v5

    add-int/2addr v0, v4

    .line 58
    iget-object v4, p0, Lcom/foobnix/mobi/parser/MobiParserIS$EXTH;->headers:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method
