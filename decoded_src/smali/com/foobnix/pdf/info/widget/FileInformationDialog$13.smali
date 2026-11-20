.class Lcom/foobnix/pdf/info/widget/FileInformationDialog$13;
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

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$onDeleteAction:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 425
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$13;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$13;->val$file:Ljava/io/File;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$13;->val$onDeleteAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 428
    sget-object p1, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->infoDialog:Landroid/app/AlertDialog;

    if-eqz p1, :cond_0

    .line 429
    sget-object p1, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->infoDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    const/4 p1, 0x0

    .line 430
    sput-object p1, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->infoDialog:Landroid/app/AlertDialog;

    .line 433
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$13;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$13;->val$file:Ljava/io/File;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$13;->val$onDeleteAction:Ljava/lang/Runnable;

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->dialogDelete(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V

    return-void
.end method
