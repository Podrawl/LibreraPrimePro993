.class Lcom/foobnix/ui2/fragment/PrefFragment2$76;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$intColor:I

.field final synthetic val$isAccentTextColor:Landroid/widget/CheckBox;

.field final synthetic val$onAccent:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;ILandroid/widget/CheckBox;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 2314
    iput p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$76;->val$intColor:I

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$76;->val$isAccentTextColor:Landroid/widget/CheckBox;

    iput-object p4, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$76;->val$onAccent:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2318
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isUiTextColor:Z

    .line 2319
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$76;->val$intColor:I

    iput v0, p1, Lcom/foobnix/model/AppState;->uiTextColor:I

    .line 2320
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$76;->val$intColor:I

    iput v0, p1, Lcom/foobnix/model/AppState;->uiTextColorUser:I

    .line 2322
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$76;->val$isAccentTextColor:Landroid/widget/CheckBox;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isUiTextColor:Z

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 2324
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$76;->val$onAccent:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
