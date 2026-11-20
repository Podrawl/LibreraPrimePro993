.class Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;
.super Ljava/lang/Object;
.source "FileMetaAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$STARRED:Ljava/lang/String;

.field final synthetic val$adapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

.field final synthetic val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;

.field final synthetic val$playlists:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Ljava/lang/String;Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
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

    .line 450
    iput-object p2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$STARRED:Ljava/lang/String;

    iput-object p3, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;

    iput-object p4, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$adapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    iput-object p5, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$playlists:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 454
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 456
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    iget-object v1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$STARRED:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_49_star:I

    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    new-instance v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$1;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;)V

    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 474
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p1

    sget-object v1, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->TAGS:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    invoke-virtual {p1, v1}, Lcom/foobnix/ui2/AppDB;->getAll(Lcom/foobnix/ui2/AppDB$SEARCH_IN;)Ljava/util/List;

    move-result-object p1

    .line 475
    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 476
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, ")"

    const-string v3, " ("

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 477
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/foobnix/ui2/AppDB;->getAllWithTag(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    .line 478
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 479
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    sget v4, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_67_tags:I

    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    new-instance v4, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$2;

    invoke-direct {v4, p0, v1, v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$2;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    goto :goto_0

    .line 499
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;

    sget v4, Lcom/foobnix/pdf/info/R$string;->playlists:I

    invoke-virtual {v1, v4}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;->val$playlists:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 500
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_160_playlist:I

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    new-instance v2, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$3;

    invoke-direct {v2, p0, p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7$3;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 517
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method
