.class public Lcom/foobnix/ui2/adapter/BookmarksAdapter2;
.super Lcom/foobnix/ui2/AppRecycleAdapter;
.source "BookmarksAdapter2.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/ui2/AppRecycleAdapter<",
        "Lcom/foobnix/model/AppBookmark;",
        "Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private onDeleteClickListener:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;"
        }
    .end annotation
.end field

.field public withPageNumber:Z

.field public withTitle:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetonDeleteClickListener(Lcom/foobnix/ui2/adapter/BookmarksAdapter2;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->onDeleteClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Lcom/foobnix/ui2/AppRecycleAdapter;-><init>()V

    const/4 v0, 0x1

    .line 32
    iput-boolean v0, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->withTitle:Z

    .line 33
    iput-boolean v0, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->withPageNumber:Z

    return-void
.end method


# virtual methods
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

    .line 29
    check-cast p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->onBindViewHolder(Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;I)V
    .locals 5

    .line 44
    invoke-virtual {p0, p2}, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/model/AppBookmark;

    .line 46
    iget-object v1, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->page:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/foobnix/model/AppBookmark;->getPercent()F

    move-result v2

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->percentFormatInt(F)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v1

    iget-object v2, v0, Lcom/foobnix/model/AppBookmark;->path:Ljava/lang/String;

    invoke-static {v2}, Lcom/foobnix/model/MyPath;->toAbsolute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/ui2/AppDB;->load(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 49
    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getPages()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getPages()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-lez v2, :cond_0

    .line 50
    iget-object v2, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->page:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, ""

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/foobnix/model/AppBookmark;->getPercent()F

    move-result v4

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getPages()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 54
    :cond_0
    iget-object v1, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/foobnix/model/AppBookmark;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 57
    iget-object v1, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->text:Landroid/widget/TextView;

    iget-object v2, v0, Lcom/foobnix/model/AppBookmark;->text:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 58
    iget-object v1, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->remove:Landroid/widget/ImageView;

    new-instance v2, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$1;

    invoke-direct {v2, p0, v0}, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$1;-><init>(Lcom/foobnix/ui2/adapter/BookmarksAdapter2;Lcom/foobnix/model/AppBookmark;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    iget-object v1, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->remove:Landroid/widget/ImageView;

    iget-boolean v2, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->withPageNumber:Z

    if-eqz v2, :cond_1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_599_menu_close:I

    goto :goto_0

    :cond_1
    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_578_share:I

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 66
    iget-object v1, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->remove:Landroid/widget/ImageView;

    iget-object v2, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->remove:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/foobnix/pdf/info/R$color;->lt_grey_dima:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-static {v1, v2}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 68
    iget-boolean v1, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->withTitle:Z

    const/16 v2, 0x8

    if-eqz v1, :cond_2

    goto :goto_1

    .line 72
    :cond_2
    iget-object v1, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 75
    :goto_1
    iget-object v1, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->page:Landroid/widget/TextView;

    const/16 v3, 0xf0

    invoke-static {v1, v3}, Lcom/foobnix/pdf/info/TintUtil;->setTintBgSimple(Landroid/view/View;I)V

    .line 76
    iget-object v1, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->page:Landroid/widget/TextView;

    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 77
    iget-boolean v1, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->withPageNumber:Z

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    .line 78
    iget-object v1, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->page:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 81
    :cond_3
    iget-object v1, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->page:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 85
    :goto_2
    iget-object v1, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Lcom/foobnix/model/AppBookmark;->getPath()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    invoke-static {v1, v2, v4}, Lcom/foobnix/pdf/info/IMG;->getCoverPageWithEffect(Landroid/content/Context;Ljava/lang/String;Lcom/foobnix/pdf/info/IMG$ResourceReady;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 87
    iget-object v1, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->cloudImage:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/foobnix/model/AppBookmark;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/pdf/info/Clouds;->showHideCloudImage(Landroid/widget/ImageView;Ljava/lang/String;)Z

    .line 90
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isBorderAndShadow:Z

    if-nez v0, :cond_4

    .line 91
    iget-object v0, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->parent:Landroidx/cardview/widget/CardView;

    invoke-virtual {v0, v3}, Landroidx/cardview/widget/CardView;->setBackgroundColor(I)V

    .line 94
    :cond_4
    iget-object v0, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->parent:Landroidx/cardview/widget/CardView;

    invoke-virtual {p0, p2}, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/foobnix/model/AppBookmark;

    invoke-virtual {p0, v0, p2}, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->bindItemClickAndLongClickListeners(Landroid/view/View;Ljava/lang/Object;)V

    .line 96
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v0, 0x2

    if-ne p2, v0, :cond_5

    .line 97
    iget-object p1, p1, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;->parent:Landroidx/cardview/widget/CardView;

    const/high16 p2, -0x1000000

    invoke-virtual {p1, p2}, Landroidx/cardview/widget/CardView;->setBackgroundColor(I)V

    :cond_5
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

    .line 29
    invoke-virtual {p0, p1, p2}, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;
    .locals 2

    .line 38
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/foobnix/pdf/info/R$layout;->bookmark_item:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 39
    new-instance p2, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;-><init>(Lcom/foobnix/ui2/adapter/BookmarksAdapter2;Landroid/view/View;)V

    return-object p2
.end method

.method public setOnDeleteClickListener(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;)V"
        }
    .end annotation

    .line 102
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->onDeleteClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method
