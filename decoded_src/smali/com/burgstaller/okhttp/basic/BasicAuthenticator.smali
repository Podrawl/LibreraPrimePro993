.class public Lcom/burgstaller/okhttp/basic/BasicAuthenticator;
.super Ljava/lang/Object;
.source "BasicAuthenticator.java"

# interfaces
.implements Lcom/burgstaller/okhttp/digest/CachingAuthenticator;


# instance fields
.field private final credentialCharset:Ljava/nio/charset/Charset;

.field private final credentials:Lcom/burgstaller/okhttp/digest/Credentials;

.field private proxy:Z


# direct methods
.method public constructor <init>(Lcom/burgstaller/okhttp/digest/Credentials;)V
    .locals 1

    .line 30
    sget-object v0, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {p0, p1, v0}, Lcom/burgstaller/okhttp/basic/BasicAuthenticator;-><init>(Lcom/burgstaller/okhttp/digest/Credentials;Ljava/nio/charset/Charset;)V

    return-void
.end method

.method public constructor <init>(Lcom/burgstaller/okhttp/digest/Credentials;Ljava/nio/charset/Charset;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/burgstaller/okhttp/basic/BasicAuthenticator;->credentials:Lcom/burgstaller/okhttp/digest/Credentials;

    if-eqz p2, :cond_0

    goto :goto_0

    .line 26
    :cond_0
    sget-object p2, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    :goto_0
    iput-object p2, p0, Lcom/burgstaller/okhttp/basic/BasicAuthenticator;->credentialCharset:Ljava/nio/charset/Charset;

    return-void
.end method

.method private authFromRequest(Lokhttp3/Request;)Lokhttp3/Request;
    .locals 4

    .line 42
    iget-boolean v0, p0, Lcom/burgstaller/okhttp/basic/BasicAuthenticator;->proxy:Z

    if-eqz v0, :cond_0

    const-string v0, "Proxy-Authorization"

    goto :goto_0

    :cond_0
    const-string v0, "Authorization"

    .line 44
    :goto_0
    invoke-virtual {p1, v0}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 45
    const-string v2, "Basic"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 46
    invoke-static {}, Lokhttp3/internal/platform/Platform;->get()Lokhttp3/internal/platform/Platform;

    move-result-object p1

    const-string v0, "Previous basic authentication failed, returning null"

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lokhttp3/internal/platform/Platform;->log(Ljava/lang/String;ILjava/lang/Throwable;)V

    return-object v2

    .line 49
    :cond_1
    iget-object v1, p0, Lcom/burgstaller/okhttp/basic/BasicAuthenticator;->credentials:Lcom/burgstaller/okhttp/digest/Credentials;

    invoke-virtual {v1}, Lcom/burgstaller/okhttp/digest/Credentials;->getUserName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/burgstaller/okhttp/basic/BasicAuthenticator;->credentials:Lcom/burgstaller/okhttp/digest/Credentials;

    invoke-virtual {v2}, Lcom/burgstaller/okhttp/digest/Credentials;->getPassword()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/burgstaller/okhttp/basic/BasicAuthenticator;->credentialCharset:Ljava/nio/charset/Charset;

    invoke-static {v1, v2, v3}, Lokhttp3/Credentials;->basic(Ljava/lang/String;Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v1

    .line 50
    invoke-virtual {p1}, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;

    move-result-object p1

    .line 51
    invoke-virtual {p1, v0, v1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 52
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public authenticate(Lokhttp3/Route;Lokhttp3/Response;)Lokhttp3/Request;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    invoke-virtual {p2}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object p1

    .line 36
    invoke-virtual {p2}, Lokhttp3/Response;->code()I

    move-result p2

    const/16 v0, 0x197

    if-ne p2, v0, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-boolean p2, p0, Lcom/burgstaller/okhttp/basic/BasicAuthenticator;->proxy:Z

    .line 37
    invoke-direct {p0, p1}, Lcom/burgstaller/okhttp/basic/BasicAuthenticator;->authFromRequest(Lokhttp3/Request;)Lokhttp3/Request;

    move-result-object p1

    return-object p1
.end method

.method public authenticateWithState(Lokhttp3/Route;Lokhttp3/Request;)Lokhttp3/Request;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    invoke-direct {p0, p2}, Lcom/burgstaller/okhttp/basic/BasicAuthenticator;->authFromRequest(Lokhttp3/Request;)Lokhttp3/Request;

    move-result-object p1

    return-object p1
.end method
