.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2$1;
.super Ljava/lang/Object;
.source "DialogsPlaylist.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 128
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2$1;->this$1:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 131
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2$1;->this$1:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;->val$tagName:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/pdf/info/Playlists;->deletePlaylist(Ljava/lang/String;)V

    .line 132
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2$1;->this$1:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->val$items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 133
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2$1;->this$1:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->val$items:Ljava/util/List;

    invoke-static {}, Lcom/foobnix/pdf/info/Playlists;->getAllPlaylists()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 134
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2$1;->this$1:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->notifyDataSetChanged()V

    .line 136
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2$1;->this$1:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->val$refresh:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 137
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2$1;->this$1:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->val$refresh:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
