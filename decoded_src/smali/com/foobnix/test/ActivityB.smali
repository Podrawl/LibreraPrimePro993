.class public Lcom/foobnix/test/ActivityB;
.super Landroid/app/Activity;
.source "ActivityB.java"


# instance fields
.field counter:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Lcom/foobnix/test/ActivityB;->counter:I

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 19
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 20
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 21
    const-string v0, "Activity B"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    .line 22
    iput v0, p0, Lcom/foobnix/test/ActivityB;->counter:I

    .line 24
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 26
    new-instance v2, Lcom/foobnix/test/ActivityB$1;

    invoke-direct {v2, p0, p1, v1}, Lcom/foobnix/test/ActivityB$1;-><init>(Lcom/foobnix/test/ActivityB;Landroid/widget/TextView;Landroid/os/Handler;)V

    const-wide/16 v3, 0x3e8

    .line 34
    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 36
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x64

    const/16 v3, 0x3e8

    .line 37
    invoke-virtual {v1, v2, v3, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 38
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 39
    invoke-virtual {p0, v1}, Lcom/foobnix/test/ActivityB;->setContentView(Landroid/view/View;)V

    return-void
.end method
