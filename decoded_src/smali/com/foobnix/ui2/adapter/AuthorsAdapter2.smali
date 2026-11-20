.class public Lcom/foobnix/ui2/adapter/AuthorsAdapter2;
.super Lcom/foobnix/ui2/AppRecycleAdapter;
.source "AuthorsAdapter2.java"

# interfaces
.implements Lcom/foobnix/ui2/fast/FastScroller$SectionIndexer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/ui2/AppRecycleAdapter<",
        "Ljava/lang/String;",
        "Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;",
        ">;",
        "Lcom/foobnix/ui2/fast/FastScroller$SectionIndexer;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/foobnix/ui2/AppRecycleAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getSectionText(I)Ljava/lang/String;
    .locals 1

    .line 70
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/AuthorsAdapter2;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->getFirstLetter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 72
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 73
    const-string p1, ""

    return-object p1
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 23
    check-cast p1, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/ui2/adapter/AuthorsAdapter2;->onBindViewHolder(Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;I)V
    .locals 0

    .line 63
    invoke-virtual {p0, p2}, Lcom/foobnix/ui2/adapter/AuthorsAdapter2;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 64
    invoke-virtual {p1, p1, p2}, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;->onBindViewHolder(Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 23
    invoke-virtual {p0, p1, p2}, Lcom/foobnix/ui2/adapter/AuthorsAdapter2;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;
    .locals 2

    .line 57
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/foobnix/pdf/info/R$layout;->browse_author:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 58
    new-instance p2, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;-><init>(Lcom/foobnix/ui2/adapter/AuthorsAdapter2;Landroid/view/View;)V

    return-object p2
.end method
