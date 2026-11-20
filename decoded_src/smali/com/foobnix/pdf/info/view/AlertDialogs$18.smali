.class Lcom/foobnix/pdf/info/view/AlertDialogs$18;
.super Ljava/lang/Object;
.source "AlertDialogs.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/AlertDialogs;->editFileTxt(Landroid/app/Activity;Ljava/io/File;Ljava/io/File;Lcom/foobnix/StringResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$edit:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 311
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$18;->val$edit:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$18;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 315
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$18;->val$edit:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    .line 316
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$18;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    return-void
.end method
