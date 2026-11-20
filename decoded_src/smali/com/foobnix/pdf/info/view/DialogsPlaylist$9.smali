.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$9;
.super Ljava/lang/Object;
.source "DialogsPlaylist.java"

# interfaces
.implements Lcom/foobnix/pdf/info/view/drag/OnStartDragListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DialogsPlaylist;->showPlayList(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/content/Context;

.field final synthetic val$file:Ljava/lang/String;

.field final synthetic val$res:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/List;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 263
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$9;->val$file:Ljava/lang/String;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$9;->val$res:Ljava/util/List;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$9;->val$a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Ljava/lang/String;)V
    .locals 3

    .line 278
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$9;->val$file:Ljava/lang/String;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$9;->val$res:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/Playlists;->updatePlaylist(Ljava/lang/String;Ljava/util/List;)V

    .line 279
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;

    invoke-direct {v1}, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;-><init>()V

    .line 280
    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 282
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$9;->val$a:Landroid/content/Context;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    const/high16 v1, -0x40800000    # -1.0f

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$9;->val$file:Ljava/lang/String;

    invoke-static {v0, p1, v1, v2}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog2(Landroid/content/Context;Landroid/net/Uri;FLjava/lang/String;)V

    return-void
.end method

.method public onItemLongClick(Ljava/lang/String;)V
    .locals 0

    .line 274
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$9;->onItemClick(Ljava/lang/String;)V

    return-void
.end method

.method public onRevemove()V
    .locals 2

    .line 270
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$9;->val$file:Ljava/lang/String;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$9;->val$res:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/Playlists;->updatePlaylist(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public onStartDrag(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 1

    .line 266
    sget-object v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->mItemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/ItemTouchHelper;->startDrag(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    return-void
.end method
