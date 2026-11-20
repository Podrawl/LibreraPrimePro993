.class Lcom/foobnix/ui2/fragment/UIFragment$1;
.super Landroid/content/BroadcastReceiver;
.source "UIFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/fragment/UIFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/UIFragment;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/UIFragment;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 62
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment$1;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 66
    sget-object p1, Lcom/foobnix/ui2/MainTabs2;->EXTRA_SEACH_TEXT:Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 67
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 68
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/UIFragment$1;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-virtual {p2, p1}, Lcom/foobnix/ui2/fragment/UIFragment;->onTextRecive(Ljava/lang/String;)V

    return-void

    .line 70
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment$1;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/UIFragment;->onTintChanged()V

    return-void
.end method
