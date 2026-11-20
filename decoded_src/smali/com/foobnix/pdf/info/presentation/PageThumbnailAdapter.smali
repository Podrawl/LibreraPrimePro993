.class public Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;
.super Landroid/widget/BaseAdapter;
.source "PageThumbnailAdapter.java"


# instance fields
.field private c:Landroid/content/Context;

.field private currentPage:I

.field private inflater:Landroid/view/LayoutInflater;

.field private pageCount:I

.field private path:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 0

    .line 30
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;->c:Landroid/content/Context;

    .line 32
    iput p2, p0, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;->pageCount:I

    .line 33
    iput p3, p0, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;->currentPage:I

    .line 34
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;->inflater:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 39
    iget v0, p0, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;->pageCount:I

    return v0
.end method

.method public getCurrentPage()I
    .locals 1

    .line 96
    iget v0, p0, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;->currentPage:I

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getPageUrl(I)Lcom/foobnix/pdf/info/PageUrl;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    if-nez p2, :cond_0

    .line 56
    iget-object p2, p0, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;->inflater:Landroid/view/LayoutInflater;

    sget p3, Lcom/foobnix/pdf/info/R$layout;->item_page:I

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 58
    :cond_0
    iget p3, p0, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;->currentPage:I

    const/4 v0, 0x0

    if-ne p3, p1, :cond_1

    .line 59
    sget p3, Lcom/foobnix/pdf/info/R$color;->tint_selector:I

    invoke-virtual {p2, p3}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_0

    .line 61
    :cond_1
    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 64
    :goto_0
    sget p3, Lcom/foobnix/pdf/info/R$id;->image1:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    .line 65
    invoke-static {p3}, Lcom/foobnix/pdf/info/IMG;->updateImageSizeSmall(Landroid/view/View;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 66
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppSP;->isDouble:Z

    if-eqz v2, :cond_2

    .line 67
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    mul-int/lit8 v2, v2, 0x2

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 70
    :cond_2
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;->getPageUrl(I)Lcom/foobnix/pdf/info/PageUrl;

    move-result-object v1

    .line 71
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/PageUrl;->toString()Ljava/lang/String;

    move-result-object v1

    .line 73
    iget-object v2, p0, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;->c:Landroid/content/Context;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Glide-load-into"

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 74
    iget-object v2, p0, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;->c:Landroid/content/Context;

    invoke-static {v2}, Lcom/foobnix/pdf/info/IMG;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bumptech/glide/RequestManager;->asBitmap()Lcom/bumptech/glide/RequestBuilder;

    move-result-object v2

    sget-object v3, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->NONE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    invoke-virtual {v2, v3}, Lcom/bumptech/glide/RequestBuilder;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v2

    check-cast v2, Lcom/bumptech/glide/RequestBuilder;

    invoke-virtual {v2, v1}, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 76
    sget v1, Lcom/foobnix/pdf/info/R$id;->text1:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    add-int/lit8 p1, p1, 0x1

    .line 77
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->deltaPage(I)Ljava/lang/String;

    move-result-object p1

    .line 78
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 81
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 82
    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 84
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;->c:Landroid/content/Context;

    sget v1, Lcom/foobnix/pdf/info/R$string;->page:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public setCurrentPage(I)V
    .locals 0

    .line 100
    iput p1, p0, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;->currentPage:I

    return-void
.end method
