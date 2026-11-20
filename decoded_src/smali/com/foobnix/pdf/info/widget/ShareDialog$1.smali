.class Lcom/foobnix/pdf/info/widget/ShareDialog$1;
.super Ljava/lang/Object;
.source "ShareDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ShareDialog;->showArchive(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$canDelete:Z

.field final synthetic val$chooseTitle:Ljava/lang/String;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$isShowInfo:Z

.field final synthetic val$onDeleteAction:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/io/File;Landroid/app/Activity;Ljava/lang/String;ZLjava/lang/Runnable;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 107
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$file:Ljava/io/File;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$chooseTitle:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$canDelete:Z

    iput-object p5, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$onDeleteAction:Ljava/lang/Runnable;

    iput-boolean p6, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$isShowInfo:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 110
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$file:Ljava/io/File;

    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isImageOrEpub(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_2

    if-nez p2, :cond_0

    .line 112
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$chooseTitle:Ljava/lang/String;

    sget-object v1, Lcom/foobnix/model/AppState;->CONVERTERS:Ljava/util/Map;

    const-string v2, "EPUB"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/widget/ShareDialog;->showsItemsDialog(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    .line 115
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$chooseTitle:Ljava/lang/String;

    sget-object v1, Lcom/foobnix/model/AppState;->CONVERTERS:Ljava/util/Map;

    const-string v2, "PDF"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/widget/ShareDialog;->showsItemsDialog(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;)V

    :cond_1
    const/4 p1, 0x2

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    add-int/lit8 v0, p1, 0x1

    if-ne p2, p1, :cond_3

    .line 119
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$a:Landroid/app/Activity;

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$file:Ljava/io/File;

    invoke-static {p1, p2}, Lcom/foobnix/pdf/info/ExtUtils;->openWith(Landroid/content/Context;Ljava/io/File;)V

    return-void

    :cond_3
    add-int/lit8 v1, p1, 0x2

    if-ne p2, v0, :cond_4

    .line 121
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$a:Landroid/app/Activity;

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$file:Ljava/io/File;

    invoke-static {p1, p2}, Lcom/foobnix/pdf/info/ExtUtils;->sendFileTo(Landroid/app/Activity;Ljava/io/File;)V

    return-void

    .line 122
    :cond_4
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$canDelete:Z

    if-eqz v0, :cond_6

    add-int/lit8 p1, p1, 0x3

    if-ne p2, v1, :cond_5

    .line 123
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$a:Landroid/app/Activity;

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$file:Ljava/io/File;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$onDeleteAction:Ljava/lang/Runnable;

    invoke-static {p1, p2, v0}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->dialogDelete(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V

    return-void

    :cond_5
    move v1, p1

    .line 124
    :cond_6
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$isShowInfo:Z

    if-eqz p1, :cond_7

    if-ne p2, v1, :cond_7

    .line 125
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$a:Landroid/app/Activity;

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$file:Ljava/io/File;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$1;->val$onDeleteAction:Ljava/lang/Runnable;

    invoke-static {p1, p2, v0}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->showFileInfoDialog(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V

    :cond_7
    return-void
.end method
