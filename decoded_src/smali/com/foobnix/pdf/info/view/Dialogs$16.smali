.class Lcom/foobnix/pdf/info/view/Dialogs$16;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs;->showLinksColorDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$action:Ljava/lang/Runnable;

.field final synthetic val$img:Landroid/widget/ImageView;

.field final synthetic val$isUiTextColor:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/CheckBox;Landroid/widget/ImageView;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 660
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$16;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$16;->val$isUiTextColor:Landroid/widget/CheckBox;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/Dialogs$16;->val$img:Landroid/widget/ImageView;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/Dialogs$16;->val$action:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 663
    new-instance p1, Lcom/buzzingandroid/ui/HSVColorPickerDialog;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$16;->val$a:Landroid/app/Activity;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->uiTextColorUser:I

    new-instance v2, Lcom/foobnix/pdf/info/view/Dialogs$16$1;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/info/view/Dialogs$16$1;-><init>(Lcom/foobnix/pdf/info/view/Dialogs$16;)V

    invoke-direct {p1, v0, v1, v2}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;-><init>(Landroid/content/Context;ILcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;)V

    .line 678
    invoke-virtual {p1}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->show()V

    return-void
.end method
