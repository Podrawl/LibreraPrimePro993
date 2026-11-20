.class Lcom/foobnix/pdf/info/widget/ColorsDialog$19;
.super Ljava/lang/Object;
.source "ColorsDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$soligBG:Z


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;Z)V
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

    .line 531
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$19;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iput-boolean p2, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$19;->val$soligBG:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 535
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$19;->val$soligBG:Z

    if-eqz v0, :cond_0

    .line 536
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$19;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->isColor:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->performClick()Z

    return-void

    .line 538
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$19;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->isImage:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->performClick()Z

    return-void
.end method
