.class public Lcom/foobnix/ui2/MainTabs2;
.super Lcom/foobnix/ui2/AdsFragmentActivity;
.source "MainTabs2.java"


# static fields
.field public static final EXTRA_EXIT:Ljava/lang/String; = "EXTRA_EXIT"

.field public static EXTRA_NOTIFY_REFRESH:Ljava/lang/String; = "EXTRA_NOTIFY_REFRESH"

.field public static EXTRA_PAGE_NUMBER:Ljava/lang/String; = "EXTRA_PAGE_NUMBER"

.field public static EXTRA_SEACH_TEXT:Ljava/lang/String; = "EXTRA_SEACH_TEXT"

.field public static final EXTRA_SHOW_TABS:Ljava/lang/String; = "EXTRA_SHOW_TABS"

.field public static final REQUEST_CODE_ADD_RESOURCE:I = 0x7b

.field private static final TAG:Ljava/lang/String; = "MainTabs"


# instance fields
.field adapter:Lcom/foobnix/ui2/adapter/TabsAdapter2;

.field broadcastReceiver:Landroid/content/BroadcastReceiver;

.field closeActivityRunnable:Ljava/lang/Runnable;

.field private drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

.field fab:Lcom/foobnix/pdf/info/view/MyProgressBar;

.field handler:Landroid/os/Handler;

.field imageMenu:Landroid/widget/ImageView;

.field imageMenuParent:Landroid/view/View;

.field private indicator:Lcom/foobnix/pdf/SlidingTabLayout;

.field public isEink:Z

.field isMyKey:Z

.field onPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

.field onSubscribe:Landroid/widget/TextView;

.field once:Z

.field overlay:Landroid/view/View;

.field pager:Landroidx/viewpager/widget/ViewPager;

.field swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

.field tabFragments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/foobnix/ui2/fragment/UIFragment;",
            ">;"
        }
    .end annotation
.end field

.field toastBrightnessText:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$E3V9Z39_AXXV9UY_F9sKFX5kQ48(Lcom/foobnix/ui2/MainTabs2;)V
    .locals 0

    invoke-direct {p0}, Lcom/foobnix/ui2/MainTabs2;->lambda$onCreate$5()V

    return-void
.end method

.method public static synthetic $r8$lambda$EEoRezqP82sy3sS1JgWH6B_lZ5s(Lcom/foobnix/ui2/MainTabs2;I)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/MainTabs2;->lambda$onCreate$3(I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$NGkVKHg9NoSrDfjwXcMUWeufj54(Lcom/foobnix/ui2/MainTabs2;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/MainTabs2;->lambda$onCreate$4(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$b9nEsuoXUK9sToiaAbHqf38o1sY(Lcom/foobnix/ui2/MainTabs2;Lcom/google/android/ump/ConsentInformation;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/MainTabs2;->lambda$onCreate$6(Lcom/google/android/ump/ConsentInformation;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fCDs6FxNANA0BA4Rs66kVpW7xmE(Lcom/foobnix/ui2/MainTabs2;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/MainTabs2;->lambda$onActivityResult$1(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jEPKlTu9NCUitm1cOITLj2fGsT4(Lcom/foobnix/ui2/MainTabs2;Ljava/lang/Exception;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/MainTabs2;->lambda$onActivityResult$2(Ljava/lang/Exception;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetdrawerLayout(Lcom/foobnix/ui2/MainTabs2;)Landroidx/drawerlayout/widget/DrawerLayout;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/MainTabs2;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetindicator(Lcom/foobnix/ui2/MainTabs2;)Lcom/foobnix/pdf/SlidingTabLayout;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 103
    invoke-direct {p0}, Lcom/foobnix/ui2/AdsFragmentActivity;-><init>()V

    const/4 v0, 0x0

    .line 111
    iput-boolean v0, p0, Lcom/foobnix/ui2/MainTabs2;->isEink:Z

    .line 121
    iput-boolean v0, p0, Lcom/foobnix/ui2/MainTabs2;->isMyKey:Z

    .line 122
    new-instance v0, Lcom/foobnix/ui2/MainTabs2$1;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/MainTabs2$1;-><init>(Lcom/foobnix/ui2/MainTabs2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->onPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    .line 158
    new-instance v0, Lcom/foobnix/ui2/MainTabs2$2;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/MainTabs2$2;-><init>(Lcom/foobnix/ui2/MainTabs2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->closeActivityRunnable:Ljava/lang/Runnable;

    const/4 v0, 0x1

    .line 172
    iput-boolean v0, p0, Lcom/foobnix/ui2/MainTabs2;->once:Z

    .line 917
    new-instance v0, Lcom/foobnix/ui2/MainTabs2$12;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/MainTabs2$12;-><init>(Lcom/foobnix/ui2/MainTabs2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method public static closeApp(Landroid/content/Context;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 198
    :cond_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p0

    new-instance v0, Lcom/foobnix/pdf/search/activity/msg/MsgCloseMainTabs;

    invoke-direct {v0}, Lcom/foobnix/pdf/search/activity/msg/MsgCloseMainTabs;-><init>()V

    invoke-virtual {p0, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public static isPullToRefreshEnable(Landroid/content/Context;Landroid/view/View;)Z
    .locals 1

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 180
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppSP;->isEnableSync:Z

    if-eqz p1, :cond_1

    invoke-static {p0}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getLastSignedInAccount(Landroid/content/Context;)Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p0

    iget-boolean p0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->isSyncPullToRefresh:Z

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    return v0
.end method

.method static synthetic lambda$onActivityResult$0(Ljava/lang/String;)V
    .locals 1

    .line 266
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iput-object p0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->pathSAF:Ljava/lang/String;

    return-void
.end method

.method private synthetic lambda$onActivityResult$1(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V
    .locals 1

    .line 277
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isEnableSync:Z

    .line 278
    sget p1, Lcom/foobnix/pdf/info/R$string;->success:I

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 279
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/search/activity/msg/GDriveSycnEvent;

    invoke-direct {v0}, Lcom/foobnix/pdf/search/activity/msg/GDriveSycnEvent;-><init>()V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 280
    invoke-static {p0}, Lcom/foobnix/drive/GFile;->runSyncService(Landroid/app/Activity;)V

    .line 282
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->isPullToRefreshEnable()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setEnabled(Z)V

    .line 284
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/model/AppSP;->save()V

    return-void
.end method

.method private synthetic lambda$onActivityResult$2(Ljava/lang/Exception;)V
    .locals 2

    const/4 v0, 0x0

    .line 286
    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 287
    sget p1, Lcom/foobnix/pdf/info/R$string;->fail:I

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 288
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isEnableSync:Z

    .line 289
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-virtual {p1, v0}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setEnabled(Z)V

    .line 290
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/model/AppSP;->save()V

    return-void
.end method

.method private synthetic lambda$onCreate$3(I)Z
    .locals 2

    const/4 v0, 0x0

    .line 536
    :try_start_0
    iget-object v1, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/UIFragment;->onDoubleClick()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 538
    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_0
    return v0
.end method

.method private synthetic lambda$onCreate$4(Z)V
    .locals 3

    .line 607
    new-instance v0, Landroid/content/Intent;

    if-eqz p1, :cond_0

    .line 608
    const-class p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    goto :goto_0

    :cond_0
    const-class p1, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    :goto_0
    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 609
    sget-object p1, Lcom/foobnix/pdf/info/PasswordDialog;->EXTRA_APP_PASSWORD:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->getIntent()Landroid/content/Intent;

    move-result-object v1

    sget-object v2, Lcom/foobnix/pdf/info/PasswordDialog;->EXTRA_APP_PASSWORD:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 610
    new-instance p1, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    invoke-direct {p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 611
    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/MainTabs2;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private synthetic lambda$onCreate$5()V
    .locals 1

    .line 620
    sget v0, Lcom/foobnix/pdf/info/R$string;->welcome_accessibility:I

    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/MainTabs2;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/Apps;->accessibilityText(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onCreate$6(Lcom/google/android/ump/ConsentInformation;)V
    .locals 1

    .line 653
    invoke-virtual {p1}, Lcom/google/android/ump/ConsentInformation;->isConsentFormAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 654
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/MainTabs2;->loadForm(Lcom/google/android/ump/ConsentInformation;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$onCreate$7(Lcom/google/android/ump/FormError;)V
    .locals 1

    .line 657
    invoke-interface {p0}, Lcom/google/android/ump/FormError;->getErrorCode()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0}, Lcom/google/android/ump/FormError;->getMessage()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "formError"

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public static startActivity(Landroid/app/Activity;I)V
    .locals 3

    .line 184
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/foobnix/ui2/MainTabs2;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 185
    const-string v1, "EXTRA_SHOW_TABS"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 186
    sget-object v1, Lcom/foobnix/ui2/MainTabs2;->EXTRA_PAGE_NUMBER:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 187
    sget-object p1, Lcom/foobnix/pdf/info/PasswordDialog;->EXTRA_APP_PASSWORD:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    sget-object v2, Lcom/foobnix/pdf/info/PasswordDialog;->EXTRA_APP_PASSWORD:Ljava/lang/String;

    .line 188
    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 187
    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p1, 0x4000000

    .line 189
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 190
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x0

    .line 191
    invoke-virtual {p0, p1, p1}, Landroid/app/Activity;->overridePendingTransition(II)V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 313
    invoke-static {p1}, Lcom/foobnix/ui2/MyContextWrapper;->wrap(Landroid/content/Context;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/foobnix/ui2/AdsFragmentActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public checkGoToPage(Landroid/content/Intent;)V
    .locals 2

    .line 718
    :try_start_0
    sget-object v0, Lcom/foobnix/ui2/MainTabs2;->EXTRA_PAGE_NUMBER:Ljava/lang/String;

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-eq p1, v1, :cond_0

    .line 720
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 723
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public isPullToRefreshEnable()Z
    .locals 1

    .line 296
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-static {p0, v0}, Lcom/foobnix/ui2/MainTabs2;->isPullToRefreshEnable(Landroid/content/Context;Landroid/view/View;)Z

    move-result v0

    return v0
.end method

.method public loadForm(Lcom/google/android/ump/ConsentInformation;)V
    .locals 1

    .line 667
    new-instance v0, Lcom/foobnix/ui2/MainTabs2$10;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/ui2/MainTabs2$10;-><init>(Lcom/foobnix/ui2/MainTabs2;Lcom/google/android/ump/ConsentInformation;)V

    new-instance p1, Lcom/foobnix/ui2/MainTabs2$11;

    invoke-direct {p1, p0}, Lcom/foobnix/ui2/MainTabs2$11;-><init>(Lcom/foobnix/ui2/MainTabs2;)V

    invoke-static {p0, v0, p1}, Lcom/google/android/ump/UserMessagingPlatform;->loadConsentForm(Ljava/lang/Object;Lcom/google/android/ump/UserMessagingPlatform$OnConsentFormLoadSuccessListener;Lcom/google/android/ump/UserMessagingPlatform$OnConsentFormLoadFailureListener;)V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    .line 238
    invoke-super {p0, p1, p2, p3}, Lcom/foobnix/ui2/AdsFragmentActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 240
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "resultCode:"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "requestCode:"

    filled-new-array {v3, v0, v1, v2, p3}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "onActivityResult"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 242
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    const-string v2, ""

    iput-object v2, v1, Lcom/foobnix/model/AppSP;->currentProfile:Ljava/lang/String;

    .line 243
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    invoke-virtual {v1}, Lcom/foobnix/model/AppSP;->save()V

    .line 244
    invoke-static {p0}, Lcom/foobnix/model/AppProfile;->init(Landroid/content/Context;)V

    .line 245
    invoke-static {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->run(Landroid/content/Context;)V

    .line 247
    :cond_0
    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/Android6;->isNeedToGrantAccess(Landroid/app/Activity;I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 248
    sget v1, Lcom/foobnix/pdf/info/R$string;->you_need_grant_permission5:I

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 255
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const/4 v2, -0x1

    if-ge v0, v1, :cond_2

    if-eq p2, v2, :cond_2

    .line 256
    sget p1, Lcom/foobnix/pdf/info/R$string;->fail:I

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_2
    const/16 v0, 0x7b

    if-ne p1, v0, :cond_3

    if-ne p2, v2, :cond_3

    .line 261
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    const/4 v0, 0x3

    invoke-virtual {p1, p2, v0}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V

    .line 262
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 264
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    .line 266
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p2

    iget-object p2, p2, Lcom/foobnix/pdf/info/model/BookCSS;->pathSAF:Ljava/lang/String;

    new-instance p3, Lcom/foobnix/ui2/MainTabs2$$ExternalSyntheticLambda5;

    invoke-direct {p3}, Lcom/foobnix/ui2/MainTabs2$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {p2, p1, p3}, Lcom/foobnix/android/utils/StringDB;->add(Ljava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/StringResult;)V

    .line 268
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p2

    iget-object p2, p2, Lcom/foobnix/pdf/info/model/BookCSS;->pathSAF:Ljava/lang/String;

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "REQUEST_CODE_ADD_RESOURCE"

    invoke-static {p3, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 270
    iget-object p2, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    iget-object p3, p0, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p3}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p3

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/foobnix/ui2/fragment/UIFragment;

    .line 271
    instance-of p3, p2, Lcom/foobnix/ui2/fragment/BrowseFragment2;

    if-eqz p3, :cond_4

    .line 272
    check-cast p2, Lcom/foobnix/ui2/fragment/BrowseFragment2;

    .line 273
    invoke-virtual {p2, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->displayAnyPath(Ljava/lang/String;)V

    return-void

    :cond_3
    const/16 p2, 0x456

    if-ne p1, p2, :cond_4

    .line 276
    invoke-static {p3}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getSignedInAccountFromIntent(Landroid/content/Intent;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance p2, Lcom/foobnix/ui2/MainTabs2$$ExternalSyntheticLambda6;

    invoke-direct {p2, p0}, Lcom/foobnix/ui2/MainTabs2$$ExternalSyntheticLambda6;-><init>(Lcom/foobnix/ui2/MainTabs2;)V

    invoke-virtual {p1, p2}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance p2, Lcom/foobnix/ui2/MainTabs2$$ExternalSyntheticLambda7;

    invoke-direct {p2, p0}, Lcom/foobnix/ui2/MainTabs2$$ExternalSyntheticLambda7;-><init>(Lcom/foobnix/ui2/MainTabs2;)V

    .line 285
    invoke-virtual {p1, p2}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    :cond_4
    return-void
.end method

.method public onBackPressedFinishImpl()V
    .locals 1

    .line 909
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->closeActivityRunnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public onBackPressedImpl()V
    .locals 2

    .line 896
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 897
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    iget-object v1, p0, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/UIFragment;->isBackPressed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 900
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->closeActivityRunnable:Ljava/lang/Runnable;

    invoke-static {p0, v0}, Lmobi/librera/libgooglepro/RefiewForm;->show(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void

    .line 902
    :cond_1
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->closeActivityRunnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public onCloseAppMsg(Lcom/foobnix/pdf/search/activity/msg/MsgCloseMainTabs;)V
    .locals 0
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 914
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->onFinishActivity()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 854
    invoke-super {p0, p1}, Lcom/foobnix/ui2/AdsFragmentActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 856
    iget-object v0, p1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 857
    iget p1, p1, Landroid/content/res/Configuration;->fontScale:F

    .line 859
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "ContextWrapper ConfigChanged"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 861
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    if-eqz p1, :cond_0

    .line 862
    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    .line 864
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 865
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearMemoryCache()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8

    .line 318
    invoke-super {p0, p1}, Lcom/foobnix/ui2/AdsFragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 320
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->isTaskRoot()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "android.intent.category.LAUNCHER"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasCategory(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "android.intent.action.MAIN"

    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 321
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->finish()V

    return-void

    .line 330
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/foobnix/pdf/info/Clouds;->init(Landroid/content/Context;)V

    .line 334
    invoke-static {p0}, Lcom/foobnix/pdf/info/PasswordDialog;->isNeedPasswordDialog(Landroid/app/Activity;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto/16 :goto_a

    .line 338
    :cond_1
    const-string p1, "MainTabs"

    const-string v0, "onCreate"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 340
    const-string p1, "EXTRA_EXIT"

    const-string v0, "EXTRA_EXIT"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 341
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "EXTRA_EXIT"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 342
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->finish()V

    return-void

    .line 346
    :cond_2
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->handler:Landroid/os/Handler;

    .line 347
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->isEInk()Z

    move-result p1

    iput-boolean p1, p0, Lcom/foobnix/ui2/MainTabs2;->isEink:Z

    .line 349
    invoke-static {p0}, Lcom/foobnix/pdf/info/TintUtil;->setStatusBarColor(Landroid/app/Activity;)V

    .line 350
    invoke-static {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->doRotation(Landroid/app/Activity;)V

    .line 351
    invoke-static {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->doContextMenu(Landroid/app/Activity;)V

    .line 353
    sget p1, Lcom/foobnix/pdf/info/R$layout;->main_tabs:I

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/MainTabs2;->setContentView(I)V

    .line 354
    invoke-static {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->applyEdgeToEdge(Landroid/app/Activity;)V

    .line 356
    sget p1, Lcom/foobnix/pdf/info/R$id;->imageMenu1:I

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/MainTabs2;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->imageMenu:Landroid/widget/ImageView;

    .line 357
    sget p1, Lcom/foobnix/pdf/info/R$id;->imageParent1:I

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/MainTabs2;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->imageMenuParent:Landroid/view/View;

    .line 358
    sget v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 360
    sget p1, Lcom/foobnix/pdf/info/R$id;->fab:I

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/MainTabs2;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/foobnix/pdf/info/view/MyProgressBar;

    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->fab:Lcom/foobnix/pdf/info/view/MyProgressBar;

    const/16 v0, 0x8

    .line 361
    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 362
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->fab:Lcom/foobnix/pdf/info/view/MyProgressBar;

    new-instance v2, Lcom/foobnix/ui2/MainTabs2$3;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/MainTabs2$3;-><init>(Lcom/foobnix/ui2/MainTabs2;)V

    invoke-virtual {p1, v2}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 368
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->fab:Lcom/foobnix/pdf/info/view/MyProgressBar;

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->bg_circular:I

    invoke-virtual {p1, v2}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setBackgroundResource(I)V

    .line 369
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->fab:Lcom/foobnix/pdf/info/view/MyProgressBar;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/MyProgressBar;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    sget v2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {p1, v2}, Lcom/foobnix/pdf/info/TintUtil;->setDrawableTint(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    .line 371
    sget p1, Lcom/foobnix/pdf/info/R$id;->swipeRefreshLayout:I

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/MainTabs2;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    .line 372
    sget v2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v2}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 374
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    new-instance v2, Lcom/foobnix/ui2/MainTabs2$4;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/MainTabs2$4;-><init>(Lcom/foobnix/ui2/MainTabs2;)V

    invoke-virtual {p1, v2}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 382
    sget p1, Lcom/foobnix/pdf/info/R$id;->overlay:I

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/MainTabs2;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->overlay:Landroid/view/View;

    .line 384
    sget p1, Lcom/foobnix/pdf/info/R$id;->toastBrightnessText:I

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/MainTabs2;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->toastBrightnessText:Landroid/widget/TextView;

    .line 385
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 386
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->toastBrightnessText:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object p1

    aget-object p1, p1, v1

    const/4 v2, -0x1

    invoke-static {p1, v2}, Lcom/foobnix/pdf/info/TintUtil;->setDrawableTint(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    .line 388
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    const/4 p1, 0x1

    .line 392
    :try_start_0
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/UITab;->getOrdered()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/foobnix/pdf/info/wrapper/UITab;

    .line 393
    const-string v5, "getOrdered"

    invoke-virtual {v4}, Lcom/foobnix/pdf/info/wrapper/UITab;->isVisible()Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    filled-new-array {v4, v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 394
    invoke-virtual {v4}, Lcom/foobnix/pdf/info/wrapper/UITab;->isVisible()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 395
    iget-object v5, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    invoke-virtual {v4}, Lcom/foobnix/pdf/info/wrapper/UITab;->getClazz()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 398
    :cond_4
    iget-object v3, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_6

    .line 399
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppState;->tabsOrder9:Ljava/lang/String;

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 400
    :try_start_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    const-string v5, "0#1,1#1,2#1,3#1,4#1,5#0,6#0,7#0"

    iput-object v5, v4, Lcom/foobnix/model/AppState;->tabsOrder9:Ljava/lang/String;

    .line 401
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 402
    :try_start_2
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/UITab;->getOrdered()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/foobnix/pdf/info/wrapper/UITab;

    .line 403
    invoke-virtual {v4}, Lcom/foobnix/pdf/info/wrapper/UITab;->isVisible()Z

    move-result v5

    if-eqz v5, :cond_5

    .line 404
    iget-object v5, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    invoke-virtual {v4}, Lcom/foobnix/pdf/info/wrapper/UITab;->getClazz()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v4

    .line 401
    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v4
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v3

    .line 409
    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 410
    sget v3, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {p0, v3, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    .line 411
    iget-object v3, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    new-instance v4, Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-direct {v4}, Lcom/foobnix/ui2/fragment/SearchFragment2;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 412
    iget-object v3, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    new-instance v4, Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-direct {v4}, Lcom/foobnix/ui2/fragment/BrowseFragment2;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 413
    iget-object v3, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    new-instance v4, Lcom/foobnix/ui2/fragment/RecentFragment2;

    invoke-direct {v4}, Lcom/foobnix/ui2/fragment/RecentFragment2;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 414
    iget-object v3, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    new-instance v4, Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    invoke-direct {v4}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 415
    iget-object v3, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    new-instance v4, Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-direct {v4}, Lcom/foobnix/ui2/fragment/OpdsFragment2;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 416
    iget-object v3, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    new-instance v4, Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-direct {v4}, Lcom/foobnix/ui2/fragment/PrefFragment2;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 419
    :cond_6
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v3

    sget v4, Lcom/foobnix/pdf/info/R$id;->left_drawer:I

    new-instance v5, Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-direct {v5}, Lcom/foobnix/ui2/fragment/PrefFragment2;-><init>()V

    invoke-virtual {v3, v4, v5}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 421
    sget v3, Lcom/foobnix/pdf/info/R$id;->drawer_layout:I

    invoke-virtual {p0, v3}, Lcom/foobnix/ui2/MainTabs2;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/drawerlayout/widget/DrawerLayout;

    iput-object v3, p0, Lcom/foobnix/ui2/MainTabs2;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 423
    iget-object v3, p0, Lcom/foobnix/ui2/MainTabs2;->imageMenu:Landroid/widget/ImageView;

    new-instance v4, Lcom/foobnix/ui2/MainTabs2$5;

    invoke-direct {v4, p0}, Lcom/foobnix/ui2/MainTabs2$5;-><init>(Lcom/foobnix/ui2/MainTabs2;)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 434
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/UITab;->isShowLibrary()Z

    move-result v3

    if-nez v3, :cond_8

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->tapPositionTop:Z

    if-nez v3, :cond_7

    goto :goto_2

    .line 438
    :cond_7
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->imageMenu:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_3

    .line 435
    :cond_8
    :goto_2
    iget-object v3, p0, Lcom/foobnix/ui2/MainTabs2;->imageMenu:Landroid/widget/ImageView;

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 444
    :goto_3
    new-instance v0, Lcom/foobnix/ui2/adapter/TabsAdapter2;

    iget-object v3, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    invoke-direct {v0, p0, v3}, Lcom/foobnix/ui2/adapter/TabsAdapter2;-><init>(Landroidx/fragment/app/FragmentActivity;Ljava/util/List;)V

    iput-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->adapter:Lcom/foobnix/ui2/adapter/TabsAdapter2;

    .line 445
    sget v0, Lcom/foobnix/pdf/info/R$id;->pager:I

    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/MainTabs2;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    iput-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    .line 446
    new-instance v3, Landroid/view/View$AccessibilityDelegate;

    invoke-direct {v3}, Landroid/view/View$AccessibilityDelegate;-><init>()V

    invoke-virtual {v0, v3}, Landroidx/viewpager/widget/ViewPager;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    .line 449
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    iget-object v3, p0, Lcom/foobnix/ui2/MainTabs2;->adapter:Lcom/foobnix/ui2/adapter/TabsAdapter2;

    invoke-virtual {v0, v3}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 452
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_9

    .line 453
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    const/high16 v4, -0x1000000

    invoke-virtual {v0, v4}, Landroidx/viewpager/widget/ViewPager;->setBackgroundColor(I)V

    .line 456
    :cond_9
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Landroidx/viewpager/widget/ViewPager;->setOffscreenPageLimit(I)V

    .line 457
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    iget-object v4, p0, Lcom/foobnix/ui2/MainTabs2;->onPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {v0, v4}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 459
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    new-instance v4, Lcom/foobnix/ui2/MainTabs2$6;

    invoke-direct {v4, p0}, Lcom/foobnix/ui2/MainTabs2$6;-><init>(Lcom/foobnix/ui2/MainTabs2;)V

    invoke-virtual {v0, v4}, Landroidx/drawerlayout/widget/DrawerLayout;->addDrawerListener(Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;)V

    .line 498
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->tapPositionTop:Z

    if-eqz v0, :cond_a

    .line 499
    sget v0, Lcom/foobnix/pdf/info/R$id;->slidingTabs1:I

    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/MainTabs2;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/foobnix/pdf/SlidingTabLayout;

    iput-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    goto :goto_4

    .line 501
    :cond_a
    sget v0, Lcom/foobnix/pdf/info/R$id;->slidingTabs2:I

    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/MainTabs2;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/foobnix/pdf/SlidingTabLayout;

    iput-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    .line 503
    :goto_4
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    iget-object v4, p0, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-virtual {v0, v4}, Lcom/foobnix/pdf/SlidingTabLayout;->addSwipeRefreshLayout(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;)V

    .line 504
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/SlidingTabLayout;->setVisibility(I)V

    .line 505
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-virtual {v0}, Lcom/foobnix/pdf/SlidingTabLayout;->init()V

    .line 507
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    new-instance v4, Lcom/foobnix/ui2/MainTabs2$7;

    invoke-direct {v4, p0}, Lcom/foobnix/ui2/MainTabs2$7;-><init>(Lcom/foobnix/ui2/MainTabs2;)V

    invoke-virtual {v0, v4}, Lcom/foobnix/pdf/SlidingTabLayout;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 514
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    iget-object v4, p0, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, v4}, Lcom/foobnix/pdf/SlidingTabLayout;->setViewPager(Landroidx/viewpager/widget/ViewPager;)V

    .line 516
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/foobnix/pdf/info/R$color;->tint_divider:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/foobnix/pdf/SlidingTabLayout;->setDividerColors([I)V

    .line 517
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/SlidingTabLayout;->setSelectedIndicatorColors([I)V

    .line 518
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    sget v2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/SlidingTabLayout;->setBackgroundColor(I)V

    .line 520
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->tapPositionTop:Z

    if-eqz v0, :cond_b

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->tabWithNames:Z

    if-nez v0, :cond_c

    .line 521
    :cond_b
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    filled-new-array {v1}, [I

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/SlidingTabLayout;->setDividerColors([I)V

    .line 522
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    filled-new-array {v1}, [I

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/SlidingTabLayout;->setSelectedIndicatorColors([I)V

    move v0, v1

    .line 523
    :goto_5
    iget-object v2, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-virtual {v2}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v2

    invoke-virtual {v2}, Lcom/foobnix/pdf/SlidingTabStrip;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_c

    .line 524
    iget-object v2, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-virtual {v2}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/foobnix/pdf/SlidingTabStrip;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 525
    new-instance v4, Lcom/foobnix/ui2/MainTabs2$8;

    invoke-direct {v4, p0}, Lcom/foobnix/ui2/MainTabs2$8;-><init>(Lcom/foobnix/ui2/MainTabs2;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 534
    :cond_c
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    new-instance v2, Lcom/foobnix/ui2/MainTabs2$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/MainTabs2$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/ui2/MainTabs2;)V

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/SlidingTabLayout;->setOnDoubleClickAction(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 544
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_d

    .line 545
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->imageMenu:Landroid/widget/ImageView;

    sget v4, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v0, v4}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 546
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    sget v4, Lcom/foobnix/pdf/info/TintUtil;->color:I

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/foobnix/pdf/SlidingTabLayout;->setSelectedIndicatorColors([I)V

    .line 547
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    sget v4, Lcom/foobnix/pdf/info/TintUtil;->color:I

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/foobnix/pdf/SlidingTabLayout;->setDividerColors([I)V

    .line 548
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->indicator:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/SlidingTabLayout;->setBackgroundColor(I)V

    .line 549
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->imageMenuParent:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 556
    :cond_d
    new-array v0, v2, [Ljava/lang/String;

    const-string v4, "android.intent.action.PROCESS_TEXT"

    aput-object v4, v0, v1

    const-string v4, "android.intent.action.SEARCH"

    aput-object v4, v0, p1

    const-string v4, "android.intent.action.SEND"

    aput-object v4, v0, v3

    .line 557
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const/4 v4, 0x4

    .line 559
    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "android.intent.extra.PROCESS_TEXT_READONLY"

    aput-object v5, v4, v1

    const-string v5, "android.intent.extra.PROCESS_TEXT"

    aput-object v5, v4, p1

    const-string v5, "query"

    aput-object v5, v4, v3

    const-string v5, "android.intent.extra.TEXT"

    aput-object v5, v4, v2

    .line 560
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 561
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->getIntent()Landroid/content/Intent;

    move-result-object v4

    if-eqz v4, :cond_f

    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_f

    .line 562
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 563
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 564
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 565
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 566
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    new-instance v4, Lcom/foobnix/ui2/MainTabs2$9;

    invoke-direct {v4, p0, v2}, Lcom/foobnix/ui2/MainTabs2$9;-><init>(Lcom/foobnix/ui2/MainTabs2;Ljava/lang/String;)V

    const-wide/16 v5, 0xfa

    invoke-virtual {v0, v4, v5, v6}, Landroidx/viewpager/widget/ViewPager;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 580
    :cond_f
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 582
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "EXTRA_SHOW_TABS"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_14

    .line 584
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isOpenLastBook:Z

    if-eqz v0, :cond_14

    .line 585
    const-string v0, "Open lastBookPath"

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 587
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    if-eqz v0, :cond_13

    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_7

    .line 593
    :cond_10
    :try_start_5
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    invoke-static {v0}, Lorg/ebookdroid/common/settings/books/SharedBooks;->load(Ljava/lang/String;)Lcom/foobnix/model/AppBook;

    move-result-object v0

    .line 594
    iget v2, v0, Lcom/foobnix/model/AppBook;->p:F

    float-to-double v4, v2

    const-wide v6, 0x3fefff2e48e8a71eL    # 0.9999

    cmpl-double v2, v4, v6

    if-lez v2, :cond_11

    .line 595
    const-string v2, "Open Last book skipped"

    iget v0, v0, Lcom/foobnix/model/AppBook;->p:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 596
    sget v0, Lcom/foobnix/pdf/info/R$string;->the_book_is_complete:I

    invoke-static {p0, v0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    goto/16 :goto_a

    :catch_1
    move-exception v0

    .line 600
    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 603
    :cond_11
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    if-ne v0, v3, :cond_12

    goto :goto_6

    :cond_12
    move p1, v1

    .line 604
    :goto_6
    new-instance v0, Lcom/foobnix/ui2/MainTabs2$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/ui2/MainTabs2$$ExternalSyntheticLambda1;-><init>(Lcom/foobnix/ui2/MainTabs2;Z)V

    invoke-static {v0}, Lcom/foobnix/android/utils/Safe;->run(Ljava/lang/Runnable;)V

    goto :goto_8

    .line 588
    :cond_13
    :goto_7
    const-string p1, "Open Last book not found"

    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 615
    :cond_14
    :goto_8
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/MainTabs2;->checkGoToPage(Landroid/content/Intent;)V

    .line 617
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isEnableAccessibility:Z

    if-nez p1, :cond_15

    iget-boolean p1, p0, Lcom/foobnix/ui2/MainTabs2;->once:Z

    if-eqz p1, :cond_15

    .line 618
    iput-boolean v1, p0, Lcom/foobnix/ui2/MainTabs2;->once:Z

    .line 619
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/foobnix/ui2/MainTabs2$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/MainTabs2$$ExternalSyntheticLambda2;-><init>(Lcom/foobnix/ui2/MainTabs2;)V

    const-wide/16 v2, 0x1388

    invoke-virtual {p1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 626
    :cond_15
    :try_start_6
    const-string p1, "TEST-ads-device ..."

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 627
    invoke-static {p0}, Lcom/foobnix/pdf/info/AppsConfig;->isShowAdsInApp(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_17

    .line 630
    sget-boolean p1, Lcom/foobnix/pdf/info/AppsConfig;->IS_TEST_DEVICE:Z

    if-eqz p1, :cond_16

    .line 632
    new-instance p1, Lcom/google/android/ump/ConsentDebugSettings$Builder;

    invoke-direct {p1, p0}, Lcom/google/android/ump/ConsentDebugSettings$Builder;-><init>(Ljava/lang/Object;)V

    sget-object v0, Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;->DEBUG_GEOGRAPHY_EEA:Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;

    .line 633
    invoke-virtual {p1, v0}, Lcom/google/android/ump/ConsentDebugSettings$Builder;->setDebugGeography(Lcom/google/android/ump/ConsentDebugSettings$DebugGeography;)Lcom/google/android/ump/ConsentDebugSettings$Builder;

    move-result-object p1

    .line 634
    invoke-static {p0}, Lcom/foobnix/pdf/info/ADS;->getByTestID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/google/android/ump/ConsentDebugSettings$Builder;->addTestDeviceHashedId(Ljava/lang/String;)Lcom/google/android/ump/ConsentDebugSettings$Builder;

    move-result-object p1

    .line 635
    invoke-virtual {p1}, Lcom/google/android/ump/ConsentDebugSettings$Builder;->build()Lcom/google/android/ump/ConsentDebugSettings;

    move-result-object p1

    .line 637
    new-instance v0, Lcom/google/android/ump/ConsentRequestParameters$Builder;

    invoke-direct {v0}, Lcom/google/android/ump/ConsentRequestParameters$Builder;-><init>()V

    .line 638
    invoke-virtual {v0, p1}, Lcom/google/android/ump/ConsentRequestParameters$Builder;->setConsentDebugSettings(Lcom/google/android/ump/ConsentDebugSettings;)Lcom/google/android/ump/ConsentRequestParameters$Builder;

    move-result-object p1

    .line 639
    invoke-virtual {p1, v1}, Lcom/google/android/ump/ConsentRequestParameters$Builder;->setTagForUnderAgeOfConsent(Z)Lcom/google/android/ump/ConsentRequestParameters$Builder;

    move-result-object p1

    .line 640
    invoke-virtual {p1}, Lcom/google/android/ump/ConsentRequestParameters$Builder;->build()Lcom/google/android/ump/ConsentRequestParameters;

    move-result-object p1

    .line 641
    const-string v0, "TEST-ads-device true"

    invoke-static {p0}, Lcom/foobnix/pdf/info/ADS;->getByTestID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_9

    .line 643
    :cond_16
    new-instance p1, Lcom/google/android/ump/ConsentRequestParameters$Builder;

    invoke-direct {p1}, Lcom/google/android/ump/ConsentRequestParameters$Builder;-><init>()V

    invoke-virtual {p1, v1}, Lcom/google/android/ump/ConsentRequestParameters$Builder;->setTagForUnderAgeOfConsent(Z)Lcom/google/android/ump/ConsentRequestParameters$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/ump/ConsentRequestParameters$Builder;->build()Lcom/google/android/ump/ConsentRequestParameters;

    move-result-object p1

    .line 644
    const-string v0, "TEST-ads-device false"

    invoke-static {p0}, Lcom/foobnix/pdf/info/ADS;->getByTestID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 646
    :goto_9
    invoke-static {p0}, Lcom/google/android/ump/UserMessagingPlatform;->getConsentInformation(Ljava/lang/Object;)Lcom/google/android/ump/ConsentInformation;

    move-result-object v0

    .line 648
    sget-boolean v2, Lcom/foobnix/pdf/info/AppsConfig;->IS_TEST_DEVICE:Z

    .line 652
    new-instance v2, Lcom/foobnix/ui2/MainTabs2$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lcom/foobnix/ui2/MainTabs2$$ExternalSyntheticLambda3;-><init>(Lcom/foobnix/ui2/MainTabs2;Lcom/google/android/ump/ConsentInformation;)V

    new-instance v3, Lcom/foobnix/ui2/MainTabs2$$ExternalSyntheticLambda4;

    invoke-direct {v3}, Lcom/foobnix/ui2/MainTabs2$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v0, p0, p1, v2, v3}, Lcom/google/android/ump/ConsentInformation;->requestConsentInfoUpdate(Ljava/lang/Object;Lcom/google/android/ump/ConsentRequestParameters;Ljava/lang/Runnable;Lcom/google/android/ump/ConsentInformation$OnConsentInfoUpdateFailureListener;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_a

    :catch_2
    move-exception p1

    .line 661
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_17
    :goto_a
    return-void
.end method

.method public onDestroy()V
    .locals 3

    const-wide/16 v0, 0x0

    .line 827
    sput-wide v0, Lcom/foobnix/drive/GFile;->timeout:J

    .line 828
    invoke-static {p0}, Lcom/foobnix/drive/GFile;->runSyncService(Landroid/app/Activity;)V

    .line 830
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 831
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 834
    :cond_0
    const-string v0, "onDestroy"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "MainTabs"

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 835
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    if-eqz v0, :cond_1

    .line 837
    :try_start_0
    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 839
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 843
    :cond_1
    :goto_0
    sget-object v0, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->ZipApp:Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    invoke-virtual {v0}, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->removeCacheContent()V

    .line 847
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 849
    invoke-super {p0}, Lcom/foobnix/ui2/AdsFragmentActivity;->onDestroy()V

    return-void
.end method

.method public onFinishActivity()V
    .locals 0

    .line 886
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->finish()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    .line 788
    iget-boolean v0, p0, Lcom/foobnix/ui2/MainTabs2;->isEink:Z

    if-nez v0, :cond_0

    .line 789
    invoke-super {p0, p1, p2}, Lcom/foobnix/ui2/AdsFragmentActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 792
    :cond_0
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    if-nez v0, :cond_1

    .line 794
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getScanCode()I

    move-result v0

    :cond_1
    const/4 v1, 0x0

    .line 796
    iput-boolean v1, p0, Lcom/foobnix/ui2/MainTabs2;->isMyKey:Z

    .line 797
    iget-object v1, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    iget-object v2, p0, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v2}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-virtual {v1, v0}, Lcom/foobnix/ui2/fragment/UIFragment;->onKeyDown(I)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p1, 0x1

    .line 798
    iput-boolean p1, p0, Lcom/foobnix/ui2/MainTabs2;->isMyKey:Z

    return p1

    .line 802
    :cond_2
    invoke-super {p0, p1, p2}, Lcom/foobnix/ui2/AdsFragmentActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyLongPress(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 877
    invoke-static {p0, p2}, Lcom/foobnix/pdf/search/view/CloseAppDialog;->checkLongPress(Landroid/content/Context;Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 878
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->closeActivityRunnable:Ljava/lang/Runnable;

    invoke-static {p0, p1}, Lcom/foobnix/pdf/search/view/CloseAppDialog;->show(Landroid/content/Context;Ljava/lang/Runnable;)V

    const/4 p1, 0x1

    return p1

    .line 881
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/foobnix/ui2/AdsFragmentActivity;->onKeyLongPress(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 807
    iget-boolean v0, p0, Lcom/foobnix/ui2/MainTabs2;->isEink:Z

    if-nez v0, :cond_0

    .line 808
    invoke-super {p0, p1, p2}, Lcom/foobnix/ui2/AdsFragmentActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 811
    :cond_0
    iget-boolean v0, p0, Lcom/foobnix/ui2/MainTabs2;->isMyKey:Z

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 815
    :cond_1
    invoke-super {p0, p1, p2}, Lcom/foobnix/ui2/AdsFragmentActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onMessegeBrightness(Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;)V
    .locals 3
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 713
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/ui2/MainTabs2;->toastBrightnessText:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/foobnix/ui2/MainTabs2;->overlay:Landroid/view/View;

    invoke-static {v0, p1, v1, v2}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->onMessegeBrightness(Landroid/os/Handler;Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 3

    .line 203
    const-string v0, "onNewIntent"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "MainTabs"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 205
    const-string v0, "EXTRA_EXIT"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 206
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->finish()V

    return-void

    .line 209
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v0

    const-string v1, "android.intent.category.BROWSABLE"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 210
    invoke-static {p1}, Lcom/cloudrail/si/CloudRail;->setAuthenticationResponse(Landroid/content/Intent;)V

    .line 211
    const-string v0, "CloudRail response"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 213
    new-instance v0, Landroid/content/Intent;

    sget-object v1, Lcom/foobnix/ui2/fragment/UIFragment;->INTENT_TINT_CHANGE:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/foobnix/ui2/MainTabs2;->EXTRA_PAGE_NUMBER:Ljava/lang/String;

    sget-object v2, Lcom/foobnix/pdf/info/wrapper/UITab;->BrowseFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    .line 214
    invoke-static {v2}, Lcom/foobnix/pdf/info/wrapper/UITab;->getCurrentTabIndex(Lcom/foobnix/pdf/info/wrapper/UITab;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    .line 216
    invoke-static {p0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 219
    :cond_1
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/MainTabs2;->checkGoToPage(Landroid/content/Intent;)V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 729
    invoke-super {p0}, Lcom/foobnix/ui2/AdsFragmentActivity;->onPause()V

    .line 731
    invoke-static {p0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/MainTabs2;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 732
    invoke-static {p0}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    .line 733
    invoke-static {p0}, Lcom/foobnix/pdf/info/IMG;->pauseRequests(Landroid/content/Context;)V

    .line 735
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->isEInk()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 736
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    :cond_0
    return-void
.end method

.method protected onPostCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 301
    invoke-super {p0, p1}, Lcom/foobnix/ui2/AdsFragmentActivity;->onPostCreate(Landroid/os/Bundle;)V

    .line 305
    invoke-static {p0}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->applyBrigtness(Landroid/app/Activity;)V

    .line 306
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->overlay:Landroid/view/View;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->updateOverlay(Landroid/view/View;)V

    .line 308
    invoke-static {p0}, Lcom/foobnix/drive/GFile;->runSyncService(Landroid/app/Activity;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 872
    invoke-static {p0, p1, p2, p3}, Lcom/foobnix/pdf/info/Android6;->onRequestPermissionsResult(Landroid/app/Activity;I[Ljava/lang/String;[I)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[II)V
    .locals 0

    .line 225
    invoke-super {p0, p1, p2, p3, p4}, Lcom/foobnix/ui2/AdsFragmentActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[II)V

    const/4 p2, 0x1

    if-ne p1, p2, :cond_1

    .line 227
    array-length p1, p3

    const-string p2, "PermissionGranted"

    if-lez p1, :cond_0

    const/4 p1, 0x0

    aget p1, p3, p1

    if-nez p1, :cond_0

    .line 228
    const-string p1, "Granted"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 229
    invoke-static {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->run(Landroid/content/Context;)V

    return-void

    .line 231
    :cond_0
    const-string p1, "NOT Granted"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method protected onResume()V
    .locals 5

    .line 742
    invoke-super {p0}, Lcom/foobnix/ui2/AdsFragmentActivity;->onResume()V

    const/4 v0, 0x0

    .line 745
    sput-boolean v0, Lcom/foobnix/pdf/info/AppsConfig;->isCloudsEnable:Z

    .line 747
    const-string v1, "onResume"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "MainTabs"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 748
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->isEInk()Z

    move-result v1

    const/16 v2, 0x80

    if-eqz v1, :cond_0

    .line 749
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    .line 751
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 753
    :goto_0
    const-string v1, "FLAG_KEEP_SCREEN_ON"

    const-string v2, "clear"

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "FLAG clearFlags"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 755
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->fullScreenMainMode:I

    invoke-static {p0, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->chooseFullScreen(Landroid/app/Activity;I)V

    .line 756
    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->updateAll()V

    .line 758
    invoke-static {p0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/ui2/MainTabs2;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    new-instance v3, Landroid/content/IntentFilter;

    sget-object v4, Lcom/foobnix/ui2/fragment/UIFragment;->INTENT_TINT_CHANGE:Ljava/lang/String;

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 759
    invoke-virtual {v1, v2, v3}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 760
    iget-object v1, p0, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    if-eqz v1, :cond_1

    .line 761
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2;->isPullToRefreshEnable()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setEnabled(Z)V

    .line 765
    :cond_1
    :try_start_0
    iget-object v1, p0, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    if-eqz v1, :cond_2

    .line 766
    iget-object v2, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v1

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/ui2/fragment/UIFragment;

    .line 767
    invoke-virtual {v1}, Lcom/foobnix/ui2/fragment/UIFragment;->onSelectFragment()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 770
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 772
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->adapter:Lcom/foobnix/ui2/adapter/TabsAdapter2;

    if-eqz v0, :cond_3

    .line 773
    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/TabsAdapter2;->notifyDataSetChanged()V

    .line 776
    :cond_3
    invoke-static {p0}, Lcom/foobnix/pdf/info/IMG;->resumeRequests(Landroid/content/Context;)V

    return-void
.end method

.method public onShowSycn(Lcom/foobnix/pdf/search/activity/msg/MessageSync;)V
    .locals 3
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const/4 v0, 0x0

    .line 693
    :try_start_0
    iget v1, p1, Lcom/foobnix/pdf/search/activity/msg/MessageSync;->state:I

    sget v2, Lcom/foobnix/pdf/search/activity/msg/MessageSync;->STATE_VISIBLE:I

    if-ne v1, v2, :cond_1

    .line 694
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/pdf/info/model/BookCSS;->isSyncAnimation:Z

    if-eqz p1, :cond_0

    .line 695
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->fab:Lcom/foobnix/pdf/info/view/MyProgressBar;

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 697
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-virtual {p1, v0}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void

    .line 698
    :cond_1
    iget p1, p1, Lcom/foobnix/pdf/search/activity/msg/MessageSync;->state:I

    sget v1, Lcom/foobnix/pdf/search/activity/msg/MessageSync;->STATE_FAILE:I

    const/16 v2, 0x8

    if-ne p1, v1, :cond_2

    .line 699
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->fab:Lcom/foobnix/pdf/info/view/MyProgressBar;

    invoke-virtual {p1, v2}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 700
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-virtual {p1, v0}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void

    .line 703
    :cond_2
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->fab:Lcom/foobnix/pdf/info/view/MyProgressBar;

    invoke-virtual {p1, v2}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 704
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-virtual {p1, v0}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 707
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 820
    invoke-super {p0}, Lcom/foobnix/ui2/AdsFragmentActivity;->onStop()V

    .line 821
    sget-object v0, Lorg/ebookdroid/common/settings/books/SharedBooks;->cache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public updateCurrentFragment()V
    .locals 2

    .line 783
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    iget-object v1, p0, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/UIFragment;->onSelectFragment()V

    return-void
.end method
