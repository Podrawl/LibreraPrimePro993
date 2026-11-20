.class public Lcom/foobnix/pdf/info/presentation/OutlineAdapter;
.super Landroid/widget/BaseAdapter;
.source "OutlineAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/pdf/info/presentation/OutlineAdapter$ItemListener;,
        Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;,
        Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;
    }
.end annotation


# instance fields
.field private final collapseListener:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;

.field private final context:Landroid/content/Context;

.field private currentId:I

.field private final itemListener:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$ItemListener;

.field private final mapping:Landroid/util/SparseIntArray;

.field private final objects:[Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

.field private pages:I

.field private final states:[Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;


# direct methods
.method static bridge synthetic -$$Nest$fgetstates(Lcom/foobnix/pdf/info/presentation/OutlineAdapter;)[Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->states:[Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputcurrentId(Lcom/foobnix/pdf/info/presentation/OutlineAdapter;I)V
    .locals 0

    iput p1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->currentId:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;I)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;",
            ">;",
            "Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;",
            "I)V"
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 30
    new-instance v0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$ItemListener;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$ItemListener;-><init>(Lcom/foobnix/pdf/info/presentation/OutlineAdapter;)V

    iput-object v0, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->itemListener:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$ItemListener;

    .line 31
    new-instance v0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;-><init>(Lcom/foobnix/pdf/info/presentation/OutlineAdapter;Lcom/foobnix/pdf/info/presentation/OutlineAdapter-IA;)V

    iput-object v0, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->collapseListener:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;

    .line 36
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->mapping:Landroid/util/SparseIntArray;

    .line 41
    iput-object p1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->context:Landroid/content/Context;

    .line 42
    iput p4, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->pages:I

    .line 43
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    invoke-interface {p2, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    iput-object p1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->objects:[Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    .line 44
    array-length p1, p1

    new-array p1, p1, [Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    iput-object p1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->states:[Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    const/4 p1, 0x0

    move p4, p1

    move v0, p4

    .line 47
    :goto_0
    iget-object v1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->objects:[Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    array-length v1, v1

    const/4 v2, 0x1

    if-ge p4, v1, :cond_1

    .line 48
    iget-object v1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->mapping:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p4, p4}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v1, p4, 0x1

    .line 50
    iget-object v3, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->objects:[Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    array-length v4, v3

    if-ge v1, v4, :cond_0

    aget-object v3, v3, p4

    iget v3, v3, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->level:I

    iget-object v4, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->objects:[Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    aget-object v4, v4, v1

    iget v4, v4, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->level:I

    if-ge v3, v4, :cond_0

    .line 51
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->states:[Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    sget-object v3, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;->COLLAPSED:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    aput-object v3, v0, p4

    move v0, v2

    goto :goto_1

    .line 54
    :cond_0
    iget-object v2, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->states:[Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    sget-object v3, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;->LEAF:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    aput-object v3, v2, p4

    :goto_1
    move p4, v1

    goto :goto_0

    :cond_1
    if-eqz p3, :cond_2

    .line 58
    invoke-interface {p2, p3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p2

    goto :goto_2

    :cond_2
    move p2, v2

    :goto_2
    iput p2, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->currentId:I

    if-eqz v0, :cond_4

    .line 61
    :goto_3
    invoke-virtual {p0, p2}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->getParentId(I)I

    move-result p2

    const/4 p3, -0x1

    if-eq p2, p3, :cond_3

    .line 62
    iget-object p3, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->states:[Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    sget-object p4, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;->EXPANDED:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    aput-object p4, p3, p2

    goto :goto_3

    .line 64
    :cond_3
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->rebuild()V

    .line 65
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->getCount()I

    move-result p2

    if-ne p2, v2, :cond_4

    iget-object p2, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->states:[Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    aget-object p2, p2, p1

    sget-object p3, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;->COLLAPSED:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    if-ne p2, p3, :cond_4

    .line 66
    iget-object p2, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->states:[Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    sget-object p3, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;->EXPANDED:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    aput-object p3, p2, p1

    .line 67
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->rebuild()V

    :cond_4
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->mapping:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    return v0
.end method

.method public getCurrentId()I
    .locals 1

    .line 204
    iget v0, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->currentId:I

    return v0
.end method

.method public getItem(I)Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;
    .locals 2

    .line 115
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->mapping:Landroid/util/SparseIntArray;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p1

    if-ltz p1, :cond_0

    .line 116
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->objects:[Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    array-length v1, v0

    if-ge p1, v1, :cond_0

    aget-object p1, v0, p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 28
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->getItem(I)Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;)I
    .locals 3

    .line 134
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->objects:[Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    array-length v0, v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 135
    iget-object v2, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->objects:[Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    aget-object v2, v2, v1

    if-ne p1, v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 121
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->mapping:Landroid/util/SparseIntArray;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p1

    int-to-long v0, p1

    return-wide v0
.end method

.method public getItemPosition(Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;)I
    .locals 3

    .line 125
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 126
    invoke-virtual {p0, v1}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->getItem(I)Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    move-result-object v2

    if-ne p1, v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public getParentId(I)I
    .locals 2

    .line 75
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->objects:[Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    aget-object v0, v0, p1

    iget v0, v0, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->level:I

    add-int/lit8 p1, p1, -0x1

    :goto_0
    if-ltz p1, :cond_1

    .line 77
    iget-object v1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->objects:[Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    aget-object v1, v1, p1

    iget v1, v1, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->level:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-ge v1, v0, :cond_0

    return p1

    :cond_0
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 82
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    .line 144
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->getItemId(I)J

    move-result-wide v0

    long-to-int p2, v0

    .line 150
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$layout;->outline_item:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    .line 152
    sget v0, Lcom/foobnix/pdf/info/R$id;->outline_title:I

    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 153
    sget v1, Lcom/foobnix/pdf/info/R$id;->pageNumber:I

    invoke-virtual {p3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 154
    sget v3, Lcom/foobnix/pdf/info/R$id;->outline_collapse:I

    invoke-virtual {p3, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 156
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->getItem(I)Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    move-result-object v4

    .line 157
    invoke-virtual {v4}, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->getTitleAsString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 158
    iget v5, v4, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I

    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->deltaPage(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 160
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v6, 0x3

    if-ne v5, v6, :cond_0

    .line 161
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->bold(Landroid/widget/TextView;)V

    .line 162
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->bold(Landroid/widget/TextView;)V

    const/high16 v5, -0x1000000

    .line 163
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 164
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 167
    :cond_0
    iget v5, v4, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I

    if-gtz v5, :cond_1

    const/4 v5, 0x4

    .line 168
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 170
    :cond_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 173
    :goto_0
    iget v1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->currentId:I

    if-ne v1, p2, :cond_2

    .line 174
    sget v1, Lcom/foobnix/pdf/info/R$color;->tint_blue_alpha:I

    invoke-virtual {p3, v1}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_1

    .line 176
    :cond_2
    invoke-virtual {p3, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 179
    :goto_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 180
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 181
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 183
    invoke-virtual {v3}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout$LayoutParams;

    iget v1, v4, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->level:I

    const/16 v4, 0x14

    invoke-static {v4}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v4

    mul-int/2addr v1, v4

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 185
    iget-object p1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->itemListener:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$ItemListener;

    invoke-virtual {p3, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 187
    iget-object p1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->states:[Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    aget-object p1, p1, p2

    sget-object v1, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;->LEAF:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    if-ne p1, v1, :cond_3

    const/4 p1, 0x0

    .line 189
    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 190
    iget-object p1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->itemListener:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$ItemListener;

    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 191
    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    return-object p3

    .line 193
    :cond_3
    sget p1, Lcom/foobnix/pdf/info/R$drawable;->bg_clickable:I

    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 194
    iget-object p1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->collapseListener:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;

    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 195
    iget-object p1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->states:[Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    aget-object p1, p1, p2

    sget-object p2, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;->EXPANDED:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    if-ne p1, p2, :cond_4

    sget p1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_372_minus:I

    goto :goto_2

    :cond_4
    sget p1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_371_plus:I

    :goto_2
    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 196
    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result p1

    invoke-static {v3, p1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return-object p3
.end method

.method public hasStableIds()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected rebuild()V
    .locals 6

    .line 88
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->mapping:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    const/4 v0, 0x0

    const v1, 0x7fffffff

    move v2, v0

    move v3, v1

    .line 91
    :goto_0
    iget-object v4, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->objects:[Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    array-length v5, v4

    if-ge v0, v5, :cond_2

    .line 92
    aget-object v4, v4, v0

    iget v4, v4, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->level:I

    if-gt v4, v3, :cond_1

    .line 93
    iget-object v3, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->mapping:Landroid/util/SparseIntArray;

    add-int/lit8 v4, v2, 0x1

    invoke-virtual {v3, v2, v0}, Landroid/util/SparseIntArray;->put(II)V

    .line 94
    iget-object v2, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->states:[Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    aget-object v2, v2, v0

    sget-object v3, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;->COLLAPSED:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    if-ne v2, v3, :cond_0

    .line 95
    iget-object v2, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->objects:[Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    aget-object v2, v2, v0

    iget v3, v2, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->level:I

    goto :goto_1

    :cond_0
    move v3, v1

    :goto_1
    move v2, v4

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method
