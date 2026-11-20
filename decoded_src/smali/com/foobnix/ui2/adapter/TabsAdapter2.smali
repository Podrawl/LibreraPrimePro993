.class public Lcom/foobnix/ui2/adapter/TabsAdapter2;
.super Landroidx/fragment/app/FragmentStatePagerAdapter;
.source "TabsAdapter2.java"


# instance fields
.field a:Landroidx/fragment/app/FragmentActivity;

.field private tabFragments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/foobnix/ui2/fragment/UIFragment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentActivity;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/fragment/app/FragmentActivity;",
            "Ljava/util/List<",
            "Lcom/foobnix/ui2/fragment/UIFragment;",
            ">;)V"
        }
    .end annotation

    .line 19
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-direct {p0, v0}, Landroidx/fragment/app/FragmentStatePagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    .line 20
    iput-object p2, p0, Lcom/foobnix/ui2/adapter/TabsAdapter2;->tabFragments:Ljava/util/List;

    .line 21
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/TabsAdapter2;->a:Landroidx/fragment/app/FragmentActivity;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/TabsAdapter2;->tabFragments:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getIconResId(I)I
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/TabsAdapter2;->tabFragments:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/UIFragment;->getNameAndIconRes()Landroidx/core/util/Pair;

    move-result-object p1

    iget-object p1, p1, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/TabsAdapter2;->tabFragments:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/fragment/app/Fragment;

    return-object p1
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .locals 2

    .line 37
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/TabsAdapter2;->a:Landroidx/fragment/app/FragmentActivity;

    iget-object v1, p0, Lcom/foobnix/ui2/adapter/TabsAdapter2;->tabFragments:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/UIFragment;->getNameAndIconRes()Landroidx/core/util/Pair;

    move-result-object p1

    iget-object p1, p1, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public restoreState(Landroid/os/Parcelable;Ljava/lang/ClassLoader;)V
    .locals 0

    return-void
.end method

.method public saveState()Landroid/os/Parcelable;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
