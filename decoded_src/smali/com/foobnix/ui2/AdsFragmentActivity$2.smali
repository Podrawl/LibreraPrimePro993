.class Lcom/foobnix/ui2/AdsFragmentActivity$2;
.super Ljava/lang/Object;
.source "AdsFragmentActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/AdsFragmentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/AdsFragmentActivity;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/AdsFragmentActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 75
    iput-object p1, p0, Lcom/foobnix/ui2/AdsFragmentActivity$2;->this$0:Lcom/foobnix/ui2/AdsFragmentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/foobnix/ui2/AdsFragmentActivity$2;->this$0:Lcom/foobnix/ui2/AdsFragmentActivity;

    invoke-virtual {v0}, Lcom/foobnix/ui2/AdsFragmentActivity;->onRewardLoaded()V

    return-void
.end method
