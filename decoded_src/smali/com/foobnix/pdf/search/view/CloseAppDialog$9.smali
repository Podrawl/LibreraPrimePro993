.class Lcom/foobnix/pdf/search/view/CloseAppDialog$9;
.super Ljava/lang/Object;
.source "CloseAppDialog.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/view/CloseAppDialog;->showOnLongClickDialog(Landroid/app/Activity;Landroid/view/View;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$j:I

.field final synthetic val$listener:Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method constructor <init>(Landroid/content/DialogInterface$OnClickListener;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 210
    iput-object p1, p0, Lcom/foobnix/pdf/search/view/CloseAppDialog$9;->val$listener:Landroid/content/DialogInterface$OnClickListener;

    iput p2, p0, Lcom/foobnix/pdf/search/view/CloseAppDialog$9;->val$j:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 214
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/CloseAppDialog$9;->val$listener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v0, 0x0

    iget v1, p0, Lcom/foobnix/pdf/search/view/CloseAppDialog$9;->val$j:I

    invoke-interface {p1, v0, v1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    const/4 p1, 0x0

    return p1
.end method
