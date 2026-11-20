.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$16$3;
.super Ljava/lang/Object;
.source "DialogsPlaylist.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;->onItemClick(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;Ljava/lang/String;)V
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

    .line 496
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16$3;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16$3;->val$s:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 499
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16$3;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;->val$a:Landroid/app/Activity;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16$3;->val$s:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16$3;->this$0:Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;->val$displayPath:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method
