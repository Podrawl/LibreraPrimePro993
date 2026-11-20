.class Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$1;
.super Ljava/lang/Object;
.source "FileMetaAdapter.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 456
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$1;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 460
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const-string v0, ""

    iput-object v0, p1, Lcom/foobnix/model/AppState;->recentTag:Ljava/lang/String;

    .line 461
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$1;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredNameIcon:Landroid/widget/ImageView;

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_49_star:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 462
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$1;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredNameIcon:Landroid/widget/ImageView;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 464
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$1;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredName:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$1;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object v0, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$STARRED:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    .line 466
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$1;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$adapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 467
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/foobnix/model/AppData;->getAllFavoriteFiles(Z)Ljava/util/List;

    move-result-object p1

    .line 468
    iget-object v1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$1;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object v1, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$adapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 469
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$1;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$adapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->notifyDataSetChanged()V

    return v0
.end method
