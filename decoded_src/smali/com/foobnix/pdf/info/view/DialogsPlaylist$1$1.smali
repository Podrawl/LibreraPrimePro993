.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$1;
.super Ljava/lang/Object;
.source "DialogsPlaylist.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->populateView(Landroid/view/View;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;

.field final synthetic val$tagName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;Ljava/lang/String;)V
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

    .line 107
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$1;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$1;->val$tagName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 110
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$1;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->val$file:Ljava/io/File;

    if-eqz p1, :cond_0

    .line 111
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$1;->val$tagName:Ljava/lang/String;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$1;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->val$file:Ljava/io/File;

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/Playlists;->addMetaToPlaylist(Ljava/lang/String;Ljava/io/File;)V

    .line 112
    sget-object p1, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->create:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return-void

    .line 114
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$1;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->val$a:Landroid/content/Context;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$1;->val$tagName:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->showPlayList(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
