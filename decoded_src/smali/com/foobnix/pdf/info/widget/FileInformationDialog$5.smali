.class Lcom/foobnix/pdf/info/widget/FileInformationDialog$5;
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
.field final synthetic val$expand:Landroid/widget/TextView;

.field final synthetic val$infoView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 215
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$5;->val$infoView:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$5;->val$expand:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 217
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$5;->val$infoView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLineCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_0

    .line 218
    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$5;->val$infoView:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v3

    sub-int/2addr v0, v2

    .line 219
    invoke-virtual {v3, v0}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result v0

    if-lez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 220
    :goto_0
    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$5;->val$expand:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 221
    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$5;->val$infoView:Landroid/widget/TextView;

    xor-int/2addr v0, v2

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    return-void
.end method
