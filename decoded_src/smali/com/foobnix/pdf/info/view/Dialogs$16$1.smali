.class Lcom/foobnix/pdf/info/view/Dialogs$16$1;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs$16;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/Dialogs$16;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/Dialogs$16;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 663
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$16$1;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$16;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public colorSelected(Ljava/lang/Integer;)V
    .locals 2

    .line 667
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$16$1;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$16;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Dialogs$16;->val$isUiTextColor:Landroid/widget/CheckBox;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 668
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-boolean v1, v0, Lcom/foobnix/model/AppState;->isUiTextColor:Z

    .line 669
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/foobnix/model/AppState;->uiTextColor:I

    .line 670
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/foobnix/model/AppState;->uiTextColorUser:I

    .line 671
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$16$1;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$16;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Dialogs$16;->val$img:Landroid/widget/ImageView;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 673
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$16$1;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$16;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/Dialogs$16;->val$action:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 674
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$16$1;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$16;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/Dialogs$16;->val$action:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
