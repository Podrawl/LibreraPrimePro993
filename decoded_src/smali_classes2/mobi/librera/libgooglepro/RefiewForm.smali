.class public Lmobi/librera/libgooglepro/RefiewForm;
.super Ljava/lang/Object;
.source "RefiewForm.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$show$0(Ljava/lang/Runnable;Lcom/google/android/gms/tasks/Task;)V
    .locals 0

    .line 22
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$show$1(Lcom/google/android/play/core/review/ReviewManager;Landroid/app/Activity;Ljava/lang/Runnable;Lcom/google/android/gms/tasks/Task;)V
    .locals 1

    .line 17
    invoke-virtual {p3}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 18
    invoke-virtual {p3}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/google/android/play/core/review/ReviewInfo;

    if-nez p3, :cond_0

    return-void

    .line 20
    :cond_0
    invoke-interface {p0, p1, p3}, Lcom/google/android/play/core/review/ReviewManager;->launchReviewFlow(Landroid/app/Activity;Lcom/google/android/play/core/review/ReviewInfo;)Lcom/google/android/gms/tasks/Task;

    move-result-object p0

    .line 21
    new-instance p1, Lmobi/librera/libgooglepro/RefiewForm$$ExternalSyntheticLambda0;

    invoke-direct {p1, p2}, Lmobi/librera/libgooglepro/RefiewForm$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, p1}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void

    .line 26
    :cond_1
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public static show(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 3

    .line 13
    invoke-static {p0}, Lcom/google/android/play/core/review/ReviewManagerFactory;->create(Landroid/content/Context;)Lcom/google/android/play/core/review/ReviewManager;

    move-result-object v0

    .line 14
    invoke-interface {v0}, Lcom/google/android/play/core/review/ReviewManager;->requestReviewFlow()Lcom/google/android/gms/tasks/Task;

    move-result-object v1

    .line 15
    new-instance v2, Lmobi/librera/libgooglepro/RefiewForm$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0, p0, p1}, Lmobi/librera/libgooglepro/RefiewForm$$ExternalSyntheticLambda1;-><init>(Lcom/google/android/play/core/review/ReviewManager;Landroid/app/Activity;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method
