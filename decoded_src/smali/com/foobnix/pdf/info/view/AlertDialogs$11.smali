.class Lcom/foobnix/pdf/info/view/AlertDialogs$11;
.super Ljava/lang/Object;
.source "AlertDialogs.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/AlertDialogs;->showViewDialog(Landroid/app/Activity;Ljava/lang/Runnable;[Landroid/view/View;)Landroid/app/AlertDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/app/Activity;

.field final synthetic val$ondissmiss:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 187
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$11;->val$ondissmiss:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$11;->val$c:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 191
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$11;->val$ondissmiss:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 192
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 194
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$11;->val$c:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    return-void
.end method
