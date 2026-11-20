.class Lcom/foobnix/ui2/MainTabs2$4;
.super Ljava/lang/Object;
.source "MainTabs2.java"

# interfaces
.implements Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/MainTabs2;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/MainTabs2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/MainTabs2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 374
    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2$4;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRefresh()V
    .locals 2

    .line 377
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$4;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object v0, v0, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 378
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$4;->this$0:Lcom/foobnix/ui2/MainTabs2;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/foobnix/drive/GFile;->runSyncService(Landroid/app/Activity;Z)V

    return-void
.end method
