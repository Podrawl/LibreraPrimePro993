.class Lcom/foobnix/ui2/adapter/DefaultListeners$7;
.super Ljava/lang/Object;
.source "DefaultListeners.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/adapter/DefaultListeners;->getOnSeriesClickListener(Landroid/app/Activity;)Lcom/foobnix/android/utils/ResultResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 471
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$7;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 471
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners$7;->onResultRecive(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;)Z
    .locals 2

    .line 475
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->SERIES:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    invoke-virtual {v1}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getDotPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 477
    new-instance v0, Landroid/content/Intent;

    sget-object v1, Lcom/foobnix/ui2/fragment/UIFragment;->INTENT_TINT_CHANGE:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/foobnix/ui2/MainTabs2;->EXTRA_SEACH_TEXT:Ljava/lang/String;

    .line 478
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    sget-object v0, Lcom/foobnix/ui2/MainTabs2;->EXTRA_PAGE_NUMBER:Ljava/lang/String;

    sget-object v1, Lcom/foobnix/pdf/info/wrapper/UITab;->SearchFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    .line 480
    invoke-static {v1}, Lcom/foobnix/pdf/info/wrapper/UITab;->getCurrentTabIndex(Lcom/foobnix/pdf/info/wrapper/UITab;)I

    move-result v1

    .line 479
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    .line 483
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$7;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    .line 484
    invoke-virtual {v0, p1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    const/4 p1, 0x0

    return p1
.end method
