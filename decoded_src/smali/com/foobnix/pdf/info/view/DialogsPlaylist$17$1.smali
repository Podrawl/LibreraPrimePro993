.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$17$1;
.super Ljava/lang/Object;
.source "DialogsPlaylist.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 522
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17$1;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 524
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17$1;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;->val$adapter:Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->getItems()Ljava/util/List;

    move-result-object v0

    .line 525
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 526
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17$1;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;->val$adapter:Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->getItems()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17$1;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;->val$displayPath:Ljava/lang/String;

    .line 527
    invoke-static {v1}, Lcom/foobnix/pdf/info/Playlists;->getPlaylistItems(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 528
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17$1;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;->val$adapter:Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->notifyDataSetChanged()V

    return-void
.end method
