.class public final Lcom/burgstaller/okhttp/DefaultProxyCacheKeyProvider;
.super Ljava/lang/Object;
.source "DefaultProxyCacheKeyProvider.java"

# interfaces
.implements Lcom/burgstaller/okhttp/CacheKeyProvider;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/burgstaller/okhttp/CacheKeyProvider<",
        "Ljava/net/Proxy;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public applyToProxy()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public bridge synthetic getCachingKey(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 8
    check-cast p1, Ljava/net/Proxy;

    invoke-virtual {p0, p1}, Lcom/burgstaller/okhttp/DefaultProxyCacheKeyProvider;->getCachingKey(Ljava/net/Proxy;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getCachingKey(Ljava/net/Proxy;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    .line 20
    invoke-virtual {p1}, Ljava/net/Proxy;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
