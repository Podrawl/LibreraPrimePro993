.class Lcom/foobnix/sys/VerticalModeController$13;
.super Ljava/lang/Object;
.source "VerticalModeController.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/sys/VerticalModeController;->toPageDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/sys/VerticalModeController;

.field final synthetic val$number:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/foobnix/sys/VerticalModeController;Landroid/widget/EditText;)V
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

    .line 869
    iput-object p1, p0, Lcom/foobnix/sys/VerticalModeController$13;->this$0:Lcom/foobnix/sys/VerticalModeController;

    iput-object p2, p0, Lcom/foobnix/sys/VerticalModeController$13;->val$number:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 875
    :try_start_0
    iget-object p2, p0, Lcom/foobnix/sys/VerticalModeController$13;->val$number:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 877
    :catch_0
    iget-object p2, p0, Lcom/foobnix/sys/VerticalModeController$13;->val$number:Landroid/widget/EditText;

    const-string v0, "1"

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x1

    :goto_0
    if-ltz p2, :cond_0

    .line 879
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$13;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-virtual {v0}, Lcom/foobnix/sys/VerticalModeController;->getPageCount()I

    move-result v0

    if-gt p2, v0, :cond_0

    .line 880
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$13;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-virtual {v0, p2}, Lcom/foobnix/sys/VerticalModeController;->onGoToPage(I)V

    .line 881
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_0
    return-void
.end method
