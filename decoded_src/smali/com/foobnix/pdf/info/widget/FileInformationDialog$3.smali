.class Lcom/foobnix/pdf/info/widget/FileInformationDialog$3;
.super Ljava/lang/Object;
.source "FileInformationDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/FileInformationDialog;->showFileInfoDialog(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$fileMeta:Lcom/foobnix/dao2/FileMeta;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 135
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$3;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$3;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 138
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$3;->val$a:Landroid/app/Activity;

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$3;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/widget/ShareDialog;->showAddToCloudDialog(Landroid/app/Activity;Ljava/io/File;)V

    return-void
.end method
