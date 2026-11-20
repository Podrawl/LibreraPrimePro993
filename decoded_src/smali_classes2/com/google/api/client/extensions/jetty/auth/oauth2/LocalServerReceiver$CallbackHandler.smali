.class Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;
.super Ljava/lang/Object;
.source "LocalServerReceiver.java"

# interfaces
.implements Lcom/sun/net/httpserver/HttpHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CallbackHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;


# direct methods
.method constructor <init>(Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;)V
    .locals 0

    .line 270
    iput-object p1, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;->this$0:Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private queryToMap(Ljava/lang/String;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 303
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-eqz p1, :cond_1

    .line 305
    const-string v1, "&"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p1, v3

    .line 306
    const-string v5, "="

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 307
    array-length v5, v4

    const/4 v6, 0x1

    if-le v5, v6, :cond_0

    .line 308
    aget-object v5, v4, v2

    aget-object v4, v4, v6

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 310
    :cond_0
    aget-object v4, v4, v2

    const-string v5, ""

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private writeLandingHtml(Lcom/sun/net/httpserver/HttpExchange;Lcom/sun/net/httpserver/Headers;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 318
    invoke-virtual {p1}, Lcom/sun/net/httpserver/HttpExchange;->getResponseBody()Ljava/io/OutputStream;

    move-result-object v0

    const/16 v1, 0xc8

    const-wide/16 v2, 0x0

    .line 319
    :try_start_0
    invoke-virtual {p1, v1, v2, v3}, Lcom/sun/net/httpserver/HttpExchange;->sendResponseHeaders(IJ)V

    .line 320
    const-string p1, "ContentType"

    const-string v1, "text/html"

    invoke-virtual {p2, p1, v1}, Lcom/sun/net/httpserver/Headers;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    new-instance p1, Ljava/io/OutputStreamWriter;

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, v0, p2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    .line 323
    const-string p2, "<html>"

    invoke-virtual {p1, p2}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 324
    const-string p2, "<head><title>OAuth 2.0 Authentication Token Received</title></head>"

    invoke-virtual {p1, p2}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 325
    const-string p2, "<body>"

    invoke-virtual {p1, p2}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 326
    const-string p2, "Received verification code. You may now close this window."

    invoke-virtual {p1, p2}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 327
    const-string p2, "</body>"

    invoke-virtual {p1, p2}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 328
    const-string p2, "</html>\n"

    invoke-virtual {p1, p2}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 329
    invoke-virtual {p1}, Ljava/io/OutputStreamWriter;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 330
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 318
    :try_start_1
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p2

    if-eqz v0, :cond_1

    .line 330
    :try_start_2
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p2
.end method


# virtual methods
.method public handle(Lcom/sun/net/httpserver/HttpExchange;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 275
    iget-object v0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;->this$0:Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;

    invoke-static {v0}, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->access$000(Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/sun/net/httpserver/HttpExchange;->getRequestURI()Ljava/net/URI;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 282
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lcom/sun/net/httpserver/HttpExchange;->getRequestURI()Ljava/net/URI;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URI;->getQuery()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;->queryToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 283
    iget-object v1, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;->this$0:Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;

    const-string v2, "error"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v1, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->error:Ljava/lang/String;

    .line 284
    iget-object v1, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;->this$0:Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;

    const-string v2, "code"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->code:Ljava/lang/String;

    .line 286
    invoke-virtual {p1}, Lcom/sun/net/httpserver/HttpExchange;->getResponseHeaders()Lcom/sun/net/httpserver/Headers;

    move-result-object v0

    .line 287
    iget-object v1, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;->this$0:Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;

    iget-object v1, v1, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->error:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, -0x1

    const/16 v4, 0x12e

    const-string v5, "Location"

    if-nez v1, :cond_1

    :try_start_1
    iget-object v1, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;->this$0:Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;

    invoke-static {v1}, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->access$100(Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 288
    iget-object v1, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;->this$0:Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;

    invoke-static {v1}, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->access$100(Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v5, v1}, Lcom/sun/net/httpserver/Headers;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    invoke-virtual {p1, v4, v2, v3}, Lcom/sun/net/httpserver/HttpExchange;->sendResponseHeaders(IJ)V

    goto :goto_0

    .line 290
    :cond_1
    iget-object v1, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;->this$0:Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;

    iget-object v1, v1, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->error:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;->this$0:Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;

    invoke-static {v1}, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->access$200(Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 291
    iget-object v1, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;->this$0:Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;

    invoke-static {v1}, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->access$200(Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v5, v1}, Lcom/sun/net/httpserver/Headers;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    invoke-virtual {p1, v4, v2, v3}, Lcom/sun/net/httpserver/HttpExchange;->sendResponseHeaders(IJ)V

    goto :goto_0

    .line 294
    :cond_2
    invoke-direct {p0, p1, v0}, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;->writeLandingHtml(Lcom/sun/net/httpserver/HttpExchange;Lcom/sun/net/httpserver/Headers;)V

    .line 296
    :goto_0
    invoke-virtual {p1}, Lcom/sun/net/httpserver/HttpExchange;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 298
    iget-object p1, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;->this$0:Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;

    iget-object p1, p1, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->waitUnlessSignaled:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;->this$0:Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;

    iget-object v0, v0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->waitUnlessSignaled:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 299
    throw p1
.end method
