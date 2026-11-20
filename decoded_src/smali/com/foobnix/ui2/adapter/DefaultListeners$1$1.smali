.class Lcom/foobnix/ui2/adapter/DefaultListeners$1$1;
.super Ljava/lang/Object;
.source "DefaultListeners.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/adapter/DefaultListeners$1;->onResultRecive(Lcom/foobnix/dao2/FileMeta;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/adapter/DefaultListeners$1;

.field final synthetic val$result:Lcom/foobnix/dao2/FileMeta;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/adapter/DefaultListeners$1;Lcom/foobnix/dao2/FileMeta;)V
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

    .line 126
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$1$1;->this$0:Lcom/foobnix/ui2/adapter/DefaultListeners$1;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$1$1;->val$result:Lcom/foobnix/dao2/FileMeta;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 129
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$1$1;->val$result:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/IMG;->clearCache(Ljava/lang/String;)V

    .line 131
    new-instance v0, Landroid/content/Intent;

    sget-object v1, Lcom/foobnix/ui2/fragment/UIFragment;->INTENT_TINT_CHANGE:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/foobnix/ui2/MainTabs2;->EXTRA_NOTIFY_REFRESH:Ljava/lang/String;

    const/4 v2, 0x1

    .line 132
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    sget-object v1, Lcom/foobnix/ui2/MainTabs2;->EXTRA_PAGE_NUMBER:Ljava/lang/String;

    const/4 v2, -0x2

    .line 135
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    .line 138
    iget-object v1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$1$1;->this$0:Lcom/foobnix/ui2/adapter/DefaultListeners$1;

    iget-object v1, v1, Lcom/foobnix/ui2/adapter/DefaultListeners$1;->val$a:Landroid/app/Activity;

    invoke-static {v1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v1

    .line 139
    invoke-virtual {v1, v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    return-void
.end method
