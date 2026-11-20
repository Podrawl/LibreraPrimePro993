.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$13;
.super Ljava/lang/Object;
.source "DialogsPlaylist.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DialogsPlaylist;->dispalyPlaylist(Landroid/app/Activity;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$closePlaylist:Landroid/widget/ImageView;

.field final synthetic val$playlistRecycleView:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method constructor <init>(Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 382
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$13;->val$playlistRecycleView:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$13;->val$closePlaylist:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 384
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isPlayListVisible:Z

    if-eqz v0, :cond_0

    .line 385
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$13;->val$playlistRecycleView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 386
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$13;->val$closePlaylist:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    .line 388
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$13;->val$playlistRecycleView:Landroidx/recyclerview/widget/RecyclerView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 389
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$13;->val$closePlaylist:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
