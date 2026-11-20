.class Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;
.super Landroidx/viewpager/widget/PagerAdapter;
.source "PagerAdapterWrapper.java"


# instance fields
.field private final adapter:Landroidx/viewpager/widget/PagerAdapter;


# direct methods
.method protected constructor <init>(Landroidx/viewpager/widget/PagerAdapter;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->adapter:Landroidx/viewpager/widget/PagerAdapter;

    return-void
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->adapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0, p1, p2, p3}, Landroidx/viewpager/widget/PagerAdapter;->destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    return-void
.end method

.method public finishUpdate(Landroid/view/ViewGroup;)V
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->adapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/PagerAdapter;->finishUpdate(Landroid/view/ViewGroup;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->adapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    return v0
.end method

.method public getInnerAdapter()Landroidx/viewpager/widget/PagerAdapter;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->adapter:Landroidx/viewpager/widget/PagerAdapter;

    return-object v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->adapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/PagerAdapter;->getItemPosition(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->adapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/PagerAdapter;->getPageTitle(I)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public getPageWidth(I)F
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->adapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/PagerAdapter;->getPageWidth(I)F

    move-result p1

    return p1
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->adapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0, p1, p2}, Landroidx/viewpager/widget/PagerAdapter;->instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->adapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0, p1, p2}, Landroidx/viewpager/widget/PagerAdapter;->isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public notifyDataSetChanged()V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->adapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public registerDataSetObserver(Landroid/database/DataSetObserver;)V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->adapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/PagerAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    return-void
.end method

.method public restoreState(Landroid/os/Parcelable;Ljava/lang/ClassLoader;)V
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->adapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0, p1, p2}, Landroidx/viewpager/widget/PagerAdapter;->restoreState(Landroid/os/Parcelable;Ljava/lang/ClassLoader;)V

    return-void
.end method

.method public saveState()Landroid/os/Parcelable;
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->adapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->saveState()Landroid/os/Parcelable;

    move-result-object v0

    return-object v0
.end method

.method public setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->adapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0, p1, p2, p3}, Landroidx/viewpager/widget/PagerAdapter;->setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    return-void
.end method

.method public startUpdate(Landroid/view/ViewGroup;)V
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->adapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/PagerAdapter;->startUpdate(Landroid/view/ViewGroup;)V

    return-void
.end method

.method public unregisterDataSetObserver(Landroid/database/DataSetObserver;)V
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/PagerAdapterWrapper;->adapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/PagerAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    return-void
.end method
