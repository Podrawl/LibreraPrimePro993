.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$8;
.super Ljava/lang/Object;
.source "DialogsPlaylist.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DialogsPlaylist;->addPlaylistDialog(Landroid/content/Context;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/content/Context;

.field final synthetic val$create:Landroid/app/AlertDialog;

.field final synthetic val$edit:Landroid/widget/EditText;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/content/Context;Ljava/lang/Runnable;Landroid/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 223
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$8;->val$edit:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$8;->val$a:Landroid/content/Context;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$8;->val$onRefresh:Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$8;->val$create:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 226
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$8;->val$edit:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 227
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 228
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 230
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 231
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$8;->val$a:Landroid/content/Context;

    sget v0, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 232
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 236
    :cond_0
    invoke-static {p1}, Lcom/foobnix/pdf/info/Playlists;->createPlayList(Ljava/lang/String;)V

    .line 238
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$8;->val$edit:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    .line 239
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$8;->val$a:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    .line 241
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$8;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 242
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 244
    :cond_1
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$8;->val$create:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method
