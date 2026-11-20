.class Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$3;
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

.field final synthetic val$nameName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 500
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$3;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$3;->val$nameName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 504
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const-string v0, ".playlist"

    iput-object v0, p1, Lcom/foobnix/model/AppState;->recentTag:Ljava/lang/String;

    .line 505
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$3;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredNameIcon:Landroid/widget/ImageView;

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_160_playlist:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 506
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$3;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredNameIcon:Landroid/widget/ImageView;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 507
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$3;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredName:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$3;->val$nameName:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    .line 509
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$3;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$adapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 510
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$3;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$adapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$3;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object v0, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$playlists:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 511
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$3;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$adapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->notifyDataSetChanged()V

    const/4 p1, 0x0

    return p1
.end method
