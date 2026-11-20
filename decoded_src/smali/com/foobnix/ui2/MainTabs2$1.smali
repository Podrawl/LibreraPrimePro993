.class Lcom/foobnix/ui2/MainTabs2$1;
.super Ljava/lang/Object;
.source "MainTabs2.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/MainTabs2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/MainTabs2;

.field uiFragment:Lcom/foobnix/ui2/fragment/UIFragment;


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

    .line 122
    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2$1;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 123
    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2$1;->uiFragment:Lcom/foobnix/ui2/fragment/UIFragment;

    return-void
.end method


# virtual methods
.method public check()V
    .locals 2

    .line 153
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$1;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/MainTabs2;->isPullToRefreshEnable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 154
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$1;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object v0, v0, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    iget-object v1, p0, Lcom/foobnix/ui2/MainTabs2$1;->uiFragment:Lcom/foobnix/ui2/fragment/UIFragment;

    instance-of v1, v1, Lcom/foobnix/ui2/fragment/PrefFragment2;

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setEnabled(Z)V

    :cond_0
    return-void
.end method

.method public onPageScrollStateChanged(I)V
    .locals 2

    .line 143
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$1;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/MainTabs2;->isPullToRefreshEnable()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 144
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$1;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object v0, v0, Lcom/foobnix/ui2/MainTabs2;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    if-nez p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setEnabled(Z)V

    .line 146
    :cond_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "onPageSelected onPageScrollStateChanged"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-nez p1, :cond_2

    .line 148
    invoke-virtual {p0}, Lcom/foobnix/ui2/MainTabs2$1;->check()V

    :cond_2
    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    return-void
.end method

.method public onPageSelected(I)V
    .locals 3

    .line 127
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$1;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object v0, v0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/ui2/fragment/UIFragment;

    iput-object v0, p0, Lcom/foobnix/ui2/MainTabs2$1;->uiFragment:Lcom/foobnix/ui2/fragment/UIFragment;

    .line 128
    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/UIFragment;->onSelectFragment()V

    .line 129
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iput p1, v0, Lcom/foobnix/sys/TempHolder;->currentTab:I

    .line 131
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$1;->uiFragment:Lcom/foobnix/ui2/fragment/UIFragment;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "onPageSelected"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 132
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$1;->this$0:Lcom/foobnix/ui2/MainTabs2;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/foobnix/ui2/MainTabs2$1;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object v2, v2, Lcom/foobnix/ui2/MainTabs2;->adapter:Lcom/foobnix/ui2/adapter/TabsAdapter2;

    invoke-virtual {v2, p1}, Lcom/foobnix/ui2/adapter/TabsAdapter2;->getPageTitle(I)Ljava/lang/CharSequence;

    move-result-object p1

    .line 133
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcom/foobnix/ui2/MainTabs2$1;->this$0:Lcom/foobnix/ui2/MainTabs2;

    sget v2, Lcom/foobnix/pdf/info/R$string;->tab_selected:I

    invoke-virtual {v1, v2}, Lcom/foobnix/ui2/MainTabs2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 132
    invoke-static {v0, p1}, Lcom/foobnix/android/utils/Apps;->accessibilityText(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
