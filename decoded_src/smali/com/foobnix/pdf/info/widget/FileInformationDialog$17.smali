.class Lcom/foobnix/pdf/info/widget/FileInformationDialog$17;
.super Ljava/lang/Object;
.source "FileInformationDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

    .line 530
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$17;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$17;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 532
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$17;->val$a:Landroid/app/Activity;

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$17;->val$file:Ljava/io/File;

    invoke-static {p1, p2}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog2(Landroid/content/Context;Ljava/io/File;)Z

    return-void
.end method
