.class public final synthetic Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lcom/foobnix/dao2/FileMeta;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda5;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda5;->f$1:Lcom/foobnix/dao2/FileMeta;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda5;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda5;->f$1:Lcom/foobnix/dao2/FileMeta;

    invoke-static {v0, v1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->lambda$bindAdapter$0(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V

    return-void
.end method
