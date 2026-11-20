.class public Lcom/foobnix/pdf/search/activity/msg/MovePageAction;
.super Ljava/lang/Object;
.source "MovePageAction.java"


# static fields
.field public static CENTER:I = 0x7

.field public static DOWN:I = 0x4

.field public static LEFT:I = 0x1

.field public static RIGHT:I = 0x2

.field public static UP:I = 0x3

.field public static ZOOM_MINUS:I = 0x6

.field public static ZOOM_PLUS:I = 0x5


# instance fields
.field private final action:I

.field private page:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput p1, p0, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->action:I

    .line 19
    iput p2, p0, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->page:I

    return-void
.end method


# virtual methods
.method public getAction()I
    .locals 1

    .line 23
    iget v0, p0, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->action:I

    return v0
.end method

.method public getPage()I
    .locals 1

    .line 27
    iget v0, p0, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->page:I

    return v0
.end method
