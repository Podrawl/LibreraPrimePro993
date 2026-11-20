.class Lcom/foobnix/pdf/search/activity/HorizontalModeController$2;
.super Ljava/lang/Object;
.source "HorizontalModeController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getOutline(Lcom/foobnix/android/utils/ResultResponse;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

.field final synthetic val$outlineResonse:Lcom/foobnix/android/utils/ResultResponse;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalModeController;Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 587
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$2;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$2;->val$outlineResonse:Lcom/foobnix/android/utils/ResultResponse;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 590
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$2;->val$outlineResonse:Lcom/foobnix/android/utils/ResultResponse;

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$2;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-static {v1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->access$200(Lcom/foobnix/pdf/search/activity/HorizontalModeController;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void
.end method
