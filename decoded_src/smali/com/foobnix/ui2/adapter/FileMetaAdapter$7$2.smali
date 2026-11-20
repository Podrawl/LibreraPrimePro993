.class Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$2;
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

.field final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;Ljava/lang/String;Ljava/lang/String;)V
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 479
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$2;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$2;->val$tag:Ljava/lang/String;

    iput-object p3, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$2;->val$nameName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 3

    .line 483
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$2;->val$tag:Ljava/lang/String;

    iput-object v0, p1, Lcom/foobnix/model/AppState;->recentTag:Ljava/lang/String;

    .line 484
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$2;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredNameIcon:Landroid/widget/ImageView;

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_67_tags:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 485
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$2;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredNameIcon:Landroid/widget/ImageView;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 487
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$2;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredName:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$2;->val$nameName:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    .line 489
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$2;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$adapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 490
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "@tags "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$2;->val$tag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/foobnix/ui2/AppDB$SORT_BY;->FILE_NAME:Lcom/foobnix/ui2/AppDB$SORT_BY;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lcom/foobnix/ui2/AppDB;->searchBy(Ljava/lang/String;Lcom/foobnix/ui2/AppDB$SORT_BY;Z)Ljava/util/List;

    move-result-object p1

    .line 491
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$2;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object v0, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$adapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 492
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$2;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$adapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->notifyDataSetChanged()V

    return v2
.end method
