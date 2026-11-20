.class public Lcom/foobnix/opds/OpdsItem;
.super Ljava/lang/Object;
.source "OpdsItem.java"


# instance fields
.field public homeUrl:Ljava/lang/String;

.field public logo:Ljava/lang/String;

.field public subtitle:Ljava/lang/String;

.field public title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/foobnix/opds/OpdsItem;->homeUrl:Ljava/lang/String;

    .line 16
    iput-object p2, p0, Lcom/foobnix/opds/OpdsItem;->title:Ljava/lang/String;

    .line 17
    iput-object p3, p0, Lcom/foobnix/opds/OpdsItem;->subtitle:Ljava/lang/String;

    .line 18
    iput-object p4, p0, Lcom/foobnix/opds/OpdsItem;->logo:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public fromJSON(Ljava/lang/String;)Lcom/foobnix/opds/OpdsItem;
    .locals 4

    .line 38
    :try_start_0
    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-direct {v0, p1}, Lorg/librera/LinkedJSONObject;-><init>(Ljava/lang/String;)V

    .line 40
    const-string p1, "homeUrl"

    invoke-virtual {v0, p1}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 41
    const-string v1, "title"

    invoke-virtual {v0, v1}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 42
    const-string v2, "subtitle"

    invoke-virtual {v0, v2}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 43
    const-string v3, "logo"

    invoke-virtual {v0, v3}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 45
    new-instance v3, Lcom/foobnix/opds/OpdsItem;

    invoke-direct {v3, p1, v1, v2, v0}, Lcom/foobnix/opds/OpdsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 47
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public toJSON()Lorg/librera/LinkedJSONObject;
    .locals 3

    .line 24
    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-direct {v0}, Lorg/librera/LinkedJSONObject;-><init>()V

    .line 26
    :try_start_0
    const-string v1, "homeUrl"

    iget-object v2, p0, Lcom/foobnix/opds/OpdsItem;->homeUrl:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 27
    const-string v1, "title"

    iget-object v2, p0, Lcom/foobnix/opds/OpdsItem;->title:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 28
    const-string v1, "subtitle"

    iget-object v2, p0, Lcom/foobnix/opds/OpdsItem;->subtitle:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 29
    const-string v1, "logo"

    iget-object v2, p0, Lcom/foobnix/opds/OpdsItem;->logo:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    const/4 v2, 0x0

    .line 31
    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0
.end method
