.class public Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;
.super Lcom/foobnix/ui2/adapter/FileMetaAdapter$ContextViewHolder;
.source "FileMetaAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/adapter/FileMetaAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "StarsLayoutViewHolder"
.end annotation


# instance fields
.field public clearAllRecent:Landroid/widget/TextView;

.field public clearAllStars:Landroid/widget/TextView;

.field public panelRecent:Landroid/view/View;

.field public panelStars:Landroid/view/View;

.field public recentName:Landroid/widget/TextView;

.field public recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field public starredName:Landroid/widget/TextView;

.field public starredNameIcon:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Landroid/view/View;)V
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

    .line 1136
    invoke-direct {p0, p1, p2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$ContextViewHolder;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Landroid/view/View;)V

    .line 1137
    sget p1, Lcom/foobnix/pdf/info/R$id;->recyclerViewStars:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 1138
    sget p1, Lcom/foobnix/pdf/info/R$id;->starredName:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredName:Landroid/widget/TextView;

    .line 1139
    sget p1, Lcom/foobnix/pdf/info/R$id;->starredNameIcon:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredNameIcon:Landroid/widget/ImageView;

    .line 1140
    sget p1, Lcom/foobnix/pdf/info/R$id;->recentName:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->recentName:Landroid/widget/TextView;

    .line 1141
    sget p1, Lcom/foobnix/pdf/info/R$id;->panelStars:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->panelStars:Landroid/view/View;

    .line 1142
    sget p1, Lcom/foobnix/pdf/info/R$id;->panelRecent:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->panelRecent:Landroid/view/View;

    return-void
.end method
