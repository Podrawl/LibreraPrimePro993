.class Lcom/foobnix/ui2/fragment/UIFragment$6;
.super Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
.source "UIFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/UIFragment;->onGridList(ILandroid/widget/ImageView;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/ui2/adapter/AuthorsAdapter2;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$num:I

.field final synthetic val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/UIFragment;Lcom/foobnix/ui2/adapter/FileMetaAdapter;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 401
    iput-object p2, p0, Lcom/foobnix/ui2/fragment/UIFragment$6;->val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    iput p3, p0, Lcom/foobnix/ui2/fragment/UIFragment$6;->val$num:I

    invoke-direct {p0}, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;-><init>()V

    return-void
.end method


# virtual methods
.method public getSpanSize(I)I
    .locals 2

    const/4 v0, 0x1

    if-ltz p1, :cond_5

    .line 406
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/UIFragment$6;->val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemCount()I

    move-result v1

    if-lt p1, v1, :cond_0

    goto :goto_0

    .line 410
    :cond_0
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/UIFragment$6;->val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v1, p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemViewType(I)I

    move-result p1

    const/4 v1, 0x5

    if-ne p1, v1, :cond_1

    .line 412
    iget p1, p0, Lcom/foobnix/ui2/fragment/UIFragment$6;->val$num:I

    return p1

    :cond_1
    const/16 v1, 0x9

    if-ne p1, v1, :cond_2

    return v0

    :cond_2
    const/16 v1, 0x8

    if-ne p1, v1, :cond_3

    .line 419
    iget p1, p0, Lcom/foobnix/ui2/fragment/UIFragment$6;->val$num:I

    return p1

    :cond_3
    const/16 v1, 0xa

    if-ne p1, v1, :cond_4

    .line 422
    iget p1, p0, Lcom/foobnix/ui2/fragment/UIFragment$6;->val$num:I

    return p1

    :cond_4
    const/4 v1, 0x6

    if-ne p1, v1, :cond_5

    .line 425
    iget p1, p0, Lcom/foobnix/ui2/fragment/UIFragment$6;->val$num:I

    return p1

    :cond_5
    :goto_0
    return v0
.end method
