.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$4;
.super Ljava/lang/Object;
.source "DialogsPlaylist.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DialogsPlaylist;->showPlaylistsDialog(Landroid/content/Context;Ljava/lang/Runnable;Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/content/Context;

.field final synthetic val$refresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 175
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$4;->val$refresh:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$4;->val$a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 178
    sput-object p1, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->create:Landroid/app/AlertDialog;

    .line 179
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$4;->val$refresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 180
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 182
    :cond_0
    sget p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 183
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$4;->val$a:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/app/Activity;)V

    .line 184
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$4;->val$a:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    return-void
.end method
