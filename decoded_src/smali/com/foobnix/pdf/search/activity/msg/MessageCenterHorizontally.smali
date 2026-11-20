.class public Lcom/foobnix/pdf/search/activity/msg/MessageCenterHorizontally;
.super Ljava/lang/Object;
.source "MessageCenterHorizontally.java"


# instance fields
.field private final page:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput p1, p0, Lcom/foobnix/pdf/search/activity/msg/MessageCenterHorizontally;->page:I

    return-void
.end method


# virtual methods
.method public getPage()I
    .locals 1

    .line 12
    iget v0, p0, Lcom/foobnix/pdf/search/activity/msg/MessageCenterHorizontally;->page:I

    return v0
.end method
