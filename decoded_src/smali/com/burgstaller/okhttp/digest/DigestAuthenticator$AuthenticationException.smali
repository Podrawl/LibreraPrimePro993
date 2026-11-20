.class Lcom/burgstaller/okhttp/digest/DigestAuthenticator$AuthenticationException;
.super Ljava/io/IOException;
.source "DigestAuthenticator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/burgstaller/okhttp/digest/DigestAuthenticator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AuthenticationException"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field final synthetic this$0:Lcom/burgstaller/okhttp/digest/DigestAuthenticator;


# direct methods
.method public constructor <init>(Lcom/burgstaller/okhttp/digest/DigestAuthenticator;Ljava/lang/String;)V
    .locals 0

    .line 559
    iput-object p1, p0, Lcom/burgstaller/okhttp/digest/DigestAuthenticator$AuthenticationException;->this$0:Lcom/burgstaller/okhttp/digest/DigestAuthenticator;

    .line 560
    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/burgstaller/okhttp/digest/DigestAuthenticator;Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 0

    .line 563
    iput-object p1, p0, Lcom/burgstaller/okhttp/digest/DigestAuthenticator$AuthenticationException;->this$0:Lcom/burgstaller/okhttp/digest/DigestAuthenticator;

    .line 564
    invoke-direct {p0, p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
