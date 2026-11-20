.class public Lcom/foobnix/ui2/TagMeta;
.super Ljava/lang/Object;
.source "TagMeta.java"


# instance fields
.field public count:I

.field public id:Ljava/lang/String;

.field public name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lcom/foobnix/ui2/TagMeta;->id:Ljava/lang/String;

    .line 10
    iput-object p1, p0, Lcom/foobnix/ui2/TagMeta;->name:Ljava/lang/String;

    return-void
.end method
