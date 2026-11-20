.class Lcom/foobnix/ui2/fragment/PrefFragment2$73;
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
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

.field final synthetic val$img:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2234
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$73;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$73;->val$img:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 2236
    new-instance p1, Lcom/buzzingandroid/ui/HSVColorPickerDialog;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$73;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->userColor:I

    new-instance v2, Lcom/foobnix/ui2/fragment/PrefFragment2$73$1;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$73$1;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$73;)V

    invoke-direct {p1, v0, v1, v2}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;-><init>(Landroid/content/Context;ILcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;)V

    .line 2252
    invoke-virtual {p1}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->show()V

    return-void
.end method
