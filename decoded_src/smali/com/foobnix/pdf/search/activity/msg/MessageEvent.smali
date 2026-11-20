.class public Lcom/foobnix/pdf/search/activity/msg/MessageEvent;
.super Ljava/lang/Object;
.source "MessageEvent.java"


# static fields
.field public static final LOAD_TEXT_FOR_THIS_PAGE:Ljava/lang/String; = "LOAD_TEST_FOR_PAGE"

.field public static final MESSAGE_AUTO_SCROLL:Ljava/lang/String; = "MESSAGE_AUTO_SCROLL"

.field public static final MESSAGE_CLOSE_BOOK:Ljava/lang/String; = "MESSAGE_CLOSE_BOOK"

.field public static final MESSAGE_CLOSE_BOOK_APP:Ljava/lang/String; = "MESSAGE_CLOSE_BOOK_APP"

.field public static final MESSAGE_DOUBLE_TAP:Ljava/lang/String; = "MESSAGE_DOUBLE_TAP"

.field public static final MESSAGE_GOTO_PAGE_BY_LINK:Ljava/lang/String; = "MESSAGE_GOTO_PAGE_BY_LINK"

.field public static final MESSAGE_GOTO_PAGE_SWIPE:Ljava/lang/String; = "MESSAGE_GOTO_PAGE_SWIPE"

.field public static final MESSAGE_PERFORM_CLICK:Ljava/lang/String; = "MESSAGE_PERFORM_CLICK"

.field public static final MESSAGE_PLAY_PAUSE:Ljava/lang/String; = "MESSAGE_PLAY_PAUSE"

.field public static final MESSAGE_SELECTED_TEXT:Ljava/lang/String; = "MESSAGE_SELECT_TEXT"

.field public static final MESSAGE_SHARE_PAGE:Ljava/lang/String; = "MESSAGE_SHARE_PAGE"


# instance fields
.field private body:Ljava/lang/String;

.field private msgType:Ljava/lang/String;

.field private page:I

.field private x:F

.field private y:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const-string v0, ""

    iput-object v0, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->msgType:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->msgType:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;FF)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->msgType:Ljava/lang/String;

    .line 44
    iput p2, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->x:F

    .line 45
    iput p3, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->y:F

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->msgType:Ljava/lang/String;

    .line 28
    iput p2, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->page:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->msgType:Ljava/lang/String;

    .line 33
    iput p2, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->page:I

    .line 34
    iput-object p3, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->body:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->msgType:Ljava/lang/String;

    .line 39
    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->body:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getBody()Ljava/lang/String;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->body:Ljava/lang/String;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->msgType:Ljava/lang/String;

    return-object v0
.end method

.method public getPage()I
    .locals 1

    .line 61
    iget v0, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->page:I

    return v0
.end method

.method public getX()F
    .locals 1

    .line 69
    iget v0, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->x:F

    return v0
.end method

.method public getY()F
    .locals 1

    .line 77
    iget v0, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->y:F

    return v0
.end method

.method public setBody(Ljava/lang/String;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->body:Ljava/lang/String;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->msgType:Ljava/lang/String;

    return-void
.end method

.method public setPage(I)V
    .locals 0

    .line 65
    iput p1, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->page:I

    return-void
.end method

.method public setX(F)V
    .locals 0

    .line 73
    iput p1, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->x:F

    return-void
.end method

.method public setY(F)V
    .locals 0

    .line 81
    iput p1, p0, Lcom/foobnix/pdf/search/activity/msg/MessageEvent;->y:F

    return-void
.end method
