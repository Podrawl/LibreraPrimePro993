.class Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;
.super Ljava/lang/Object;
.source "FileInformationDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/FileInformationDialog;->dialogDelete(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$onDeleteAction:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/io/File;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 645
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;->val$file:Ljava/io/File;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;->val$onDeleteAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 648
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;->val$file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/Clouds;->isLibreraSyncRootFolder(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 650
    new-instance p1, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24$1;

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;->val$a:Landroid/app/Activity;

    invoke-direct {p1, p0, p2}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24$1;-><init>(Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;Landroid/content/Context;)V

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Object;

    .line 664
    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24$1;->execute([Ljava/lang/Object;)V

    return-void

    .line 667
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;->val$onDeleteAction:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 668
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object p1

    new-instance p2, Lcom/foobnix/dao2/FileMeta;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;->val$file:Ljava/io/File;

    .line 669
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/foobnix/model/AppData;->removeRecent(Lcom/foobnix/dao2/FileMeta;)V

    return-void
.end method
