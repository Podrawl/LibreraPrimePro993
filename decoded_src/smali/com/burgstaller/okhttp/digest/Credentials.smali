.class public Lcom/burgstaller/okhttp/digest/Credentials;
.super Ljava/lang/Object;
.source "Credentials.java"


# instance fields
.field private password:Ljava/lang/String;

.field private userName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 14
    iput-object p1, p0, Lcom/burgstaller/okhttp/digest/Credentials;->userName:Ljava/lang/String;

    .line 15
    iput-object p2, p0, Lcom/burgstaller/okhttp/digest/Credentials;->password:Ljava/lang/String;

    return-void

    .line 12
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "username and password cannot be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/burgstaller/okhttp/digest/Credentials;->password:Ljava/lang/String;

    return-object v0
.end method

.method public getUserName()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/burgstaller/okhttp/digest/Credentials;->userName:Ljava/lang/String;

    return-object v0
.end method

.method public setPassword(Ljava/lang/String;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/burgstaller/okhttp/digest/Credentials;->password:Ljava/lang/String;

    return-void
.end method

.method public setUserName(Ljava/lang/String;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/burgstaller/okhttp/digest/Credentials;->userName:Ljava/lang/String;

    return-void
.end method
