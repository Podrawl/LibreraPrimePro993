.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$18;
.super Ljava/lang/Object;
.source "DialogsPlaylist.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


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

.field final synthetic val$item:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/app/Activity;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 580
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$18;->val$item:Ljava/lang/String;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$18;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$18;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 583
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$18;->val$item:Ljava/lang/String;

    iput-object v0, p1, Lcom/foobnix/model/AppState;->playlistDefault:Ljava/lang/String;

    .line 584
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$18;->val$a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "playlist"

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$18;->val$item:Ljava/lang/String;

    .line 585
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 586
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$18;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$18;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->dispalyPlaylist(Landroid/app/Activity;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    const/4 p1, 0x0

    return p1
.end method
