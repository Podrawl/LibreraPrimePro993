.class public Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "PlaylistAdapter.java"

# interfaces
.implements Lcom/foobnix/pdf/info/view/drag/ItemTouchHelperAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;",
        ">;",
        "Lcom/foobnix/pdf/info/view/drag/ItemTouchHelperAdapter;"
    }
.end annotation


# instance fields
.field private currentPath:Ljava/lang/String;

.field private horizontal:Z

.field private final mDragStartListener:Lcom/foobnix/pdf/info/view/drag/OnStartDragListener;

.field private final mItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmDragStartListener(Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;)Lcom/foobnix/pdf/info/view/drag/OnStartDragListener;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->mDragStartListener:Lcom/foobnix/pdf/info/view/drag/OnStartDragListener;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Lcom/foobnix/pdf/info/view/drag/OnStartDragListener;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/foobnix/pdf/info/view/drag/OnStartDragListener;",
            "Z)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 39
    iput-object p3, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->mDragStartListener:Lcom/foobnix/pdf/info/view/drag/OnStartDragListener;

    .line 40
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->mItems:Ljava/util/List;

    .line 41
    iput-boolean p4, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->horizontal:Z

    return-void
.end method


# virtual methods
.method public getCurrentPath()Ljava/lang/String;
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->currentPath:Ljava/lang/String;

    return-object v0
.end method

.method public getItemCount()I
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->mItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 134
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->mItems:Ljava/util/List;

    return-object v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 27
    check-cast p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->onBindViewHolder(Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;I)V
    .locals 5

    .line 60
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->mItems:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 61
    iget-object v0, p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->textView:Landroid/widget/TextView;

    invoke-static {p2}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileNameWithoutExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    iget-object v0, p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->textView:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->horizontal:Z

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 64
    iget-object v0, p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->parent:Landroid/view/View;

    new-instance v1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$1;

    invoke-direct {v1, p0, p2}, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$1;-><init>(Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    iget-object v0, p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->parent:Landroid/view/View;

    new-instance v1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$2;

    invoke-direct {v1, p0, p2}, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$2;-><init>(Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 79
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->getImageSize()I

    move-result v0

    int-to-double v0, v0

    const-wide v3, 0x3fe6666666666666L    # 0.7

    mul-double/2addr v0, v3

    double-to-int v0, v0

    .line 81
    iget-object v1, p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->imageView:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 82
    iget-object v1, p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->imageView:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    int-to-float v0, v0

    const v3, 0x3fb33333    # 1.4f

    mul-float/2addr v0, v3

    float-to-int v0, v0

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 84
    iget-object v0, p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->imageView:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->setAdjustViewBounds(Z)V

    .line 85
    iget-object v0, p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->imageView:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 88
    iget-object v0, p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->imageView:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->setCropToPadding(Z)V

    .line 91
    iget-object v0, p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->imageView:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->setLeftPadding(Z)V

    .line 92
    iget-object v0, p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->imageView:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    sget v1, Lcom/foobnix/android/utils/Dips;->DP_3:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->setUnderlineValue(I)V

    .line 93
    iget-object v0, p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->imageView:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->currentPath:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->underline(Z)V

    .line 97
    iget-object v0, p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->imageView:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p2, v1}, Lcom/foobnix/pdf/info/IMG;->getCoverPageWithEffect(Landroid/content/Context;Ljava/lang/String;Lcom/foobnix/pdf/info/IMG$ResourceReady;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p2

    iget-object v0, p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->imageView:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    invoke-virtual {p2, v0}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 100
    iget-object p2, p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->imageDrag:Landroid/widget/ImageView;

    if-eqz p2, :cond_0

    .line 101
    iget-object p2, p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->imageDrag:Landroid/widget/ImageView;

    new-instance v0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$3;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$3;-><init>(Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;)V

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 110
    iget-object p1, p1, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;->imageDrag:Landroid/widget/ImageView;

    iget-boolean p2, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->horizontal:Z

    xor-int/2addr p2, v2

    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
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

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;
    .locals 2

    .line 47
    iget-boolean p2, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->horizontal:Z

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 48
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v1, Lcom/foobnix/pdf/info/R$layout;->item_playlist_grid:I

    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    goto :goto_0

    .line 50
    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v1, Lcom/foobnix/pdf/info/R$layout;->item_playlist_line:I

    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 53
    :goto_0
    new-instance p2, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;

    invoke-direct {p2, p1}, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method public onItemDismiss(I)V
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->mDragStartListener:Lcom/foobnix/pdf/info/view/drag/OnStartDragListener;

    invoke-interface {v0}, Lcom/foobnix/pdf/info/view/drag/OnStartDragListener;->onRevemove()V

    .line 117
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->mItems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 118
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->notifyItemRemoved(I)V

    return-void
.end method

.method public onItemMove(II)Z
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->mItems:Ljava/util/List;

    invoke-static {v0, p1, p2}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    .line 124
    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->notifyItemMoved(II)V

    const/4 p1, 0x1

    return p1
.end method

.method public setCurrentPath(Ljava/lang/String;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->currentPath:Ljava/lang/String;

    return-void
.end method
