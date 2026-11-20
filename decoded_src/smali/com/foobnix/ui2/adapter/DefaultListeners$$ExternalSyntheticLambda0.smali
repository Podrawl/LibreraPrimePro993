.class public final synthetic Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;

.field public final synthetic f$1:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field public final synthetic f$2:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/app/Activity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda0;->f$1:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p3, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda0;->f$2:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onResultRecive(Ljava/lang/Object;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda0;->f$1:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v2, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda0;->f$2:Landroid/app/Activity;

    check-cast p1, Lcom/foobnix/dao2/FileMeta;

    invoke-static {v0, v1, v2, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->lambda$bindAdapter$1(Ljava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)Z

    move-result p1

    return p1
.end method
