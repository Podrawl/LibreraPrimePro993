.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;
.super Ljava/lang/Object;
.source "DialogsPlaylist.java"

# interfaces
.implements Lcom/foobnix/pdf/info/view/drag/OnStartDragListener;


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

.field final synthetic val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$displayPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 470
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;->val$displayPath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Ljava/lang/String;)V
    .locals 2

    .line 491
    const-string v0, "onItemClick"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 492
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v0

    .line 493
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 494
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 496
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance v1, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16$3;

    invoke-direct {v1, p0, p1}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16$3;-><init>(Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onCloseActivityFinal(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onItemLongClick(Ljava/lang/String;)V
    .locals 7

    .line 479
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v3, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16$1;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16$1;-><init>(Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;)V

    iget-object v5, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance v6, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16$2;

    invoke-direct {v6, p0}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16$2;-><init>(Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;)V

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lcom/foobnix/pdf/info/widget/ShareDialog;->show(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;ILcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    return-void
.end method

.method public onRevemove()V
    .locals 0

    return-void
.end method

.method public onStartDrag(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    return-void
.end method
