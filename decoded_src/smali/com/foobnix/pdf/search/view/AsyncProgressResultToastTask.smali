.class public abstract Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;
.super Lcom/foobnix/pdf/search/view/ProgressTask;
.source "AsyncProgressResultToastTask.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/pdf/search/view/ProgressTask<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field c:Landroid/content/Context;

.field dialog:Landroid/app/ProgressDialog;

.field onResult:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/ProgressTask;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;->c:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/ProgressTask;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;->c:Landroid/content/Context;

    .line 23
    iput-object p2, p0, Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;->onResult:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method


# virtual methods
.method public getContext()Landroid/content/Context;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;->c:Landroid/content/Context;

    return-object v0
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 2

    .line 53
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;->dialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 55
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 57
    :goto_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;->onResult:Lcom/foobnix/android/utils/ResultResponse;

    if-eqz v0, :cond_0

    .line 58
    invoke-interface {v0, p1}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    .line 61
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 62
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;->c:Landroid/content/Context;

    sget v1, Lcom/foobnix/pdf/info/R$string;->success:I

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 64
    :cond_1
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;->c:Landroid/content/Context;

    sget v1, Lcom/foobnix/pdf/info/R$string;->fail:I

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_1
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 15
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 3

    const/4 v0, 0x0

    .line 39
    :try_start_0
    iget-object v1, p0, Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;->dialog:Landroid/app/ProgressDialog;

    const-string v2, "mProgress"

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/Objects;->getInstanceValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/ProgressBar;

    .line 40
    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setSaveEnabled(Z)V

    .line 41
    invoke-virtual {v1}, Landroid/widget/ProgressBar;->getIndeterminateDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v2, :cond_0

    sget v2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    :goto_0
    invoke-static {v1, v2}, Lcom/foobnix/pdf/info/TintUtil;->setDrawableTint(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    .line 43
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method
