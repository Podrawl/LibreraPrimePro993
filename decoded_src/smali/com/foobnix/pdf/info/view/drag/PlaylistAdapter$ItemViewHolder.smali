.class public Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "PlaylistAdapter.java"

# interfaces
.implements Lcom/foobnix/pdf/info/view/drag/ItemTouchHelperViewHolder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ItemViewHolder"
.end annotation


# instance fields
.field public final imageDrag:Landroid/widget/ImageView;

.field public final imageView:Lcom/foobnix/pdf/info/view/UnderlineImageView;

.field public final parent:Landroid/view/View;

.field public final textView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 2

    .line 154
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 155
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->parent:Landroid/view/View;

    .line 156
    sget v0, Lcom/foobnix/pdf/info/R$id;->text1:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->textView:Landroid/widget/TextView;

    .line 157
    sget v0, Lcom/foobnix/pdf/info/R$id;->image1:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/foobnix/pdf/info/view/UnderlineImageView;

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->imageView:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    .line 158
    sget v0, Lcom/foobnix/pdf/info/R$id;->imageDrag:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->imageDrag:Landroid/widget/ImageView;

    const/4 v1, 0x0

    .line 160
    invoke-virtual {p1, v1}, Landroid/view/View;->setHapticFeedbackEnabled(Z)V

    if-eqz v0, :cond_0

    .line 162
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setHapticFeedbackEnabled(Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onItemClear()V
    .locals 0

    return-void
.end method

.method public onItemSelected()V
    .locals 0

    return-void
.end method
