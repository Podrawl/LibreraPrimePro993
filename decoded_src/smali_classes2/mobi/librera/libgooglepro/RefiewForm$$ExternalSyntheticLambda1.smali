.class public final synthetic Lmobi/librera/libgooglepro/RefiewForm$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# instance fields
.field public final synthetic f$0:Lcom/google/android/play/core/review/ReviewManager;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/play/core/review/ReviewManager;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmobi/librera/libgooglepro/RefiewForm$$ExternalSyntheticLambda1;->f$0:Lcom/google/android/play/core/review/ReviewManager;

    iput-object p2, p0, Lmobi/librera/libgooglepro/RefiewForm$$ExternalSyntheticLambda1;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lmobi/librera/libgooglepro/RefiewForm$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onComplete(Lcom/google/android/gms/tasks/Task;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lmobi/librera/libgooglepro/RefiewForm$$ExternalSyntheticLambda1;->f$0:Lcom/google/android/play/core/review/ReviewManager;

    iget-object v1, p0, Lmobi/librera/libgooglepro/RefiewForm$$ExternalSyntheticLambda1;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lmobi/librera/libgooglepro/RefiewForm$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, p1}, Lmobi/librera/libgooglepro/RefiewForm;->lambda$show$1(Lcom/google/android/play/core/review/ReviewManager;Landroid/app/Activity;Ljava/lang/Runnable;Lcom/google/android/gms/tasks/Task;)V

    return-void
.end method
