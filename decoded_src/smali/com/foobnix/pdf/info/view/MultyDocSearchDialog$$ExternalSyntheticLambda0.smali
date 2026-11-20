.class public final synthetic Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/CheckBox;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/widget/Button;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/Button;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$$ExternalSyntheticLambda0;->f$0:Landroid/widget/CheckBox;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$$ExternalSyntheticLambda0;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$$ExternalSyntheticLambda0;->f$2:Landroid/widget/Button;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$$ExternalSyntheticLambda0;->f$0:Landroid/widget/CheckBox;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$$ExternalSyntheticLambda0;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$$ExternalSyntheticLambda0;->f$2:Landroid/widget/Button;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog;->lambda$getDialogView$0(Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/Button;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
