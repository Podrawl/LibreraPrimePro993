.class Lcom/foobnix/pdf/info/widget/FileInformationDialog$12;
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


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 409
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$12;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$12;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 412
    sget-object p1, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->infoDialog:Landroid/app/AlertDialog;

    if-eqz p1, :cond_0

    .line 413
    sget-object p1, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->infoDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    const/4 p1, 0x0

    .line 414
    sput-object p1, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->infoDialog:Landroid/app/AlertDialog;

    .line 416
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$12;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$12;->val$file:Ljava/io/File;

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/ExtUtils;->sendFileTo(Landroid/app/Activity;Ljava/io/File;)V

    return-void
.end method
