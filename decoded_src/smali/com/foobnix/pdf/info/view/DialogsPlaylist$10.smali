.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$10;
.super Ljava/lang/Object;
.source "DialogsPlaylist.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DialogsPlaylist;->showPlayList(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$adapter:Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;

.field final synthetic val$file:Ljava/lang/String;

.field final synthetic val$refresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 288
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$10;->val$adapter:Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$10;->val$file:Ljava/lang/String;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$10;->val$refresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 291
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$10;->val$adapter:Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->getItems()Ljava/util/List;

    move-result-object v0

    .line 292
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$10;->val$file:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/foobnix/pdf/info/Playlists;->updatePlaylist(Ljava/lang/String;Ljava/util/List;)V

    .line 293
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;

    invoke-direct {v1}, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;-><init>()V

    .line 294
    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 295
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$10;->val$refresh:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 296
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
