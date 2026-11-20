.class public final synthetic Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda4;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda4;->f$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    return-void
.end method


# virtual methods
.method public final onResultRecive(Ljava/lang/Object;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda4;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda4;->f$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    check-cast p1, Lcom/foobnix/dao2/FileMeta;

    invoke-static {v0, v1, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->lambda$getOnItemLongClickListenerFileInfo$4(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)Z

    move-result p1

    return p1
.end method
