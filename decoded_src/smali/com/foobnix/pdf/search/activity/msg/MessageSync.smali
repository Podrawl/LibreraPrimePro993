.class public Lcom/foobnix/pdf/search/activity/msg/MessageSync;
.super Ljava/lang/Object;
.source "MessageSync.java"


# static fields
.field public static STATE_BAD_AUTH:I = 0x3

.field public static STATE_FAILE:I = 0x2

.field public static STATE_SUCCESS:I = 0x0

.field public static STATE_VISIBLE:I = 0x1


# instance fields
.field public state:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput p1, p0, Lcom/foobnix/pdf/search/activity/msg/MessageSync;->state:I

    return-void
.end method
