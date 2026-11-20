.class Lcom/foobnix/model/AppProfile$10;
.super Ljava/lang/Object;
.source "AppProfile.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/model/AppProfile;->addDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$create:Landroid/app/AlertDialog;

.field final synthetic val$edit:Landroid/widget/EditText;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 423
    iput-object p1, p0, Lcom/foobnix/model/AppProfile$10;->val$edit:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/model/AppProfile$10;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/foobnix/model/AppProfile$10;->val$create:Landroid/app/AlertDialog;

    iput-object p4, p0, Lcom/foobnix/model/AppProfile$10;->val$onRefresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 426
    iget-object p1, p0, Lcom/foobnix/model/AppProfile$10;->val$edit:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 427
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 428
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 429
    const-string v0, " "

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 430
    const-string v0, "[|\\?*<\":>+/\']"

    const-string v1, "_"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 432
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 433
    iget-object p1, p0, Lcom/foobnix/model/AppProfile$10;->val$a:Landroid/app/Activity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 434
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 438
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppProfile;->getAllProfiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 439
    iget-object p1, p0, Lcom/foobnix/model/AppProfile$10;->val$a:Landroid/app/Activity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 440
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 443
    :cond_1
    iget-object v0, p0, Lcom/foobnix/model/AppProfile$10;->val$create:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 445
    iget-object v0, p0, Lcom/foobnix/model/AppProfile$10;->val$a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/foobnix/model/AppProfile;->ceateProfiles(Landroid/content/Context;Ljava/lang/String;)V

    .line 446
    iget-object p1, p0, Lcom/foobnix/model/AppProfile$10;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/drive/GFile;->runSyncService(Landroid/app/Activity;)V

    .line 448
    iget-object p1, p0, Lcom/foobnix/model/AppProfile$10;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 450
    iget-object p1, p0, Lcom/foobnix/model/AppProfile$10;->val$edit:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    .line 451
    iget-object p1, p0, Lcom/foobnix/model/AppProfile$10;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    return-void
.end method
