.class public abstract Lcom/foobnix/sys/DoubleClickListener;
.super Ljava/lang/Object;
.source "DoubleClickListener.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static final DEFAULT_QUALIFICATION_SPAN:J = 0xc8L


# instance fields
.field private doubleClickQualificationSpanInMillis:J

.field private timestampLastClick:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0xc8

    .line 15
    iput-wide v0, p0, Lcom/foobnix/sys/DoubleClickListener;->doubleClickQualificationSpanInMillis:J

    const-wide/16 v0, 0x0

    .line 16
    iput-wide v0, p0, Lcom/foobnix/sys/DoubleClickListener;->timestampLastClick:J

    return-void
.end method

.method public constructor <init>(J)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-wide p1, p0, Lcom/foobnix/sys/DoubleClickListener;->doubleClickQualificationSpanInMillis:J

    const-wide/16 p1, 0x0

    .line 21
    iput-wide p1, p0, Lcom/foobnix/sys/DoubleClickListener;->timestampLastClick:J

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 26
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/foobnix/sys/DoubleClickListener;->timestampLastClick:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lcom/foobnix/sys/DoubleClickListener;->doubleClickQualificationSpanInMillis:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    .line 27
    invoke-virtual {p0, p1}, Lcom/foobnix/sys/DoubleClickListener;->onDoubleClick(Landroid/view/View;)V

    .line 29
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/foobnix/sys/DoubleClickListener;->timestampLastClick:J

    .line 30
    invoke-virtual {p0, p1}, Lcom/foobnix/sys/DoubleClickListener;->onSingleClick(Landroid/view/View;)V

    return-void
.end method

.method public abstract onDoubleClick(Landroid/view/View;)V
.end method

.method public abstract onSingleClick(Landroid/view/View;)V
.end method
