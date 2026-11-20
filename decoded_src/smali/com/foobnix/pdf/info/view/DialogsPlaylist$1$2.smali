.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;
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

    .line 124
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;->val$tagName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 127
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->val$a:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->val$a:Landroid/content/Context;

    sget v1, Lcom/foobnix/pdf/info/R$string;->are_you_sure_to_delete_playlist_:I

    .line 128
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2$1;-><init>(Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;)V

    .line 127
    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showOkDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
