.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;
.super Ljava/lang/Object;
.source "DialogsPlaylist.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

.field final synthetic val$items:Ljava/util/List;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/util/List;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 149
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;->val$a:Landroid/content/Context;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;->val$items:Ljava/util/List;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 152
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;->val$a:Landroid/content/Context;

    new-instance v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$2$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$2$1;-><init>(Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;)V

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->addPlaylistDialog(Landroid/content/Context;Ljava/lang/Runnable;)V

    return-void
.end method
