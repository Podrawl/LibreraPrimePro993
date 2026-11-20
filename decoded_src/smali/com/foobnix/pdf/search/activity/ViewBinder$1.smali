.class Lcom/foobnix/pdf/search/activity/ViewBinder$1;
.super Ljava/lang/Object;
.source "ViewBinder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/ViewBinder;->initRewardButton(Lcom/foobnix/ui2/AdsFragmentActivity;I)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Lcom/foobnix/ui2/AdsFragmentActivity;

.field final synthetic val$showRewardVideo:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/AdsFragmentActivity;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 52
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/ViewBinder$1;->val$a:Lcom/foobnix/ui2/AdsFragmentActivity;

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/ViewBinder$1;->val$showRewardVideo:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onClick$0(Landroid/widget/TextView;Lcom/google/android/gms/ads/rewarded/RewardItem;)V
    .locals 0

    const/16 p1, 0x8

    .line 57
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 55
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/ViewBinder$1;->val$a:Lcom/foobnix/ui2/AdsFragmentActivity;

    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ViewBinder$1;->val$showRewardVideo:Landroid/widget/TextView;

    new-instance v1, Lcom/foobnix/pdf/search/activity/ViewBinder$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/foobnix/pdf/search/activity/ViewBinder$1$$ExternalSyntheticLambda0;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p1, v1}, Lcom/foobnix/ui2/AdsFragmentActivity;->showRewardVideo(Lcom/google/android/gms/ads/OnUserEarnedRewardListener;)V

    return-void
.end method
