.class public Lcom/foobnix/pdf/info/presentation/PathAdapter;
.super Landroid/widget/BaseAdapter;
.source "PathAdapter.java"


# static fields
.field private static final comparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private onDeleClick:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private uris:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetonDeleClick(Lcom/foobnix/pdf/info/presentation/PathAdapter;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/presentation/PathAdapter;->onDeleClick:Lcom/foobnix/android/utils/ResultResponse;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 50
    new-instance v0, Lcom/foobnix/pdf/info/presentation/PathAdapter$1;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/presentation/PathAdapter$1;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/presentation/PathAdapter;->comparator:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 22
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/presentation/PathAdapter;->uris:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/PathAdapter;->uris:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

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

.method public getOnDeleClick()Lcom/foobnix/android/utils/ResultResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/PathAdapter;->onDeleClick:Lcom/foobnix/android/utils/ResultResponse;

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 59
    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/foobnix/pdf/info/R$layout;->path_item:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 61
    sget p3, Lcom/foobnix/pdf/info/R$id;->browserPath:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 62
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/PathAdapter;->uris:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/Uri;

    .line 64
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 66
    sget p3, Lcom/foobnix/pdf/info/R$id;->delete:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 68
    invoke-virtual {p3, v1}, Landroid/view/View;->setVisibility(I)V

    .line 69
    new-instance v0, Lcom/foobnix/pdf/info/presentation/PathAdapter$2;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/pdf/info/presentation/PathAdapter$2;-><init>(Lcom/foobnix/pdf/info/presentation/PathAdapter;Landroid/net/Uri;)V

    invoke-virtual {p3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-object p2
.end method

.method public setOnDeleClick(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    .line 88
    iput-object p1, p0, Lcom/foobnix/pdf/info/presentation/PathAdapter;->onDeleClick:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method

.method public setPaths(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 42
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 43
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 45
    :cond_0
    sget-object p1, Lcom/foobnix/pdf/info/presentation/PathAdapter;->comparator:Ljava/util/Comparator;

    invoke-static {v0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 46
    iput-object v0, p0, Lcom/foobnix/pdf/info/presentation/PathAdapter;->uris:Ljava/util/List;

    .line 47
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/presentation/PathAdapter;->notifyDataSetChanged()V

    return-void
.end method
