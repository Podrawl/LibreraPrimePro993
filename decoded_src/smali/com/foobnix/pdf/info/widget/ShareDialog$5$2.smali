.class Lcom/foobnix/pdf/info/widget/ShareDialog$5$2;
.super Ljava/lang/Object;
.source "ShareDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ShareDialog$5;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$5;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/ShareDialog$5;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 388
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5$2;->this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 391
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5$2;->this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$5;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isMusicianMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 392
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    const/4 v1, 0x2

    iput v1, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    goto :goto_0

    .line 394
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    const/4 v1, 0x1

    iput v1, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    .line 396
    :goto_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5$2;->this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$5;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5$2;->this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$5;

    iget-object v1, v1, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5$2;->this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$5;

    iget-object v2, v2, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "playlist"

    .line 397
    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 396
    invoke-static {v0, v1, v2}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method
