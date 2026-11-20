.class Lcom/foobnix/ui2/fragment/UIFragment$5;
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

    .line 348
    iput-object p2, p0, Lcom/foobnix/ui2/fragment/UIFragment$5;->val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    iput p3, p0, Lcom/foobnix/ui2/fragment/UIFragment$5;->val$num:I

    invoke-direct {p0}, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;-><init>()V

    return-void
.end method


# virtual methods
.method public getSpanSize(I)I
    .locals 3

    const/4 v0, 0x1

    if-ltz p1, :cond_c

    .line 352
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/UIFragment$5;->val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemCount()I

    move-result v1

    if-lt p1, v1, :cond_0

    goto :goto_1

    .line 356
    :cond_0
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/UIFragment$5;->val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v1, p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemViewType(I)I

    move-result p1

    const/4 v1, 0x5

    if-ne p1, v1, :cond_1

    .line 358
    iget p1, p0, Lcom/foobnix/ui2/fragment/UIFragment$5;->val$num:I

    return p1

    :cond_1
    const/16 v1, 0x9

    if-ne p1, v1, :cond_2

    return v0

    :cond_2
    const/16 v1, 0x8

    if-ne p1, v1, :cond_3

    .line 365
    iget p1, p0, Lcom/foobnix/ui2/fragment/UIFragment$5;->val$num:I

    return p1

    :cond_3
    const/16 v1, 0xa

    if-ne p1, v1, :cond_4

    .line 368
    iget p1, p0, Lcom/foobnix/ui2/fragment/UIFragment$5;->val$num:I

    return p1

    :cond_4
    const/4 v1, 0x3

    if-eq p1, v1, :cond_8

    const/16 v2, 0xb

    if-ne p1, v2, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x7

    if-ne p1, v1, :cond_6

    .line 382
    iget p1, p0, Lcom/foobnix/ui2/fragment/UIFragment$5;->val$num:I

    return p1

    :cond_6
    const/4 v1, 0x6

    if-ne p1, v1, :cond_7

    .line 384
    iget p1, p0, Lcom/foobnix/ui2/fragment/UIFragment$5;->val$num:I

    return p1

    :cond_7
    return v0

    .line 371
    :cond_8
    :goto_0
    iget p1, p0, Lcom/foobnix/ui2/fragment/UIFragment$5;->val$num:I

    if-ne p1, v0, :cond_9

    return v0

    :cond_9
    const/4 v2, 0x2

    if-ne p1, v2, :cond_a

    return v0

    :cond_a
    if-ne p1, v1, :cond_b

    return v1

    :cond_b
    return v2

    :cond_c
    :goto_1
    return v0
.end method
