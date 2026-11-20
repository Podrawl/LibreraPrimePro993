.class Lcom/foobnix/pdf/info/view/Dialogs$15;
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
.field final synthetic val$action:Ljava/lang/Runnable;

.field final synthetic val$intColor:I

.field final synthetic val$isUiTextColor:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Landroid/widget/CheckBox;ILjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 638
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$15;->val$isUiTextColor:Landroid/widget/CheckBox;

    iput p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$15;->val$intColor:I

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/Dialogs$15;->val$action:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 642
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$15;->val$isUiTextColor:Landroid/widget/CheckBox;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 643
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isUiTextColor:Z

    .line 644
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$15;->val$intColor:I

    iput v0, p1, Lcom/foobnix/model/AppState;->uiTextColor:I

    .line 645
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$15;->val$action:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 646
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
