.class Lcom/foobnix/pdf/info/widget/FileInformationDialog$15;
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

.field final synthetic val$starIcon:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 473
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$15;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$15;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$15;->val$starIcon:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 476
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$15;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->getOnStarClick(Landroid/app/Activity;)Lcom/foobnix/android/utils/ResultResponse2;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$15;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    const/4 v1, 0x0

    .line 477
    invoke-interface {p1, v0, v1}, Lcom/foobnix/android/utils/ResultResponse2;->onResultRecive(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 479
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$15;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getIsStar()Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$15;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getIsStar()Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 482
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$15;->val$starIcon:Landroid/widget/ImageView;

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_49_star:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 480
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$15;->val$starIcon:Landroid/widget/ImageView;

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_50_star_empty:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 484
    :goto_1
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$15;->val$starIcon:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighth()I

    move-result v0

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return-void
.end method
