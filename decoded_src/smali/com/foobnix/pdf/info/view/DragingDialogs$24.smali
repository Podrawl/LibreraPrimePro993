.class Lcom/foobnix/pdf/info/view/DragingDialogs$24;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogRecentBooks(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;


# direct methods
.method constructor <init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0

    .line 2654
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$24;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(ILandroid/widget/FrameLayout;II)V

    return-void
.end method


# virtual methods
.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 6

    .line 2656
    sget v0, Lcom/foobnix/pdf/info/R$layout;->fragment_include_library:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 2658
    sget v0, Lcom/foobnix/pdf/info/R$id;->slidingTabs:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/foobnix/pdf/SlidingTabLayout;

    .line 2659
    sget v1, Lcom/foobnix/pdf/info/R$id;->pager:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/viewpager/widget/ViewPager;

    .line 2660
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 2662
    new-instance v4, Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-direct {v4}, Lcom/foobnix/ui2/fragment/SearchFragment2;-><init>()V

    .line 2663
    sget-object v5, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    invoke-virtual {v4, v5}, Lcom/foobnix/ui2/fragment/SearchFragment2;->setArguments(Landroid/os/Bundle;)V

    .line 2664
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2665
    new-instance v4, Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-direct {v4}, Lcom/foobnix/ui2/fragment/BrowseFragment2;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2666
    new-instance v4, Lcom/foobnix/ui2/fragment/RecentFragment2;

    invoke-direct {v4}, Lcom/foobnix/ui2/fragment/RecentFragment2;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2667
    new-instance v4, Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    invoke-direct {v4}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2669
    new-instance v4, Lcom/foobnix/ui2/adapter/TabsAdapter2;

    iget-object v5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$24;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v5}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v5

    check-cast v5, Landroidx/fragment/app/FragmentActivity;

    invoke-direct {v4, v5, v3}, Lcom/foobnix/ui2/adapter/TabsAdapter2;-><init>(Landroidx/fragment/app/FragmentActivity;Ljava/util/List;)V

    .line 2670
    invoke-virtual {v1, v4}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 2672
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/SlidingTabLayout;->setViewPager(Landroidx/viewpager/widget/ViewPager;)V

    .line 2674
    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$24$1;

    invoke-direct {v4, p0, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs$24$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$24;Ljava/util/List;)V

    invoke-virtual {v1, v4}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 2689
    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/SlidingTabLayout;->setVisibility(I)V

    .line 2690
    invoke-virtual {v0}, Lcom/foobnix/pdf/SlidingTabLayout;->init()V

    .line 2692
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$24;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v3, Lcom/foobnix/pdf/info/R$color;->tint_divider:I

    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getColor(I)I

    move-result v2

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/SlidingTabLayout;->setDividerColors([I)V

    const/4 v2, -0x1

    .line 2693
    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/SlidingTabLayout;->setSelectedIndicatorColors([I)V

    .line 2694
    sget v2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/SlidingTabLayout;->setBackgroundColor(I)V

    const/16 v0, 0xa

    .line 2696
    invoke-virtual {v1, v0}, Landroidx/viewpager/widget/ViewPager;->setOffscreenPageLimit(I)V

    .line 2697
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->tabPositionInRecentDialog:I

    invoke-virtual {v1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-object p1
.end method
