.class Lcom/foobnix/pdf/info/widget/FileInformationDialog$1;
.super Ljava/lang/Object;
.source "FileInformationDialog.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/FileInformationDialog;->showFileInfoDialog(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Ljava/lang/Boolean;",
        ">;"
    }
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

    .line 109
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$1;->val$file:Ljava/io/File;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$1;->val$onDeleteAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Ljava/lang/Boolean;)Z
    .locals 3

    .line 111
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$1;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$1;->val$file:Ljava/io/File;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$1;->val$onDeleteAction:Ljava/lang/Runnable;

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->showFileInfoDialog(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;Z)V

    return v2
.end method

.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 109
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$1;->onResultRecive(Ljava/lang/Boolean;)Z

    move-result p1

    return p1
.end method
