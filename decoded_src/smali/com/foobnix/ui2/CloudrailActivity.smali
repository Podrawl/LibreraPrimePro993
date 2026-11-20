.class public Lcom/foobnix/ui2/CloudrailActivity;
.super Landroid/app/Activity;
.source "CloudrailActivity.java"


# static fields
.field public static final REQUEST_CODE_ADD_RESOURCE:I = 0x7b


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private checkIntent(Landroid/content/Intent;)V
    .locals 2

    .line 32
    const-string v0, "checkIntent"

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "CloudrailActivity"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 33
    invoke-virtual {p1}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v0

    const-string v1, "android.intent.category.BROWSABLE"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 34
    invoke-static {p1}, Lcom/cloudrail/si/CloudRail;->setAuthenticationResponse(Landroid/content/Intent;)V

    .line 35
    const-string v0, "CloudRail response"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 37
    new-instance p1, Landroid/content/Intent;

    sget-object v0, Lcom/foobnix/ui2/fragment/UIFragment;->INTENT_TINT_CHANGE:Ljava/lang/String;

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/foobnix/ui2/MainTabs2;->EXTRA_PAGE_NUMBER:Ljava/lang/String;

    sget-object v1, Lcom/foobnix/pdf/info/wrapper/UITab;->BrowseFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    .line 38
    invoke-static {v1}, Lcom/foobnix/pdf/info/wrapper/UITab;->getCurrentTabIndex(Lcom/foobnix/pdf/info/wrapper/UITab;)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    .line 40
    invoke-static {p0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 42
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/ui2/CloudrailActivity;->finish()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 19
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 20
    const-string p1, "onCreate"

    invoke-virtual {p0}, Lcom/foobnix/ui2/CloudrailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "CloudrailActivity "

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 21
    invoke-virtual {p0}, Lcom/foobnix/ui2/CloudrailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/CloudrailActivity;->checkIntent(Landroid/content/Intent;)V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 2

    .line 26
    const-string v0, "onNewIntent"

    invoke-virtual {p0}, Lcom/foobnix/ui2/CloudrailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "CloudrailActivity "

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 27
    invoke-direct {p0, p1}, Lcom/foobnix/ui2/CloudrailActivity;->checkIntent(Landroid/content/Intent;)V

    return-void
.end method
