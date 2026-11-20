.class Lcom/foobnix/pdf/info/widget/ColorsDialog$5;
.super Ljava/lang/Object;
.source "ColorsDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ColorsDialog;-><init>(Landroidx/fragment/app/FragmentActivity;ZIIIZZLcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

.field final synthetic val$c:Landroidx/fragment/app/FragmentActivity;

.field final synthetic val$isDayMode:Z


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;Landroidx/fragment/app/FragmentActivity;Z)V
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

    .line 194
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5;->val$c:Landroidx/fragment/app/FragmentActivity;

    iput-boolean p3, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5;->val$isDayMode:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 199
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5;->val$c:Landroidx/fragment/app/FragmentActivity;

    const-string v0, ""

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->chooseFile(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/widget/ColorsDialog$5$1;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog$5;)V

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setOnSelectListener(Lcom/foobnix/android/utils/ResultResponse2;)V

    return-void
.end method
