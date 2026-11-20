.class public final synthetic Lcom/foobnix/pdf/search/activity/ViewBinder$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/android/gms/ads/OnUserEarnedRewardListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/ViewBinder$1$$ExternalSyntheticLambda0;->f$0:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onUserEarnedReward(Lcom/google/android/gms/ads/rewarded/RewardItem;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ViewBinder$1$$ExternalSyntheticLambda0;->f$0:Landroid/widget/TextView;

    invoke-static {v0, p1}, Lcom/foobnix/pdf/search/activity/ViewBinder$1;->lambda$onClick$0(Landroid/widget/TextView;Lcom/google/android/gms/ads/rewarded/RewardItem;)V

    return-void
.end method
