.class Lcom/foobnix/mobi/parser/MobiParser$EXTH;
.super Ljava/lang/Object;
.source "MobiParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/mobi/parser/MobiParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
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

.field final synthetic this$0:Lcom/foobnix/mobi/parser/MobiParser;


# direct methods
.method constructor <init>(Lcom/foobnix/mobi/parser/MobiParser;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 38
    iput-object p1, p0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->this$0:Lcom/foobnix/mobi/parser/MobiParser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->headers:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public parse([B)Lcom/foobnix/mobi/parser/MobiParser$EXTH;
    .locals 6

    .line 45
    iget-object v0, p0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->this$0:Lcom/foobnix/mobi/parser/MobiParser;

    const-string v1, "EXTH"

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/foobnix/mobi/parser/MobiParser;->indexOf([B[B)I

    move-result v0

    const/4 v1, 0x4

    .line 46
    invoke-static {p1, v0, v1}, Lcom/foobnix/mobi/parser/MobiParser;->asString([BII)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->identifier:Ljava/lang/String;

    add-int/lit8 v2, v0, 0x4

    .line 47
    invoke-static {p1, v2, v1}, Lcom/foobnix/mobi/parser/MobiParser;->asInt([BII)I

    move-result v2

    iput v2, p0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->len:I

    add-int/lit8 v2, v0, 0x8

    .line 48
    invoke-static {p1, v2, v1}, Lcom/foobnix/mobi/parser/MobiParser;->asInt([BII)I

    move-result v2

    iput v2, p0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->count:I

    add-int/lit8 v0, v0, 0xc

    const/4 v2, 0x0

    .line 52
    :goto_0
    iget v3, p0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->count:I

    if-ge v2, v3, :cond_0

    .line 53
    invoke-static {p1, v0, v1}, Lcom/foobnix/mobi/parser/MobiParser;->asInt([BII)I

    move-result v3

    add-int/lit8 v4, v0, 0x4

    .line 54
    invoke-static {p1, v4, v1}, Lcom/foobnix/mobi/parser/MobiParser;->asInt([BII)I

    move-result v4

    add-int/lit8 v5, v0, 0x8

    add-int/2addr v0, v4

    .line 55
    invoke-static {p1, v5, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    .line 57
    iget-object v5, p0, Lcom/foobnix/mobi/parser/MobiParser$EXTH;->headers:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v5, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method
