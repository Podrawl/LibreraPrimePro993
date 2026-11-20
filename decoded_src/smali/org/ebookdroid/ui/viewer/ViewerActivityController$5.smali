.class Lorg/ebookdroid/ui/viewer/ViewerActivityController$5;
.super Ljava/lang/Object;
.source "ViewerActivityController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/ui/viewer/ViewerActivityController;->closeActivityFinal(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

.field final synthetic val$action:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lorg/ebookdroid/ui/viewer/ViewerActivityController;Ljava/lang/Runnable;)V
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

    .line 471
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$5;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    iput-object p2, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$5;->val$action:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 475
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    const/4 v1, 0x0

    .line 476
    invoke-virtual {v0, v1}, Lcom/foobnix/tts/TTSEngine;->stop(Landroid/support/v4/media/session/MediaSessionCompat;)V

    .line 477
    invoke-static {}, Lcom/foobnix/tts/TTSNotification;->hideNotification()V

    const/4 v0, 0x0

    .line 479
    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "closeActivity 1"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 480
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$5;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-static {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->-$$Nest$fgetdocumentModel(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 481
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$5;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-static {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->-$$Nest$fgetdocumentModel(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v1

    invoke-virtual {v1}, Lorg/ebookdroid/core/models/DocumentModel;->recycle()Z

    .line 484
    :cond_0
    const-string v1, "closeActivity 2"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 485
    const-string v1, "closeActivity 3"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 486
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$5;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getManagedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->finish()V

    .line 488
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 491
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$5;->val$action:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    .line 492
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method
