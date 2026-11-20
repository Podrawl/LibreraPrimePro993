.class Lcom/foobnix/ui2/fragment/PrefFragment2$77$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$77;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$77;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$77;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2341
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$77$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$77;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public colorSelected(Ljava/lang/Integer;)V
    .locals 2

    .line 2344
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/foobnix/model/AppState;->isUiTextColor:Z

    .line 2345
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/foobnix/model/AppState;->uiTextColor:I

    .line 2346
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/foobnix/model/AppState;->uiTextColorUser:I

    .line 2348
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$77$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$77;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$77;->val$img:Landroid/widget/ImageView;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 2349
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$77$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$77;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$77;->val$isAccentTextColor:Landroid/widget/CheckBox;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isUiTextColor:Z

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 2351
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$77$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$77;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$77;->val$onAccent:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
