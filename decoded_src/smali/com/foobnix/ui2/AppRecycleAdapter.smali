.class public abstract Lcom/foobnix/ui2/AppRecycleAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "AppRecycleAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "T:",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "TT;>;"
    }
.end annotation


# instance fields
.field protected final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TK;>;"
        }
    .end annotation
.end field

.field protected onItemClickListener:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "TK;>;"
        }
    .end annotation
.end field

.field protected onItemLongClickListener:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "TK;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/foobnix/ui2/AppRecycleAdapter;->items:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public bindItemClickAndLongClickListeners(Landroid/view/View;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "TK;)V"
        }
    .end annotation

    .line 57
    new-instance v0, Lcom/foobnix/ui2/AppRecycleAdapter$1;

    invoke-direct {v0, p0, p2}, Lcom/foobnix/ui2/AppRecycleAdapter$1;-><init>(Lcom/foobnix/ui2/AppRecycleAdapter;Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 66
    new-instance v0, Lcom/foobnix/ui2/AppRecycleAdapter$2;

    invoke-direct {v0, p0, p2}, Lcom/foobnix/ui2/AppRecycleAdapter$2;-><init>(Lcom/foobnix/ui2/AppRecycleAdapter;Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public clearItems()V
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/foobnix/ui2/AppRecycleAdapter;->items:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 36
    invoke-interface {v0}, Ljava/util/List;->clear()V

    :cond_0
    return-void
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TK;"
        }
    .end annotation

    .line 19
    iget-object v0, p0, Lcom/foobnix/ui2/AppRecycleAdapter;->items:Ljava/util/List;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 22
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/AppRecycleAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-lt v0, p1, :cond_1

    .line 23
    iget-object v0, p0, Lcom/foobnix/ui2/AppRecycleAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 25
    :cond_1
    iget-object p1, p0, Lcom/foobnix/ui2/AppRecycleAdapter;->items:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemCount()I
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/foobnix/ui2/AppRecycleAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItemsList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TK;>;"
        }
    .end annotation

    .line 30
    iget-object v0, p0, Lcom/foobnix/ui2/AppRecycleAdapter;->items:Ljava/util/List;

    return-object v0
.end method

.method public setOnItemClickListener(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "TK;>;)V"
        }
    .end annotation

    .line 46
    iput-object p1, p0, Lcom/foobnix/ui2/AppRecycleAdapter;->onItemClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method

.method public setOnItemLongClickListener(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "TK;>;)V"
        }
    .end annotation

    .line 50
    iput-object p1, p0, Lcom/foobnix/ui2/AppRecycleAdapter;->onItemLongClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method
