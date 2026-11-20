.class public final Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;
.super Ljava/lang/Object;
.source "LocalServerReceiver.java"

# interfaces
.implements Lcom/google/api/client/extensions/java6/auth/oauth2/VerificationCodeReceiver;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;,
        Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$Builder;
    }
.end annotation


# static fields
.field private static final CALLBACK_PATH:Ljava/lang/String; = "/Callback"

.field private static final LOCALHOST:Ljava/lang/String; = "localhost"


# instance fields
.field private final callbackPath:Ljava/lang/String;

.field code:Ljava/lang/String;

.field error:Ljava/lang/String;

.field private failureLandingPageUrl:Ljava/lang/String;

.field private final host:Ljava/lang/String;

.field private port:I

.field private server:Lcom/sun/net/httpserver/HttpServer;

.field private successLandingPageUrl:Ljava/lang/String;

.field final waitUnlessSignaled:Ljava/util/concurrent/Semaphore;


# direct methods
.method public constructor <init>()V
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 91
    const-string v1, "localhost"

    const/4 v2, -0x1

    const-string v3, "/Callback"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 102
    const-string v3, "/Callback"

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    iput-object v0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->waitUnlessSignaled:Ljava/util/concurrent/Semaphore;

    .line 117
    iput-object p1, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->host:Ljava/lang/String;

    .line 118
    iput p2, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->port:I

    .line 119
    iput-object p3, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->callbackPath:Ljava/lang/String;

    .line 120
    iput-object p4, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->successLandingPageUrl:Ljava/lang/String;

    .line 121
    iput-object p5, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->failureLandingPageUrl:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;)Ljava/lang/String;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->callbackPath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;)Ljava/lang/String;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->successLandingPageUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;)Ljava/lang/String;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->failureLandingPageUrl:Ljava/lang/String;

    return-object p0
.end method

.method private findOpenPort()I
    .locals 3

    .line 145
    :try_start_0
    new-instance v0, Ljava/net/ServerSocket;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/net/ServerSocket;-><init>(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x1

    .line 146
    :try_start_1
    invoke-virtual {v0, v1}, Ljava/net/ServerSocket;->setReuseAddress(Z)V

    .line 147
    invoke-virtual {v0}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 148
    :try_start_2
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return v1

    :catchall_0
    move-exception v1

    .line 145
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v2

    .line 148
    :try_start_4
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    :try_start_5
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v2
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    .line 149
    :catch_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No free TCP/IP port to start embedded HTTP Server on"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getCallbackPath()Ljava/lang/String;
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->callbackPath:Ljava/lang/String;

    return-object v0
.end method

.method public getHost()Ljava/lang/String;
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->host:Ljava/lang/String;

    return-object v0
.end method

.method public getPort()I
    .locals 1

    .line 194
    iget v0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->port:I

    return v0
.end method

.method public getRedirectUri()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    new-instance v0, Ljava/net/InetSocketAddress;

    iget v1, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->port:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->findOpenPort()I

    move-result v1

    :goto_0
    invoke-direct {v0, v1}, Ljava/net/InetSocketAddress;-><init>(I)V

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sun/net/httpserver/HttpServer;->create(Ljava/net/InetSocketAddress;I)Lcom/sun/net/httpserver/HttpServer;

    move-result-object v0

    iput-object v0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->server:Lcom/sun/net/httpserver/HttpServer;

    .line 128
    iget-object v1, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->callbackPath:Ljava/lang/String;

    new-instance v2, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;

    invoke-direct {v2, p0}, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver$CallbackHandler;-><init>(Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;)V

    invoke-virtual {v0, v1, v2}, Lcom/sun/net/httpserver/HttpServer;->createContext(Ljava/lang/String;Lcom/sun/net/httpserver/HttpHandler;)Lcom/sun/net/httpserver/HttpContext;

    .line 129
    iget-object v0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->server:Lcom/sun/net/httpserver/HttpServer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sun/net/httpserver/HttpServer;->setExecutor(Ljava/util/concurrent/Executor;)V

    .line 132
    :try_start_0
    iget-object v0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->server:Lcom/sun/net/httpserver/HttpServer;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpServer;->start()V

    .line 133
    iget-object v0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->server:Lcom/sun/net/httpserver/HttpServer;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpServer;->getAddress()Ljava/net/InetSocketAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v0

    iput v0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->port:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->port:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->callbackPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :catch_0
    move-exception v0

    .line 135
    invoke-static {v0}, Lcom/google/api/client/util/Throwables;->propagateIfPossible(Ljava/lang/Throwable;)V

    .line 136
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public stop()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 173
    iget-object v0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->waitUnlessSignaled:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 174
    iget-object v0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->server:Lcom/sun/net/httpserver/HttpServer;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 176
    :try_start_0
    invoke-virtual {v0, v1}, Lcom/sun/net/httpserver/HttpServer;->stop(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x0

    .line 181
    iput-object v0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->server:Lcom/sun/net/httpserver/HttpServer;

    return-void

    :catch_0
    move-exception v0

    .line 178
    invoke-static {v0}, Lcom/google/api/client/util/Throwables;->propagateIfPossible(Ljava/lang/Throwable;)V

    .line 179
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_0
    return-void
.end method

.method public waitForCode()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    iget-object v0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->waitUnlessSignaled:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->acquireUninterruptibly()V

    .line 165
    iget-object v0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->error:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 168
    iget-object v0, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->code:Ljava/lang/String;

    return-object v0

    .line 166
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "User authorization failed ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/google/api/client/extensions/jetty/auth/oauth2/LocalServerReceiver;->error:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
