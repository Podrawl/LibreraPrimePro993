.class Lcom/foobnix/ui2/AdsFragmentActivity$1;
.super Landroidx/activity/OnBackPressedCallback;
.source "AdsFragmentActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/AdsFragmentActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/AdsFragmentActivity;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/AdsFragmentActivity;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 52
    iput-object p1, p0, Lcom/foobnix/ui2/AdsFragmentActivity$1;->this$0:Lcom/foobnix/ui2/AdsFragmentActivity;

    invoke-direct {p0, p2}, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/foobnix/ui2/AdsFragmentActivity$1;->this$0:Lcom/foobnix/ui2/AdsFragmentActivity;

    invoke-virtual {v0}, Lcom/foobnix/ui2/AdsFragmentActivity;->onBackPressedAction()V

    return-void
.end method
