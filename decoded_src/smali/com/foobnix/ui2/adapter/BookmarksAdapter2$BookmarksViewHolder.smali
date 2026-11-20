.class public Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "BookmarksAdapter2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/adapter/BookmarksAdapter2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "BookmarksViewHolder"
.end annotation


# instance fields
.field public cloudImage:Landroid/widget/ImageView;

.field public image:Landroid/widget/ImageView;

.field public page:Landroid/widget/TextView;

.field public parent:Landroidx/cardview/widget/CardView;

.field public remove:Landroid/widget/ImageView;

.field public text:Landroid/widget/TextView;

.field public title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/foobnix/ui2/adapter/BookmarksAdapter2;Landroid/view/View;)V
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

    .line 112
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 113
    sget p1, Lcom/foobnix/pdf/info/R$id;->page:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->page:Landroid/widget/TextView;

    .line 114
    sget p1, Lcom/foobnix/pdf/info/R$id;->title:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->title:Landroid/widget/TextView;

    .line 115
    sget p1, Lcom/foobnix/pdf/info/R$id;->text:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->text:Landroid/widget/TextView;

    .line 116
    sget p1, Lcom/foobnix/pdf/info/R$id;->image:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->image:Landroid/widget/ImageView;

    .line 117
    sget p1, Lcom/foobnix/pdf/info/R$id;->cloudImage:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->cloudImage:Landroid/widget/ImageView;

    .line 118
    sget p1, Lcom/foobnix/pdf/info/R$id;->remove:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->remove:Landroid/widget/ImageView;

    .line 119
    check-cast p2, Landroidx/cardview/widget/CardView;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->parent:Landroidx/cardview/widget/CardView;

    return-void
.end method
