.class public Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "EntryAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/adapter/EntryAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "EntryViewHolder"
.end annotation


# instance fields
.field public author:Landroid/widget/TextView;

.field public category:Landroid/widget/TextView;

.field public content:Landroid/widget/TextView;

.field public downloadLinks:Landroid/widget/LinearLayout;

.field public expand:Landroid/widget/TextView;

.field public image:Landroid/widget/ImageView;

.field public links:Landroid/widget/LinearLayout;

.field public parent:Landroid/view/View;

.field public remove:Landroid/widget/ImageView;

.field public title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/foobnix/ui2/adapter/EntryAdapter;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 341
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 342
    sget p1, Lcom/foobnix/pdf/info/R$id;->title:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->title:Landroid/widget/TextView;

    .line 343
    sget p1, Lcom/foobnix/pdf/info/R$id;->author:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->author:Landroid/widget/TextView;

    .line 344
    sget p1, Lcom/foobnix/pdf/info/R$id;->content:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->content:Landroid/widget/TextView;

    .line 345
    sget p1, Lcom/foobnix/pdf/info/R$id;->category:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->category:Landroid/widget/TextView;

    .line 346
    sget p1, Lcom/foobnix/pdf/info/R$id;->expand:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->expand:Landroid/widget/TextView;

    .line 347
    sget p1, Lcom/foobnix/pdf/info/R$id;->links:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->links:Landroid/widget/LinearLayout;

    .line 348
    sget p1, Lcom/foobnix/pdf/info/R$id;->downloadLinks:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->downloadLinks:Landroid/widget/LinearLayout;

    .line 349
    sget p1, Lcom/foobnix/pdf/info/R$id;->image:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->image:Landroid/widget/ImageView;

    .line 350
    sget p1, Lcom/foobnix/pdf/info/R$id;->remove:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->remove:Landroid/widget/ImageView;

    .line 352
    iput-object p2, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->parent:Landroid/view/View;

    return-void
.end method
