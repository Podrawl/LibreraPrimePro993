.class Lcom/foobnix/ui2/fragment/BrowseFragment2$22;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2;->deleteFolderPopup(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;Ljava/lang/String;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1374
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$22;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$22;->val$path:Ljava/lang/String;

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$22;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1376
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$22;->val$path:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/pdf/info/Clouds;->isLibreraSyncRootFolder(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1378
    new-instance v0, Lcom/foobnix/ui2/fragment/BrowseFragment2$22$1;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$22;->val$a:Landroid/app/Activity;

    invoke-direct {v0, p0, v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$22$1;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$22;Landroid/content/Context;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    .line 1396
    invoke-virtual {v0, v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$22$1;->execute([Ljava/lang/Object;)V

    return-void

    .line 1399
    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$22;->val$path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->deleteRecursive(Ljava/io/File;)Z

    move-result v0

    .line 1400
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$22;->val$a:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showResultToasts(Landroid/content/Context;Z)V

    .line 1401
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$22;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->resetFragment()V

    return-void
.end method
