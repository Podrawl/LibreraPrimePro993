.class Lcom/foobnix/pdf/info/view/AlertDialogs$6;
.super Ljava/lang/Object;
.source "AlertDialogs.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/AlertDialogs;->showOkDialog(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Runnable;Ljava/lang/Runnable;)Landroid/app/AlertDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/app/Activity;

.field final synthetic val$onDismiss:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 103
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$6;->val$onDismiss:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$6;->val$c:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 107
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$6;->val$onDismiss:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 108
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 110
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$6;->val$c:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    return-void
.end method
