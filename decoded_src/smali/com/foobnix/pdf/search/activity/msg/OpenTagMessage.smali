.class public Lcom/foobnix/pdf/search/activity/msg/OpenTagMessage;
.super Ljava/lang/Object;
.source "OpenTagMessage.java"


# instance fields
.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    const-string v0, "("

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 10
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 12
    :cond_0
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/msg/OpenTagMessage;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getTagName()Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/msg/OpenTagMessage;->name:Ljava/lang/String;

    return-object v0
.end method
