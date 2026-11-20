.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$12;
.super Ljava/lang/Object;
.source "DialogsPlaylist.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DialogsPlaylist;->showPlayList(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/content/Context;

.field final synthetic val$file:Ljava/lang/String;

.field final synthetic val$update:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Runnable;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 321
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$12;->val$file:Ljava/lang/String;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$12;->val$update:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$12;->val$a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 324
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$12;->val$file:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "play-click"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 325
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$12;->val$update:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 327
    new-instance p1, Lcom/foobnix/dao2/FileMeta;

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$12;->val$file:Ljava/lang/String;

    invoke-static {p2}, Lcom/foobnix/pdf/info/Playlists;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    .line 328
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    .line 329
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v0, "play-click meta"

    invoke-static {v0, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 331
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$12;->val$a:Landroid/content/Context;

    check-cast p2, Landroid/app/Activity;

    invoke-static {p2, p1}, Lcom/foobnix/pdf/info/ExtUtils;->openFile(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V

    return-void
.end method
