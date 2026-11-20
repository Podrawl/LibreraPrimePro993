.class Lcom/foobnix/ui2/MainTabs2$6;
.super Ljava/lang/Object;
.source "MainTabs2.java"

# interfaces
.implements Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;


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

    .line 459
    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2$6;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDrawerClosed(Landroid/view/View;)V
    .locals 2

    const/4 p1, 0x0

    .line 483
    new-array v0, p1, [Ljava/lang/Object;

    const-string v1, "drawerLayout-onDrawerClosed"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 485
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$6;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object v0, v0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    iget-object v1, p0, Lcom/foobnix/ui2/MainTabs2$6;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object v1, v1, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/UIFragment;->onSelectFragment()V

    .line 487
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$6;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object v1, v0, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-static {v0, v1}, Lcom/foobnix/ui2/MainTabs2;->isPullToRefreshEnable(Landroid/content/Context;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 488
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$6;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object v0, v0, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setEnabled(Z)V

    .line 489
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$6;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object v0, v0, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 491
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$6;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object v0, v0, Lcom/foobnix/ui2/MainTabs2;->fab:Lcom/foobnix/pdf/info/view/MyProgressBar;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyProgressBar;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setDrawableTint(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 493
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public onDrawerOpened(Landroid/view/View;)V
    .locals 2

    const/4 p1, 0x0

    .line 475
    new-array v0, p1, [Ljava/lang/Object;

    const-string v1, "drawerLayout-onDrawerOpened"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 476
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isEnableSync:Z

    if-eqz v0, :cond_0

    .line 477
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$6;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object v0, v0, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-virtual {v0, p1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setEnabled(Z)V

    :cond_0
    return-void
.end method

.method public onDrawerSlide(Landroid/view/View;F)V
    .locals 1

    const/4 p1, 0x0

    .line 467
    new-array p2, p1, [Ljava/lang/Object;

    const-string v0, "drawerLayout-onDrawerSlide"

    invoke-static {v0, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 468
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p2

    iget-boolean p2, p2, Lcom/foobnix/model/AppSP;->isEnableSync:Z

    if-eqz p2, :cond_0

    .line 469
    iget-object p2, p0, Lcom/foobnix/ui2/MainTabs2$6;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object p2, p2, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-virtual {p2, p1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setEnabled(Z)V

    :cond_0
    return-void
.end method

.method public onDrawerStateChanged(I)V
    .locals 1

    .line 462
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "drawerLayout-onDrawerStateChanged"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method
