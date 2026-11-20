.class Lcom/foobnix/sys/VerticalModeController$15;
.super Ljava/lang/Object;
.source "VerticalModeController.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/sys/VerticalModeController;->toPageDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$onOkListener:Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method constructor <init>(Lcom/foobnix/sys/VerticalModeController;Landroid/content/DialogInterface$OnClickListener;Landroid/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 895
    iput-object p2, p0, Lcom/foobnix/sys/VerticalModeController$15;->val$onOkListener:Landroid/content/DialogInterface$OnClickListener;

    iput-object p3, p0, Lcom/foobnix/sys/VerticalModeController$15;->val$dialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 898
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p3, 0x0

    if-nez p1, :cond_1

    const/16 p1, 0x17

    if-eq p2, p1, :cond_0

    const/16 p1, 0x42

    if-eq p2, p1, :cond_0

    goto :goto_0

    .line 902
    :cond_0
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController$15;->val$onOkListener:Landroid/content/DialogInterface$OnClickListener;

    iget-object p2, p0, Lcom/foobnix/sys/VerticalModeController$15;->val$dialog:Landroid/app/AlertDialog;

    invoke-interface {p1, p2, p3}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return p3
.end method
