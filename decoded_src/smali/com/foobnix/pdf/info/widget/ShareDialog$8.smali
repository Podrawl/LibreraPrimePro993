.class Lcom/foobnix/pdf/info/widget/ShareDialog$8;
.super Ljava/lang/Object;
.source "ShareDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ShareDialog;->showAddToCloudDialog(Landroid/app/Activity;Ljava/io/File;)V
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

    .line 612
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$8;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$8;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    if-nez p2, :cond_1

    .line 616
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object p1

    .line 617
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/Clouds;->isDropbox()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 618
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$8;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$8;->val$file:Ljava/io/File;

    .line 619
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/Clouds;->dropbox:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-virtual {p1, p2, v0, v1}, Lcom/foobnix/pdf/info/Clouds;->syncronizeAdd(Landroid/app/Activity;Ljava/io/File;Lcom/cloudrail/si/interfaces/CloudStorage;)V

    return-void

    .line 621
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$8;->val$a:Landroid/app/Activity;

    new-instance v0, Lcom/foobnix/pdf/info/widget/ShareDialog$8$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/widget/ShareDialog$8$1;-><init>(Lcom/foobnix/pdf/info/widget/ShareDialog$8;)V

    .line 622
    invoke-virtual {p1, p2, v0}, Lcom/foobnix/pdf/info/Clouds;->loginToDropbox(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void

    :cond_1
    const/4 p1, 0x1

    if-ne p2, p1, :cond_3

    .line 631
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object p1

    .line 632
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/Clouds;->isGoogleDrive()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 633
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$8;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$8;->val$file:Ljava/io/File;

    .line 634
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/Clouds;->googleDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-virtual {p1, p2, v0, v1}, Lcom/foobnix/pdf/info/Clouds;->syncronizeAdd(Landroid/app/Activity;Ljava/io/File;Lcom/cloudrail/si/interfaces/CloudStorage;)V

    return-void

    .line 636
    :cond_2
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$8;->val$a:Landroid/app/Activity;

    new-instance v0, Lcom/foobnix/pdf/info/widget/ShareDialog$8$2;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/widget/ShareDialog$8$2;-><init>(Lcom/foobnix/pdf/info/widget/ShareDialog$8;)V

    .line 637
    invoke-virtual {p1, p2, v0}, Lcom/foobnix/pdf/info/Clouds;->loginToDropbox(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void

    :cond_3
    const/4 p1, 0x2

    if-ne p2, p1, :cond_5

    .line 646
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object p1

    .line 647
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/Clouds;->isOneDrive()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 648
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$8;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$8;->val$file:Ljava/io/File;

    .line 649
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/Clouds;->oneDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-virtual {p1, p2, v0, v1}, Lcom/foobnix/pdf/info/Clouds;->syncronizeAdd(Landroid/app/Activity;Ljava/io/File;Lcom/cloudrail/si/interfaces/CloudStorage;)V

    return-void

    .line 651
    :cond_4
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$8;->val$a:Landroid/app/Activity;

    new-instance v0, Lcom/foobnix/pdf/info/widget/ShareDialog$8$3;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/widget/ShareDialog$8$3;-><init>(Lcom/foobnix/pdf/info/widget/ShareDialog$8;)V

    .line 652
    invoke-virtual {p1, p2, v0}, Lcom/foobnix/pdf/info/Clouds;->loginToDropbox(Landroid/app/Activity;Ljava/lang/Runnable;)V

    :cond_5
    return-void
.end method
