.class public Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;
.super Lcom/foobnix/ui2/fragment/UIFragment;
.source "GoogleDriveFragment2.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/ui2/fragment/UIFragment<",
        "Lcom/foobnix/dao2/FileMeta;",
        ">;"
    }
.end annotation


# static fields
.field public static final PAIR:Landroidx/core/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/core/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field currentId:Ljava/lang/String;

.field isEnableSync:Landroid/widget/CheckBox;

.field recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

.field singIn:Landroid/widget/TextView;

.field syncHeader:Landroid/widget/TextView;

.field syncInfo:Landroid/widget/TextView;

.field syncInfo2:Landroid/widget/TextView;

.field topPanel:Landroid/view/View;


# direct methods
.method public static synthetic $r8$lambda$K9hm42nA_6w3ucjOVqBu5Ic-nXw(Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->lambda$onCreateView$0(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$waeWCgXdaHUBiw4gUIRU9Zq3_tQ(Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->lambda$onCreateView$4(Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 45
    new-instance v0, Landroidx/core/util/Pair;

    sget v1, Lcom/foobnix/pdf/info/R$string;->clouds:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_544_cloud:I

    .line 46
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroidx/core/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->PAIR:Landroidx/core/util/Pair;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/foobnix/ui2/fragment/UIFragment;-><init>()V

    return-void
.end method

.method private synthetic lambda$onCreateView$0(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 78
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppSP;->isEnableSync:Z

    if-eqz p2, :cond_1

    .line 79
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 80
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getLastSignedInAccount(Landroid/content/Context;)Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object p1

    if-nez p1, :cond_0

    .line 81
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/drive/GFile;->init(Landroid/app/Activity;)V

    return-void

    .line 83
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/drive/GFile;->runSyncService(Landroid/app/Activity;)V

    :cond_1
    return-void
.end method

.method static synthetic lambda$onCreateView$1(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 93
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p0

    iput-boolean p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->isSyncPullToRefresh:Z

    return-void
.end method

.method static synthetic lambda$onCreateView$2(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 98
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p0

    iput-boolean p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->isSyncWifiOnly:Z

    return-void
.end method

.method static synthetic lambda$onCreateView$3(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 104
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p0

    iput-boolean p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->isSyncAnimation:Z

    return-void
.end method

.method private synthetic lambda$onCreateView$4(Landroid/view/View;)V
    .locals 5

    .line 89
    new-instance p1, Landroid/widget/CheckBox;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 90
    sget v0, Lcom/foobnix/pdf/info/R$string;->pull_to_start_sync:I

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setText(I)V

    .line 91
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->isSyncPullToRefresh:Z

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 92
    new-instance v0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 95
    new-instance v0, Landroid/widget/CheckBox;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 96
    sget v1, Lcom/foobnix/pdf/info/R$string;->wifi_sync_only:I

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setText(I)V

    .line 97
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->isSyncWifiOnly:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 98
    new-instance v1, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 101
    new-instance v1, Landroid/widget/CheckBox;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 102
    sget v2, Lcom/foobnix/pdf/info/R$string;->animate_sync_progress:I

    invoke-virtual {p0, v2}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 103
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->isSyncAnimation:Z

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 104
    new-instance v2, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 107
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [Landroid/view/View;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 p1, 0x1

    aput-object v0, v3, p1

    const/4 p1, 0x2

    aput-object v1, v3, p1

    const/4 p1, 0x0

    invoke-static {v2, p1, v3}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showViewDialog(Landroid/app/Activity;Ljava/lang/Runnable;[Landroid/view/View;)Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public getNameAndIconRes()Landroidx/core/util/Pair;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/core/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 49
    sget-object v0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->PAIR:Landroidx/core/util/Pair;

    return-object v0
.end method

.method public notifyFragment()V
    .locals 0

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 59
    sget p3, Lcom/foobnix/pdf/info/R$layout;->fragment_google_drive:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 61
    sget p2, Lcom/foobnix/pdf/info/R$id;->topPanel:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->topPanel:Landroid/view/View;

    .line 63
    sget p2, Lcom/foobnix/pdf/info/R$id;->signIn:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->singIn:Landroid/widget/TextView;

    .line 64
    sget p2, Lcom/foobnix/pdf/info/R$id;->syncInfo:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->syncInfo:Landroid/widget/TextView;

    .line 65
    sget p2, Lcom/foobnix/pdf/info/R$id;->syncInfo2:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->syncInfo2:Landroid/widget/TextView;

    .line 66
    sget p2, Lcom/foobnix/pdf/info/R$id;->syncHeader:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->syncHeader:Landroid/widget/TextView;

    .line 68
    sget p2, Lcom/foobnix/pdf/info/R$id;->recyclerView:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 70
    new-instance p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-direct {p2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;-><init>()V

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    const/4 p3, 0x1

    .line 71
    iput p3, p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue:I

    .line 72
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p0, p2}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->bindAdapter(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    .line 73
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p0, p2}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->bindAuthorsSeriesAdapter(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    .line 75
    sget p2, Lcom/foobnix/pdf/info/R$id;->isEnableSync:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->isEnableSync:Landroid/widget/CheckBox;

    .line 76
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p3

    iget-boolean p3, p3, Lcom/foobnix/model/AppSP;->isEnableSync:Z

    invoke-virtual {p2, p3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 77
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->isEnableSync:Landroid/widget/CheckBox;

    new-instance p3, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$$ExternalSyntheticLambda3;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$$ExternalSyntheticLambda3;-><init>(Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 88
    sget p2, Lcom/foobnix/pdf/info/R$id;->isEnableSyncSettings:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$$ExternalSyntheticLambda4;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$$ExternalSyntheticLambda4;-><init>(Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p2, 0x0

    .line 110
    invoke-virtual {p0, p2}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->updateSyncInfo(Lcom/foobnix/pdf/search/activity/msg/GDriveSycnEvent;)V

    .line 112
    new-instance p3, Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-direct {p3}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;-><init>()V

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    .line 113
    new-instance v0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$1;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$1;-><init>(Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;)V

    invoke-virtual {p3, v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnItemClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 123
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p3

    iget-object p3, p3, Lcom/foobnix/model/AppSP;->syncRootID:Ljava/lang/String;

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->currentId:Ljava/lang/String;

    .line 125
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p3

    iget p3, p3, Lcom/foobnix/model/AppState;->recentMode:I

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p0, p3, p2, v0, p2}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->onGridList(ILandroid/widget/ImageView;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/ui2/adapter/AuthorsAdapter2;)V

    .line 126
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->populate()V

    .line 128
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->topPanel:Landroid/view/View;

    sget p3, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {p2, p3}, Lcom/foobnix/pdf/info/TintUtil;->setBackgroundFillColor(Landroid/view/View;I)V

    .line 129
    sget p2, Lcom/foobnix/pdf/info/R$id;->isEnableSyncSettings:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    sget p3, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {p2, p3}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return-object p1
.end method

.method public onSync(Lcom/foobnix/pdf/search/activity/msg/MessageSync;)V
    .locals 4
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 218
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->populate()V

    .line 220
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-wide v0, p1, Lcom/foobnix/model/AppSP;->syncTime:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_3

    .line 222
    new-instance p1, Ljava/util/Date;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-wide v0, v0, Lcom/foobnix/model/AppSP;->syncTime:J

    invoke-direct {p1, v0, v1}, Ljava/util/Date;-><init>(J)V

    .line 224
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-wide v0, v0, Lcom/foobnix/model/AppSP;->syncTime:J

    invoke-static {v0, v1}, Landroid/text/format/DateUtils;->isToday(J)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 225
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v1, Lcom/foobnix/pdf/info/R$string;->today:I

    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/text/DateFormat;->getTimeInstance()Ljava/text/DateFormat;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 227
    :cond_0
    invoke-static {}, Ljava/text/DateFormat;->getDateTimeInstance()Ljava/text/DateFormat;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    .line 230
    :goto_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->syncTimeStatus:I

    sget v1, Lcom/foobnix/pdf/search/activity/msg/MessageSync;->STATE_SUCCESS:I

    if-ne v0, v1, :cond_1

    .line 231
    sget v0, Lcom/foobnix/pdf/info/R$string;->success:I

    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 232
    :cond_1
    sget v0, Lcom/foobnix/pdf/info/R$string;->fail:I

    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 233
    :goto_1
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppSP;->syncTimeStatus:I

    sget v2, Lcom/foobnix/pdf/search/activity/msg/MessageSync;->STATE_VISIBLE:I

    if-ne v1, v2, :cond_2

    .line 234
    const-string v0, "..."

    .line 237
    :cond_2
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->syncInfo2:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " - "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 238
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->syncInfo2:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 240
    :cond_3
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->syncInfo2:Landroid/widget/TextView;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 241
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->syncInfo2:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 242
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->syncHeader:Landroid/widget/TextView;

    sget v0, Lcom/foobnix/pdf/info/R$string;->clouds:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public onTintChanged()V
    .locals 2

    .line 247
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->topPanel:Landroid/view/View;

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setBackgroundFillColor(Landroid/view/View;I)V

    return-void
.end method

.method public populateDataInUI(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;)V"
        }
    .end annotation

    .line 170
    const-string v0, "GDrive"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 171
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    if-eqz v0, :cond_0

    .line 172
    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 173
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 174
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public prepareDataInBackground()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 180
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppSP;->syncRootID:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 181
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 184
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->currentId:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/drive/GFile;->getFiles(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 186
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 189
    new-instance v2, Lcom/foobnix/dao2/FileMeta;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppSP;->syncRootID:Ljava/lang/String;

    invoke-direct {v2, v3}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x3

    .line 190
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 191
    const-string v4, "Home"

    invoke-virtual {v2, v4}, Lcom/foobnix/dao2/FileMeta;->setPathTxt(Ljava/lang/String;)V

    .line 192
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 195
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/api/services/drive/model/File;

    .line 196
    invoke-virtual {v2}, Lcom/google/api/services/drive/model/File;->getMimeType()Ljava/lang/String;

    move-result-object v4

    const-string v5, "application/vnd.google-apps.folder"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 197
    new-instance v4, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v2}, Lcom/google/api/services/drive/model/File;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    .line 198
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 199
    invoke-virtual {v2}, Lcom/google/api/services/drive/model/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/foobnix/dao2/FileMeta;->setPathTxt(Ljava/lang/String;)V

    .line 200
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 203
    :cond_1
    new-instance v4, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v2}, Lcom/google/api/services/drive/model/File;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x2

    .line 204
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 205
    invoke-virtual {v2}, Lcom/google/api/services/drive/model/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/foobnix/dao2/FileMeta;->setTitle(Ljava/lang/String;)V

    .line 206
    invoke-virtual {v2}, Lcom/google/api/services/drive/model/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/foobnix/dao2/FileMeta;->setPathTxt(Ljava/lang/String;)V

    .line 207
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_2
    return-object v1

    :catch_0
    move-exception v0

    .line 212
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public resetFragment()V
    .locals 0

    .line 256
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->populate()V

    return-void
.end method

.method public updateSyncInfo(Lcom/foobnix/pdf/search/activity/msg/GDriveSycnEvent;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 134
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/drive/GFile;->getDisplayInfo(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 136
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 137
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iput-boolean v1, p1, Lcom/foobnix/model/AppSP;->isEnableSync:Z

    .line 138
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->syncInfo:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 139
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->singIn:Landroid/widget/TextView;

    sget v0, Lcom/foobnix/pdf/info/R$string;->sign_in:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 140
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->singIn:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 141
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->singIn:Landroid/widget/TextView;

    new-instance v0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$2;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$2;-><init>(Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 148
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->syncInfo:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 149
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->syncInfo:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 150
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->singIn:Landroid/widget/TextView;

    sget v0, Lcom/foobnix/pdf/info/R$string;->sign_out:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 151
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->singIn:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 153
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->singIn:Landroid/widget/TextView;

    new-instance v0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$3;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$3;-><init>(Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 164
    :goto_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->isEnableSync:Landroid/widget/CheckBox;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isEnableSync:Z

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    const/4 p1, 0x0

    .line 166
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->onSync(Lcom/foobnix/pdf/search/activity/msg/MessageSync;)V

    return-void
.end method
