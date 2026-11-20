.class Lcom/foobnix/pdf/info/widget/FileInformationDialog$8;
.super Ljava/lang/Object;
.source "FileInformationDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/FileInformationDialog;->showFileInfoDialog(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dialog:Landroid/view/View;

.field final synthetic val$fileMeta:Lcom/foobnix/dao2/FileMeta;


# direct methods
.method constructor <init>(Lcom/foobnix/dao2/FileMeta;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 297
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$8;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$8;->val$dialog:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 300
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$8;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getTag()Ljava/lang/String;

    move-result-object v0

    .line 301
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 302
    const-string v1, "#"

    const-string v2, " "

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 303
    const-string v1, ","

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/foobnix/android/utils/TxtUtils;->replaceLast(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 304
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 305
    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$8;->val$dialog:Landroid/view/View;

    sget v2, Lcom/foobnix/pdf/info/R$id;->tagsList:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 307
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$8;->val$dialog:Landroid/view/View;

    sget v1, Lcom/foobnix/pdf/info/R$id;->tagsList:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 310
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$8;->val$dialog:Landroid/view/View;

    sget v1, Lcom/foobnix/pdf/info/R$id;->tagsList:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method
