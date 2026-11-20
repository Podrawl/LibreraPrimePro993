.class Lcom/foobnix/ui2/MainTabs2$12;
.super Landroid/content/BroadcastReceiver;
.source "MainTabs2.java"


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

    .line 917
    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2$12;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 920
    sget-object p1, Lcom/foobnix/ui2/MainTabs2;->EXTRA_PAGE_NUMBER:Ljava/lang/String;

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-eq p1, v0, :cond_2

    if-ltz p1, :cond_0

    .line 923
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$12;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object v0, v0, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 926
    :cond_0
    sget-object p1, Lcom/foobnix/ui2/MainTabs2;->EXTRA_NOTIFY_REFRESH:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 927
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2$12;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/MainTabs2;->onResume()V

    :cond_1
    return-void

    .line 930
    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 p2, 0x3

    if-ne p1, p2, :cond_3

    .line 931
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2$12;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object p1, p1, Lcom/foobnix/ui2/MainTabs2;->imageMenu:Landroid/widget/ImageView;

    sget p2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {p1, p2}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 932
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2$12;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-static {p1}, Lcom/foobnix/ui2/MainTabs2;->-$$Nest$fgetindicator(Lcom/foobnix/ui2/MainTabs2;)Lcom/foobnix/pdf/SlidingTabLayout;

    move-result-object p1

    sget p2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    filled-new-array {p2}, [I

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/SlidingTabLayout;->setSelectedIndicatorColors([I)V

    .line 933
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2$12;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-static {p1}, Lcom/foobnix/ui2/MainTabs2;->-$$Nest$fgetindicator(Lcom/foobnix/ui2/MainTabs2;)Lcom/foobnix/pdf/SlidingTabLayout;

    move-result-object p1

    sget p2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    filled-new-array {p2}, [I

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/SlidingTabLayout;->setDividerColors([I)V

    .line 934
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2$12;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-static {p1}, Lcom/foobnix/ui2/MainTabs2;->-$$Nest$fgetindicator(Lcom/foobnix/ui2/MainTabs2;)Lcom/foobnix/pdf/SlidingTabLayout;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/ui2/MainTabs2$12;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object p2, p2, Lcom/foobnix/ui2/MainTabs2;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p2}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/SlidingTabLayout;->updateIcons(I)V

    return-void

    .line 936
    :cond_3
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2$12;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-static {p1}, Lcom/foobnix/ui2/MainTabs2;->-$$Nest$fgetindicator(Lcom/foobnix/ui2/MainTabs2;)Lcom/foobnix/pdf/SlidingTabLayout;

    move-result-object p1

    sget p2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/SlidingTabLayout;->setBackgroundColor(I)V

    .line 937
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2$12;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object p1, p1, Lcom/foobnix/ui2/MainTabs2;->imageMenuParent:Landroid/view/View;

    sget p2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method
