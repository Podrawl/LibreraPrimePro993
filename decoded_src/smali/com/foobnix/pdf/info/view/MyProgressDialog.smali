.class public Lcom/foobnix/pdf/info/view/MyProgressDialog;
.super Ljava/lang/Object;
.source "MyProgressDialog.java"


# static fields
.field static handler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 17
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/foobnix/pdf/info/view/MyProgressDialog;->handler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$show$0(Landroid/app/ProgressDialog;)V
    .locals 1

    .line 32
    :try_start_0
    invoke-virtual {p0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 34
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$show$1(Landroid/content/DialogInterface;)V
    .locals 1

    .line 38
    sget-object p0, Lcom/foobnix/pdf/info/view/MyProgressDialog;->handler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public static show(Landroid/content/Context;Ljava/lang/String;)Landroid/app/ProgressDialog;
    .locals 3

    .line 20
    const-string v0, ""

    invoke-static {p0, v0, p1}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/app/ProgressDialog;

    move-result-object p0

    .line 23
    :try_start_0
    const-string p1, "mProgress"

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/Objects;->getInstanceValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    const/4 v0, 0x0

    .line 24
    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setSaveEnabled(Z)V

    .line 25
    invoke-virtual {p1}, Landroid/widget/ProgressBar;->getIndeterminateDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/TintUtil;->setDrawableTint(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    :catch_0
    sget-object p1, Lcom/foobnix/pdf/info/view/MyProgressDialog;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/foobnix/pdf/info/view/MyProgressDialog$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/MyProgressDialog$$ExternalSyntheticLambda0;-><init>(Landroid/app/ProgressDialog;)V

    const-wide/16 v1, 0x7530

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 38
    new-instance p1, Lcom/foobnix/pdf/info/view/MyProgressDialog$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lcom/foobnix/pdf/info/view/MyProgressDialog$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, p1}, Landroid/app/ProgressDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    return-object p0
.end method
