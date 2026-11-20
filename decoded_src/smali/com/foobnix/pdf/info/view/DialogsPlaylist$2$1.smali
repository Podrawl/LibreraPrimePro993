.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$2$1;
.super Ljava/lang/Object;
.source "DialogsPlaylist.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 152
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$2$1;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 155
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$2$1;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;->val$items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 156
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$2$1;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;->val$items:Ljava/util/List;

    invoke-static {}, Lcom/foobnix/pdf/info/Playlists;->getAllPlaylists()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 157
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$2$1;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-virtual {v0}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->notifyDataSetChanged()V

    return-void
.end method
