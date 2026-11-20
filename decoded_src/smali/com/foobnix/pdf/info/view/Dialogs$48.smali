.class Lcom/foobnix/pdf/info/view/Dialogs$48;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs;->showTagsDialog(Landroid/app/Activity;Ljava/io/File;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$refresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1243
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$48;->val$refresh:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$48;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 1247
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$48;->val$refresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 1248
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1251
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$48;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/app/Activity;)V

    .line 1252
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$48;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    return-void
.end method
