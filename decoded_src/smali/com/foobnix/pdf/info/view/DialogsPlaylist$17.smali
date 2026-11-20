.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;
.super Ljava/lang/Object;
.source "DialogsPlaylist.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DialogsPlaylist;->dispalyPlaylist(Landroid/app/Activity;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$adapter:Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;

.field final synthetic val$displayPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 519
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;->val$displayPath:Ljava/lang/String;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;->val$adapter:Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 522
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;->val$displayPath:Ljava/lang/String;

    new-instance v1, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17$1;-><init>(Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;)V

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->showPlayList(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
